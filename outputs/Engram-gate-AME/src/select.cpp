// Select independent FP32 products feeding scalar sums. Keep each addition in
// the source loop: several gate gradients depend on its rounding order.
#include "mlir/Dialect/Arith/IR/Arith.h"
#include "mlir/Dialect/Func/IR/FuncOps.h"
#include "mlir/Dialect/MemRef/IR/MemRef.h"
#include "mlir/Dialect/SCF/IR/SCF.h"
#include "mlir/IR/BuiltinOps.h"
#include "mlir/IR/Matchers.h"
#include "mlir/IR/Verifier.h"
#include "mlir/Parser/Parser.h"
#include "llvm/ADT/SetVector.h"
#include "llvm/Support/raw_ostream.h"
using namespace mlir;

namespace {
struct Group {
  scf::ForOp loop;
  llvm::SmallSetVector<Value, 4> inputs;
  SmallVector<arith::MulFOp> products;
};

Value stackRoot(Value value, func::FuncOp fn) {
  while (auto view = value.getDefiningOp<memref::SubViewOp>())
    value = view.getSource();
  auto alloc = value.getDefiningOp<memref::AllocaOp>();
  if (!alloc || alloc->getBlock() != &fn.getBody().front()) return {};
  return value;
}

bool slot(Value buffer, ValueRange indices, int extent, scf::ForOp loop) {
  auto type = dyn_cast<MemRefType>(buffer.getType());
  if (!type || type.getRank() != 1 || type.getShape()[0] != extent ||
      !type.getElementType().isF32() || type.getMemorySpace() ||
      indices.size() != 1 || !loop.isDefinedOutsideOfLoop(buffer))
    return false;
  return extent == 1 ? matchPattern(indices.front(), m_Zero())
                     : indices.front() == loop.getInductionVar();
}

bool match(scf::ForOp loop, Group &group) {
  llvm::APInt end;
  if (loop.getNumResults() || !matchPattern(loop.getLowerBound(),m_Zero()) ||
      !matchPattern(loop.getUpperBound(),m_ConstantInt(&end)) || end != 8 ||
      !matchPattern(loop.getStep(),m_One())) return false;
  auto fn = loop->getParentOfType<func::FuncOp>();
  if (!fn) return false;
  for (Operation *p = loop->getParentOp(); p != fn; p = p->getParentOp())
    if (!isa<scf::ForOp,scf::IfOp>(p)) return false;

  llvm::SmallDenseSet<Value> tileValues, inputRoots, writtenRoots;
  bool consumesProduct = false;
  for (Operation &op : loop.getBody()->without_terminator()) {
    if (auto load = dyn_cast<memref::LoadOp>(op)) {
      Value buf = load.getMemRef(), root = stackRoot(buf,fn);
      if (!root || load->getAttr("nontemporal")) return false;
      if (slot(buf,load.getIndices(),8,loop)) {
        group.inputs.insert(buf);
        tileValues.insert(load.getResult());
        inputRoots.insert(root);
      } else if (!slot(buf,load.getIndices(),1,loop)) {
        return false;
      }
    } else if (auto mul = dyn_cast<arith::MulFOp>(op)) {
      if (!tileValues.contains(mul.getLhs()) || !tileValues.contains(mul.getRhs()) ||
          !mul.getType().isF32() || mul.getFastmath() != arith::FastMathFlags::none ||
          mul->getAttr("roundingmode") || mul->use_empty()) return false;
      for (Operation *user : mul->getUsers()) {
        if (user->getBlock() != loop.getBody() ||
            !isa<arith::MulFOp,arith::AddFOp>(user)) return false;
        consumesProduct |= isa<arith::AddFOp>(user);
      }
      group.products.push_back(mul);
      tileValues.insert(mul.getResult());
    } else if (auto add = dyn_cast<arith::AddFOp>(op)) {
      if (!add.getType().isF32() || !add->hasOneUse()) return false;
      auto store = dyn_cast<memref::StoreOp>(*add->getUsers().begin());
      if (!store || store.getValue() != add.getResult()) return false;
      // One unchanged accumulator load plus one explicitly rounded product.
      Value a = add.getLhs(), b = add.getRhs();
      if (!b.getDefiningOp<arith::MulFOp>()) std::swap(a,b);
      auto acc = a.getDefiningOp<memref::LoadOp>();
      if (!acc || !b.getDefiningOp<arith::MulFOp>() ||
          !tileValues.contains(b) || store.getMemRef() != acc.getMemRef() ||
          !slot(acc.getMemRef(),acc.getIndices(),1,loop)) return false;
    } else if (auto store = dyn_cast<memref::StoreOp>(op)) {
      Value root = stackRoot(store.getMemRef(),fn);
      if (!root || !slot(store.getMemRef(),store.getIndices(),1,loop) ||
          !store.getValue().getDefiningOp<arith::AddFOp>()) return false;
      writtenRoots.insert(root);
    } else {
      return false;
    }
  }
  for (Value root : inputRoots)
    if (writtenRoots.contains(root)) return false;
  group.loop = loop;
  return consumesProduct && !group.inputs.empty() && !writtenRoots.empty();
}

Operation *emit(OpBuilder &b, Location loc, StringRef op, ValueRange operands,
                Type result = {}, StringRef property = {}, int immediate = 0) {
  OperationState s(loc,("bosc_ame."+op).str());
  s.addOperands(operands);
  if (result) s.addTypes(result);
  if (!property.empty()) s.addAttribute(property,b.getI64IntegerAttr(immediate));
  return b.create(s);
}

// The Buddy accumulator load honors the memref offset, but assumes adjacent
// columns. Prove that this is exactly one row of an ordinary stack matrix.
bool directRow(Value buf) {
  auto view = buf.getDefiningOp<memref::SubViewOp>();
  if (!view) return false;
  auto alloc = view.getSource().getDefiningOp<memref::AllocaOp>();
  if (!alloc) return false;
  auto type = alloc.getType();
  if (type.getRank()!=2 || !type.getLayout().isIdentity() || type.getDimSize(1)!=8 ||
      view.getStaticOffsets()[1]!=0 || view.getStaticSizes()[0]!=1 ||
      view.getStaticSizes()[1]!=8 || view.getStaticStrides()[0]!=1 ||
      view.getStaticStrides()[1]!=1) return false;
  // Each full eight-FP32 row starts on a 32-byte boundary in the new allocation.
  if (alloc.getAlignment().value_or(0)<32)
    alloc.setAlignmentAttr(IntegerAttr::get(IntegerType::get(buf.getContext(),64),32));
  return true;
}

void select(Group &g, bool allowDirect, unsigned &direct, unsigned &copied) {
  OpBuilder b(g.loop);
  Location loc = g.loop.getLoc();
  auto fn = g.loop->getParentOfType<func::FuncOp>();
  auto scratch = [&]() -> Value {
    OpBuilder::InsertionGuard guard(b);
    b.setInsertionPointToStart(&fn.getBody().front());
    auto op = memref::AllocaOp::create(b,loc,MemRefType::get({8},b.getF32Type()));
    op.setAlignmentAttr(b.getI64IntegerAttr(64));
    return op.getResult();
  };
  llvm::DenseMap<Value,Value> addresses,tiles,productTiles,outputs;
  SmallVector<Value> needCopy;
  for (Value input : g.inputs) {
    if (allowDirect && directRow(input)) {
      addresses[input]=input;
      ++direct;
    } else {
      addresses[input]=scratch();
      needCopy.push_back(input);
      ++copied;
    }
  }
  if (!needCopy.empty()) {
    auto copy = scf::ForOp::create(b,loc,g.loop.getLowerBound(),g.loop.getUpperBound(),g.loop.getStep());
    OpBuilder inner = OpBuilder::atBlockBegin(copy.getBody());
    Value i = copy.getInductionVar();
    for (Value input : needCopy) {
      Value v = memref::LoadOp::create(inner,loc,input,ValueRange{i});
      memref::StoreOp::create(inner,loc,v,addresses.lookup(input),ValueRange{i});
    }
  }
  Value stride = arith::ConstantIntOp::create(b,loc,16,64);
  auto ty = VectorType::get({2,4},b.getF32Type());
  emit(b,loc,"msettypei",{},b.getI64Type(),"timm",32);
  emit(b,loc,"msettilemi",{},b.getI64Type(),"tilem",2);
  emit(b,loc,"msettileni",{},b.getI64Type(),"tilen",4);
  emit(b,loc,"msettileki",{},b.getI64Type(),"tilek",4);
  for (Value input : g.inputs)
    tiles[input] = emit(b,loc,"mlce32.m",{addresses.lookup(input),stride},ty)->getResult(0);
  auto tileFor = [&](Value v) {
    if (auto load = v.getDefiningOp<memref::LoadOp>()) return tiles.lookup(load.getMemRef());
    return productTiles.lookup(v);
  };
  for (auto mul : g.products) {
    Value p = emit(b,loc,"mfmul.f.mm",{tileFor(mul.getLhs()),tileFor(mul.getRhs())},ty)->getResult(0);
    productTiles[mul.getResult()] = p;
    if (llvm::any_of(mul->getUsers(),[](Operation *op){return isa<arith::AddFOp>(op);})) {
      Value out = scratch();
      emit(b,loc,"msce32.m",{p,out,stride});
      outputs[mul.getResult()] = out;
    }
  }
  for (auto mul : llvm::reverse(g.products)) {
    if (Value out = outputs.lookup(mul.getResult())) {
      b.setInsertionPoint(mul);
      Value v = memref::LoadOp::create(b,loc,out,ValueRange{g.loop.getInductionVar()});
      mul.getResult().replaceAllUsesWith(v);
    }
    mul.erase();
  }
}
}
int main(int argc, char **argv) {
  if (argc != 2 && !(argc==3 && StringRef(argv[2])=="--packed")) {
    llvm::errs()<<"usage: select-ame-products input.generic.mlir [--packed]\n"; return 2;
  }
  DialectRegistry reg;
  reg.insert<func::FuncDialect,scf::SCFDialect,arith::ArithDialect,memref::MemRefDialect>();
  MLIRContext ctx(reg);
  ctx.allowUnregisteredDialects();
  auto module = parseSourceFile<ModuleOp>(argv[1],&ctx);
  if (!module || failed(verify(*module))) return 1;
  int loops = 0, products = 0;
  unsigned direct = 0, copied = 0;
  module->walk([&](func::FuncOp fn) {
    auto occupied = fn.walk([](Operation *op) {
      return op->getName().getDialectNamespace()=="bosc_ame" ? WalkResult::interrupt() : WalkResult::advance();});
    if (occupied.wasInterrupted()) return;
    SmallVector<Group, 2> found;
    fn.walk([&](scf::ForOp loop) { Group g; if (match(loop,g)) found.push_back(std::move(g)); });
    for (auto &g : found) { ++loops; products+=g.products.size(); select(g,argc==2,direct,copied); }
  });
  if (failed(verify(*module))) return 1;
  llvm::errs()<<"matched_loops="<<loops<<" selected_products="<<products<<" direct_loads="<<direct<<" packed_loads="<<copied<<"\n";
  module->print(llvm::outs());
  llvm::outs()<<"\n";
}
