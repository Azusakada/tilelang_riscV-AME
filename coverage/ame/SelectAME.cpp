// Select dense mixed-precision matmul and contiguous FP32 pointwise loops.
#include "mlir/Dialect/Arith/IR/Arith.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Dialect/Linalg/IR/Linalg.h"
#include "mlir/Dialect/MemRef/IR/MemRef.h"
#include "mlir/Dialect/SCF/IR/SCF.h"
#include "mlir/IR/Matchers.h"
#include "mlir/Pass/Pass.h"
#include "mlir/Tools/Plugins/PassPlugin.h"
using namespace mlir;

namespace {
bool dense(MemRefType type) {
  if (!type || !type.hasStaticShape() || type.getMemorySpace()) return false;
  int64_t offset, stride = 1;
  SmallVector<int64_t> strides;
  if (failed(type.getStridesAndOffset(strides, offset))) return false;
  for (int64_t i = type.getRank(); i-- > 0;) {
    if (strides[i] != stride) return false;
    stride *= type.getDimSize(i);
  }
  return true;
}

Value address(OpBuilder &b, Location loc, Value v) {
  auto type = cast<MemRefType>(v.getType());
  auto metadata = b.create<memref::ExtractStridedMetadataOp>(loc, v);
  Value base = b.create<memref::ExtractAlignedPointerAsIndexOp>(loc, v);
  Value bytes = b.create<arith::ConstantIndexOp>(loc, type.getElementTypeBitWidth() / 8);
  Value offset = b.create<arith::MulIOp>(loc, metadata.getOffset(), bytes);
  Value ptr = b.create<arith::AddIOp>(loc, base, offset);
  return b.create<arith::IndexCastOp>(loc, b.getI64Type(), ptr);
}

LogicalResult call(OpBuilder &b, Operation *op, StringRef name, ValueRange buffers,
                   ArrayRef<int64_t> dims) {
  auto loc = op->getLoc();
  auto mod = op->getParentOfType<ModuleOp>();
  SmallVector<Value> args;
  for (auto v : buffers) args.push_back(address(b, loc, v));
  for (auto d : dims) args.push_back(b.create<arith::ConstantIntOp>(loc, d, 64));
  SmallVector<Type> types(args.size(), b.getI64Type());
  auto signature = b.getFunctionType(types, {});
  if (Operation *symbol = mod.lookupSymbol(name)) {
    auto fn = dyn_cast<func::FuncOp>(symbol);
    if (!fn || !fn.isExternal() || fn.getFunctionType() != signature ||
        !fn->hasAttr("tilelang.ame_runtime"))
      return op->emitError("conflicting AME runtime symbol ") << name;
  } else {
    OpBuilder::InsertionGuard guard(b);
    b.setInsertionPointToStart(mod.getBody());
    auto fn = b.create<func::FuncOp>(loc, name, signature);
    fn.setPrivate();
    fn->setAttr("tilelang.ame_runtime", b.getUnitAttr());
  }
  b.create<func::CallOp>(loc, name, TypeRange{}, args);
  op->erase();
  return success();
}

// Only local, non-aliased dense buffers in the original pointwise loop qualify.
bool localFP32(Value v, int64_t count) {
  auto t = dyn_cast<MemRefType>(v.getType());
  return t && v.getDefiningOp<memref::AllocaOp>() && dense(t) &&
         t.getElementType().isF32() && t.getNumElements() == count;
}
std::optional<int64_t> integer(Value value) {
  llvm::APInt n;
  if (!matchPattern(value, m_ConstantInt(&n))) return std::nullopt;
  return n.getSExtValue();
}
Value stripCast(Value v) {
  if (auto cast = v.getDefiningOp<arith::IndexCastOp>()) return cast.getIn();
  return v;
}
bool rowMajor(Value index, scf::ParallelOp loop, int64_t inner) {
  auto iv = loop.getInductionVars();
  index = stripCast(index);
  if (iv.size() == 1) return index == iv[0];
  auto add = index.getDefiningOp<arith::AddIOp>();
  if (!add) return false;
  for (unsigned side : {0u, 1u}) {
    if (stripCast(add->getOperand(side)) != iv[1]) continue;
    auto mul = add->getOperand(1-side).getDefiningOp<arith::MulIOp>();
    if (mul && ((stripCast(mul.getLhs()) == iv[0] && integer(mul.getRhs()) == inner) ||
                (stripCast(mul.getRhs()) == iv[0] && integer(mul.getLhs()) == inner)))
      return true;
  }
  return false;
}

bool coversLocalBuffer(memref::StoreOp store, scf::ParallelOp loop,
                       int64_t inner, int64_t count) {
  if (!localFP32(store.getMemRef(), count)) return false;
  auto indices=store.getIndices();
  if (indices.size()==1) return rowMajor(indices.front(),loop,inner);
  auto type=cast<MemRefType>(store.getMemRef().getType());
  auto iv=loop.getInductionVars();
  return indices.size()==2 && iv.size()==2 && indices[0]==iv[0] && indices[1]==iv[1] &&
         type.getDimSize(0)==count/inner && type.getDimSize(1)==inner;
}

bool negativeOne(Value v) {
  llvm::APFloat f(0.0f);
  return matchPattern(v,m_ConstantFloat(&f)) && f.isExactlyValue(-1.0);
}

struct Select : PassWrapper<Select, OperationPass<ModuleOp>> {
  MLIR_DEFINE_EXPLICIT_INTERNAL_INLINE_TYPE_ID(Select)
  StringRef getArgument() const final { return "select-tilelang-ame"; }
  StringRef getDescription() const final { return "Select verified contiguous AME kernels"; }
  void getDependentDialects(DialectRegistry &r) const override {
    r.insert<arith::ArithDialect,func::FuncDialect,memref::MemRefDialect>();
  }
  void runOnOperation() override {
    auto mod = getOperation();
    SmallVector<linalg::MatmulOp> matmuls;
    mod.walk([&](linalg::MatmulOp op){matmuls.push_back(op);});
    for (auto op : matmuls) {
      if (op->getNumResults() || op->getNumOperands() != 3) continue;
      auto maps = op.getIndexingMapsArray();
      auto ctx = &getContext();
      auto m=getAffineDimExpr(0,ctx), n=getAffineDimExpr(1,ctx), k=getAffineDimExpr(2,ctx);
      SmallVector<AffineMap> expected = {AffineMap::get(3,0,{m,k},ctx),
          AffineMap::get(3,0,{k,n},ctx),AffineMap::get(3,0,{m,n},ctx)};
      if (maps != expected) continue;
      SmallVector<MemRefType> t;
      for (Value v : op->getOperands()) t.push_back(dyn_cast<MemRefType>(v.getType()));
      if (!llvm::all_of(t,[](MemRefType ty){return dense(ty) && ty.getRank()==2;})) continue;
      if (!t[0].getElementType().isF16() || !t[1].getElementType().isF16() ||
          !t[2].getElementType().isF32()) continue;
      int64_t M=t[0].getDimSize(0), K=t[0].getDimSize(1), N=t[1].getDimSize(1);
      if (K != t[1].getDimSize(0) || M != t[2].getDimSize(0) || N != t[2].getDimSize(1)) continue;
      OpBuilder b(op);
      if (failed(call(b,op,"tl_ame_matmul_f16",op->getOperands(),{M,N,K}))) return signalPassFailure();
    }
    SmallVector<scf::ParallelOp> loops;
    mod.walk([&](scf::ParallelOp loop){loops.push_back(loop);});
    for (auto loop : loops) {
      unsigned rank = loop.getNumLoops();
      if (rank < 1 || rank > 2 || loop.getNumResults()) continue;
      int64_t count=1, inner=0;
      for (unsigned i=0; i<rank; ++i) {
        auto upper = integer(loop.getUpperBound()[i]);
        if (integer(loop.getLowerBound()[i])!=0 || integer(loop.getStep()[i])!=1 ||
            !upper || *upper<=0 || *upper>INT32_MAX/count) { count=0; break; }
        count *= *upper; inner=*upper;
      }
      if (!count || count%16) continue;
      memref::StoreOp store;
      bool allowed=true;
      for (auto &bodyOp : *loop.getBody()) {
        if (auto s=dyn_cast<memref::StoreOp>(&bodyOp)) {
          if (store) { allowed=false; break; }
          store=s;
        } else if (!isa<arith::IndexCastOp,arith::AddIOp,arith::MulIOp,arith::AddFOp,
                        arith::SubFOp,arith::MulFOp,memref::LoadOp,scf::ReduceOp>(bodyOp))
          allowed=false;
      }
      if (!allowed || !store || !coversLocalBuffer(store,loop,inner,count)) continue;
      auto *bin = store.getValue().getDefiningOp();
      if (!bin || !isa<arith::AddFOp,arith::SubFOp,arith::MulFOp>(bin)) continue;
      if (bin->getAttr("fastmath") && cast<arith::FastMathFlagsAttr>(bin->getAttr("fastmath")).getValue()!=arith::FastMathFlags::none) continue;
      SmallVector<Value> buffers = {store.getMemRef()};
      bool negate=false;
      for (auto operand : bin->getOperands()) {
        if (isa<arith::MulFOp>(bin) && negativeOne(operand)) { negate=true; continue; }
        auto load=operand.getDefiningOp<memref::LoadOp>();
        if (!load || !localFP32(load.getMemRef(),count) ||
            load.getMemRef().getType()!=store.getMemRef().getType() ||
            load.getIndices()!=store.getIndices()) break;
        buffers.push_back(load.getMemRef());
      }
      if (buffers.size()!=(negate ? 2u : 3u)) continue;
      // Every non-index operation in the erased loop must belong to this store.
      for (auto &bodyOp : *loop.getBody()) {
        if (auto read=dyn_cast<memref::LoadOp>(&bodyOp)) {
          if (!llvm::is_contained(bin->getOperands(),read.getResult())) allowed=false;
        } else if (isa<arith::AddFOp,arith::SubFOp,arith::MulFOp>(bodyOp) && &bodyOp!=bin)
          allowed=false;
      }
      if (!allowed) continue;
      StringRef name = negate ? "tl_ame_neg" :
                       isa<arith::AddFOp>(bin) ? "tl_ame_add" :
                       isa<arith::SubFOp>(bin) ? "tl_ame_sub" : "tl_ame_mul";
      OpBuilder b(loop);
      if (failed(call(b,loop,name,buffers,{count}))) return signalPassFailure();
    }
  }
};
}
extern "C" PassPluginLibraryInfo LLVM_ATTRIBUTE_WEAK mlirGetPassPluginInfo() {
  return {MLIR_PLUGIN_API_VERSION,"SelectTileLangAME","1",[](){PassRegistration<Select>();}};
}
