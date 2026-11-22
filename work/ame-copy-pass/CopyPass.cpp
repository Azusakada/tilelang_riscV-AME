#include "mlir/Dialect/Arith/IR/Arith.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Dialect/MemRef/IR/MemRef.h"
#include "mlir/Dialect/SCF/IR/SCF.h"
#include "mlir/IR/Matchers.h"
#include "mlir/IR/PatternMatch.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Tools/Plugins/PassPlugin.h"
#include "llvm/ADT/SmallPtrSet.h"
#include "llvm/Config/llvm-config.h"

using namespace mlir;
namespace {

// Only recognize views with explicit, side-effect-free memory provenance.
Value baseOf(Value value) {
  for (;;) {
    if (auto view = value.getDefiningOp<memref::SubViewOp>())
      value = view.getSource();
    else if (auto cast = value.getDefiningOp<memref::CastOp>())
      value = cast.getSource();
    else return value;
  }
}

bool ordinaryNumericMemory(Value value) {
  auto type = dyn_cast<MemRefType>(value.getType());
  return type && !type.getMemorySpace() && type.getElementType().isIntOrFloat();
}

struct Copies {
  llvm::SmallDenseSet<Value> reads, writes;

  bool record(Value buffer, bool write, scf::ForOp outer) {
    if (!ordinaryNumericMemory(buffer)) return false;
    Value root = baseOf(buffer);
    if (!outer.isDefinedOutsideOfLoop(root)) return false;
    auto fn = outer->getParentOfType<func::FuncOp>();
    auto arg = dyn_cast<BlockArgument>(root);
    bool functionArgument = arg && fn && arg.getOwner() == &fn.getBody().front();
    if (!root.getDefiningOp<memref::AllocaOp>() && (write || !functionArgument))
      return false;
    (write ? writes : reads).insert(root);
    return true;
  }

  bool scan(Operation *op, scf::ForOp outer) {
    if (auto load = dyn_cast<memref::LoadOp>(op))
      return ordinaryAccess(op) && record(load.getMemRef(), false, outer);
    if (auto store = dyn_cast<memref::StoreOp>(op))
      return ordinaryAccess(op) && record(store.getMemRef(), true, outer);
    if (auto copy = dyn_cast<memref::CopyOp>(op))
      return op->getAttrs().empty() && record(copy.getSource(), false, outer) &&
             record(copy.getTarget(), true, outer);
    return isa<scf::ForOp, scf::IfOp, scf::YieldOp, memref::SubViewOp,
               memref::CastOp, arith::ConstantOp, arith::IndexCastOp,
               arith::AddIOp, arith::SubIOp, arith::MulIOp, arith::AndIOp,
               arith::OrIOp, arith::CmpIOp>(op);
  }

  static bool ordinaryAccess(Operation *op) {
    for (NamedAttribute attr : op->getAttrs()) {
      auto name = attr.getName().getValue();
      if (name == "alignment") continue;
      if (name == "nontemporal" && !cast<BoolAttr>(attr.getValue()).getValue()) continue;
      return false;
    }
    return true;
  }
};

bool invariantCopyLoop(scf::ForOp loop) {
  if (loop.getNumResults() || !loop.getInductionVar().use_empty()) return false;
  Copies copies;
  WalkResult result = loop.walk([&](Operation *op) -> WalkResult {
    return copies.scan(op, loop) ? WalkResult::advance() : WalkResult::interrupt();
  });
  if (result.wasInterrupted() || copies.reads.empty() || copies.writes.empty()) return false;
  // Two different function arguments can alias. All destinations must be
  // separate stack allocations, so none can alias a function argument.
  for (Value root : copies.writes)
    if (copies.reads.contains(root)) return false;
  return true;
}

class OncePass : public PassWrapper<OncePass, OperationPass<func::FuncOp>> {
public:
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(OncePass)
  StringRef getArgument() const override { return "tilelang-dedup-copies"; }
  StringRef getDescription() const override { return "Remove repeated private copies in serial loops"; }

  void runOnOperation() override {
    SmallVector<scf::ForOp> loops;
    getOperation().walk<WalkOrder::PostOrder>([&](scf::ForOp loop) { loops.push_back(loop); });
    IRRewriter builder(&getContext());
    for (auto loop : loops) {
      if (!invariantCopyLoop(loop)) continue;
      // Use the loop's own entry test, even when the trip count is dynamic.
      // A zero-trip loop must not read from or write to memory.
      builder.setInsertionPoint(loop);
      auto pred = loop.getUnsignedCmp() ? arith::CmpIPredicate::ult : arith::CmpIPredicate::slt;
      auto enters = arith::CmpIOp::create(builder, loop.getLoc(), pred,
                                         loop.getLowerBound(), loop.getUpperBound());
      auto guard = scf::IfOp::create(builder, loop.getLoc(), enters, false);
      auto body = loop.getBody();
      builder.eraseOp(body->getTerminator());
      builder.inlineBlockBefore(body, guard.thenBlock()->getTerminator(), ValueRange{loop.getLowerBound()});
      loop.emitRemark("collapsed repeated copies into a single guarded execution");
      builder.eraseOp(loop);
    }
  }
};

} // namespace

extern "C" LLVM_ATTRIBUTE_WEAK mlir::PassPluginLibraryInfo mlirGetPassPluginInfo() {
  return {MLIR_PLUGIN_API_VERSION, "TileLangCopyPass", LLVM_VERSION_STRING,
          []() { PassRegistration<OncePass>(); }};
}
