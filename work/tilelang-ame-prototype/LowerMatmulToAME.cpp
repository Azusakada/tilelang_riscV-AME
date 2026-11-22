// Restricted bring-up pass: keep TileLang's loops, replace a 4x4 matmul.
// The called microkernel implements C += A @ B, not an entire GEMM.
#include "mlir/Dialect/Arith/IR/Arith.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Dialect/Linalg/IR/Linalg.h"
#include "mlir/Dialect/MemRef/IR/MemRef.h"
#include "mlir/IR/Builders.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Pass/PassRegistry.h"
#include "mlir/Tools/Plugins/PassPlugin.h"
#include "llvm/Support/raw_ostream.h"

using namespace mlir;
namespace {
constexpr const char *helperName = "tilelang_ame_macc_4x4_f32";

struct LowerMatmulToAME
    : PassWrapper<LowerMatmulToAME, OperationPass<ModuleOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(LowerMatmulToAME)
  StringRef getArgument() const final { return "tilelang-matmul-to-ame"; }
  StringRef getDescription() const final {
    return "Lower contiguous 4x4 FP32 linalg.matmul to an AME microkernel call";
  }
  void getDependentDialects(DialectRegistry &r) const override {
    r.insert<arith::ArithDialect, func::FuncDialect, memref::MemRefDialect>();
  }
  void runOnOperation() override {
    ModuleOp module = getOperation();
    SmallVector<linalg::MatmulOp> matmuls;
    module.walk([&](linalg::MatmulOp op) { matmuls.push_back(op); });
    if (matmuls.empty()) {
      module.emitError("AME bring-up requires at least one linalg.matmul");
      return signalPassFailure();
    }
    // Validate every operation first. Unsupported programs fail explicitly.
    bool invalid = false;
    module.walk([&](Operation *op) {
      if (op->getName().getStringRef().starts_with("linalg.matmul") &&
          !isa<linalg::MatmulOp>(op)) {
        op->emitError("AME bring-up does not support transposed matmul");
        invalid = true;
      }
    });
    for (auto op : matmuls) {
      if (op->getNumResults() || op->getNumOperands() != 3) {
        op.emitError("AME bring-up requires buffer-form matmul");
        invalid = true;
        continue;
      }
      auto d0 = getAffineDimExpr(0, &getContext());
      auto d1 = getAffineDimExpr(1, &getContext());
      auto d2 = getAffineDimExpr(2, &getContext());
      SmallVector<AffineMap> expectedMaps = {
          AffineMap::get(3, 0, {d0, d2}, &getContext()),
          AffineMap::get(3, 0, {d2, d1}, &getContext()),
          AffineMap::get(3, 0, {d0, d1}, &getContext())};
      if (op.getIndexingMapsArray() != expectedMaps) {
        op.emitError("AME bring-up requires ordinary A[m,k]*B[k,n] indexing");
        invalid = true;
      }
      for (Value v : op->getOperands()) {
        auto type = dyn_cast<MemRefType>(v.getType());
        SmallVector<int64_t> strides;
        int64_t offset = 0;
        if (!type || type.getRank() != 2 || !type.getElementType().isF32() ||
            type.getShape() != ArrayRef<int64_t>({4, 4}) ||
            type.getMemorySpace() ||
            failed(type.getStridesAndOffset(strides, offset)) ||
            strides != SmallVector<int64_t>({4, 1})) {
          op.emitError("AME bring-up requires host-memory 4x4xf32 operands "
                       "with element strides [4,1]");
          invalid = true;
        }
      }
    }
    if (invalid)
      return signalPassFailure();
    if (module.lookupSymbol(helperName)) {
      module.emitError("AME helper symbol already exists");
      return signalPassFailure();
    }
    // Generate a C interface for the original TileLang entry point.
    for (auto f : module.getOps<func::FuncOp>())
      if (!f.isExternal())
        f->setAttr("llvm.emit_c_interface", UnitAttr::get(&getContext()));
    OpBuilder b(module.getBodyRegion());
    b.setInsertionPointToStart(module.getBody());
    auto i64 = b.getI64Type();
    auto helper = func::FuncOp::create(b, module.getLoc(), helperName,
                                      b.getFunctionType({i64, i64, i64}, {}));
    helper.setPrivate();
    for (auto op : matmuls) {
      b.setInsertionPoint(op);
      auto loc = op.getLoc();
      SmallVector<Value> addresses;
      for (Value v : op->getOperands()) {
        // Extract a byte address, including the memref offset in elements.
        auto metadata = memref::ExtractStridedMetadataOp::create(b, loc, v);
        Value base = memref::ExtractAlignedPointerAsIndexOp::create(b, loc, v);
        Value four = arith::ConstantIndexOp::create(b, loc, 4);
        Value bytes = arith::MulIOp::create(b, loc, metadata.getOffset(), four);
        Value address = arith::AddIOp::create(b, loc, base, bytes);
        addresses.push_back(arith::IndexCastOp::create(b, loc, i64, address));
      }
      func::CallOp::create(b, loc, helperName, TypeRange{}, addresses);
      op.erase();
    }
    llvm::errs() << "AME: converted " << matmuls.size()
                 << " static matmul operation(s); runtime loops preserved\n";
  }
};
} // namespace

extern "C" PassPluginLibraryInfo LLVM_ATTRIBUTE_WEAK mlirGetPassPluginInfo() {
  return {MLIR_PLUGIN_API_VERSION, "TileLangAMEBringup", "0.1",
          []() { PassRegistration<LowerMatmulToAME>(); }};
}
