// Select an accumulator-register multiply only for a proven, complete eight-lane tile.
#include "mlir/Dialect/Arith/IR/Arith.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Dialect/MemRef/IR/MemRef.h"
#include "mlir/Dialect/SCF/IR/SCF.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/Matchers.h"
#include "mlir/IR/Verifier.h"
#include "mlir/Parser/Parser.h"
#include "llvm/Support/raw_ostream.h"
#include <array>
using namespace mlir;
namespace {
bool hasBounds(scf::ForOp loop) {
  llvm::APInt upper;
  return loop && !loop.getNumResults() &&
         matchPattern(loop.getLowerBound(), m_Zero()) &&
         matchPattern(loop.getUpperBound(), m_ConstantInt(&upper)) && upper == 8 &&
         matchPattern(loop.getStep(), m_One());
}
bool atLane(ValueRange indices, scf::ForOp loop) {
  return indices.size() == 1 && indices.front() == loop.getInductionVar();
}
bool privateTile(Value buffer, func::FuncOp fn) {
  auto alloc = buffer.getDefiningOp<memref::AllocaOp>();
  if (!alloc || alloc->getBlock() != &fn.getBody().front()) return false;
  auto type = alloc.getType();
  if (type.getRank() != 1 || type.getShape()[0] != 8 ||
      !type.getElementType().isF32() || !type.getLayout().isIdentity() ||
      type.getMemorySpace()) return false;
  // Reject escaped pointers/views as well as loop-carried aliases.
  for (Operation *user : buffer.getUsers()) {
    if (!isa<memref::StoreOp, memref::LoadOp>(user)) return false;
  }
  return true;
}
bool indexMath(Operation &op) {
  return isa<arith::IndexCastOp, arith::AddIOp, arith::MulIOp,
             arith::ConstantOp>(op);
}
bool filledFromBF16(scf::ForOp fill, std::array<Value,2> buffers) {
  if (!hasBounds(fill)) return false;
  std::array<unsigned,2> writes{};
  for (Operation &op : fill.getBody()->without_terminator()) {
    if (indexMath(op) || isa<memref::LoadOp, arith::ExtFOp>(op)) continue;
    auto store = dyn_cast<memref::StoreOp>(op);
    if (!store || !atLane(store.getIndices(), fill)) return false;
    Value dst = store.getMemRef();
    if (dst != buffers[0] && dst != buffers[1]) return false;
    auto ext = store.getValue().getDefiningOp<arith::ExtFOp>();
    if (!ext || !ext.getIn().getType().isBF16() || !ext.getType().isF32() ||
        ext->getBlock() != fill.getBody() ||
        !ext.getIn().getDefiningOp<memref::LoadOp>()) return false;
    ++writes[dst == buffers[0] ? 0 : 1];
  }
  return writes[0] == 1 && writes[1] == 1;
}
struct Match {
  scf::ForOp loop;
  arith::MulFOp mul;
  std::array<Value,2> buffers;
};
bool match(scf::ForOp loop, Match &out) {
  if (!hasBounds(loop)) return false;
  auto fn = loop->getParentOfType<func::FuncOp>();
  if (!fn) return false;
  // Function-entry scratch must not be shared across parallel region instances.
  for (Operation *p = loop->getParentOp(); p != fn; p = p->getParentOp())
    if (!isa<scf::ForOp>(p)) return false;
  memref::StoreOp store;
  arith::MulFOp mul;
  unsigned loads = 0;
  for (Operation &op : loop.getBody()->without_terminator()) {
    if (indexMath(op)) continue;
    if (isa<memref::LoadOp>(op)) { ++loads; continue; }
    if (auto m = dyn_cast<arith::MulFOp>(op); m && !mul) { mul = m; continue; }
    if (auto s = dyn_cast<memref::StoreOp>(op); s && !store) { store = s; continue; }
    return false;
  }
  if (!mul || !store || loads != 2 || !mul.getType().isF32() ||
      mul.getFastmath() != arith::FastMathFlags::none || !mul->hasOneUse() ||
      store.getValue() != mul.getResult()) return false;
  auto dest = dyn_cast<BlockArgument>(store.getMemRef());
  if (!dest || dest.getOwner() != &fn.getBody().front()) return false;
  std::array<Value,2> buffers;
  for (unsigned i=0; i<2; ++i) {
    auto load = mul->getOperand(i).getDefiningOp<memref::LoadOp>();
    if (!load || load->getBlock() != loop.getBody() ||
        !atLane(load.getIndices(),loop) || !privateTile(load.getMemRef(),fn)) return false;
    buffers[i] = load.getMemRef();
  }
  if (buffers[0] == buffers[1]) return false;
  auto *previous = loop->getPrevNode();
  if (!previous || !filledFromBF16(dyn_cast<scf::ForOp>(previous), buffers)) return false;
  out = {loop, mul, buffers};
  return true;
}
Operation *bosc(OpBuilder &b, Location loc, StringRef mnemonic,
                ValueRange operands, Type result = {}, StringRef field = {}, int64_t imm = -1) {
  OperationState state(loc, ("bosc_ame." + mnemonic).str());
  state.addOperands(operands);
  if (result) state.addTypes(result);
  if (imm >= 0) state.addAttribute(field, b.getI64IntegerAttr(imm));
  return b.create(state);
}
void replace(Match m, bool reference) {
  OpBuilder b(m.loop);
  Location loc = m.mul.getLoc();
  auto fn = m.loop->getParentOfType<func::FuncOp>();
  b.setInsertionPointToStart(&fn.getBody().front());
  Value products = memref::AllocaOp::create(b,loc,cast<MemRefType>(m.buffers[0].getType()));
  b.setInsertionPoint(m.loop);
  if (reference) {
    auto tile = scf::ForOp::create(b,loc,m.loop.getLowerBound(),m.loop.getUpperBound(),
                                  m.loop.getStep());
    OpBuilder inner = OpBuilder::atBlockBegin(tile.getBody());
    Value lane = tile.getInductionVar();
    Value a = memref::LoadOp::create(inner,loc,m.buffers[0],ValueRange{lane});
    Value c = memref::LoadOp::create(inner,loc,m.buffers[1],ValueRange{lane});
    auto p = arith::MulFOp::create(inner,loc,a,c);
    memref::StoreOp::create(inner,loc,p,products,ValueRange{lane});
  } else {
    auto i64 = b.getI64Type();
    auto tile = VectorType::get({2,4},b.getF32Type());
    Value stride = arith::ConstantIntOp::create(b,loc,16,64);
    bosc(b,loc,"msettypei",{},i64,"timm",32);
    bosc(b,loc,"msettilemi",{},i64,"tilem",2);
    bosc(b,loc,"msettileni",{},i64,"tilen",4);
    bosc(b,loc,"msettileki",{},i64,"tilek",4);
    Value a = bosc(b,loc,"mlce32.m",{m.buffers[0],stride},tile)->getResult(0);
    Value c = bosc(b,loc,"mlce32.m",{m.buffers[1],stride},tile)->getResult(0);
    Value p = bosc(b,loc,"mfmul.f.mm",{a,c},tile)->getResult(0);
    bosc(b,loc,"msce32.m",{p,products,stride});
  }
  b.setInsertionPoint(m.mul);
  auto loaded = memref::LoadOp::create(b,loc,products,ValueRange{m.loop.getInductionVar()});
  m.mul.getResult().replaceAllUsesWith(loaded);
  m.mul.erase();
}
}
int main(int argc,char **argv) {
  if (argc != 3 || (StringRef(argv[1]) != "ame" && StringRef(argv[1]) != "reference")) {
    llvm::errs() << "usage: ame-pointwise {ame|reference} canonical.mlir\n"; return 2;
  }
  DialectRegistry reg;
  reg.insert<arith::ArithDialect,func::FuncDialect,memref::MemRefDialect,scf::SCFDialect>();
  MLIRContext ctx(reg);
  // The second verifier (buddy-opt) owns the BOSCAME operation definitions.
  ctx.allowUnregisteredDialects();
  auto module = parseSourceFile<ModuleOp>(argv[2], &ctx);
  if (!module || failed(verify(*module))) return 1;
  SmallVector<Match> matches;
  module->walk([&](func::FuncOp fn) {
    auto alreadyUsesAME = fn.walk([](Operation *op) {
      return op->getName().getDialectNamespace() == "bosc_ame"
          ? WalkResult::interrupt() : WalkResult::advance();
    });
    if (alreadyUsesAME.wasInterrupted()) return;
    fn.walk([&](scf::ForOp op) {
      Match m;
      if (match(op,m)) matches.push_back(m);
    });
  });
  for (auto &m : matches) replace(m,StringRef(argv[1]) == "reference");
  if (failed(verify(*module))) return 1;
  llvm::errs() << "matched_loops=" << matches.size() << "\n";
  module->print(llvm::outs()); llvm::outs() << "\n";
}
