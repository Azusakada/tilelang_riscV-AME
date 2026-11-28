// FP32 tile body. The caller owns AME, supplies an initialized FP32 matrix
// descriptor, swaps the outer tile indices, and supplies byte strides.
// This file expresses the two tile bodies; transpose.S is the timed executable path.
!tile = !llvm.target<"riscv.ztt.matrix", f32, 4, 4>
module {
  func.func @transpose_on_store(%configured: !tile, %src: !llvm.ptr,
      %dst: !llvm.ptr, %src_stride: i64, %dst_stride: i64) {
    %m = "ame.mls.st"(%configured, %src, %src_stride) : (!tile, !llvm.ptr, i64) -> !tile
    "ame.mss.tst"(%m, %dst, %dst_stride) : (!tile, !llvm.ptr, i64) -> ()
    return
  }
  func.func @transpose_on_load(%configured: !tile, %src: !llvm.ptr,
      %dst: !llvm.ptr, %src_stride: i64, %dst_stride: i64) {
    %m = "ame.mls.tst"(%configured, %src, %src_stride) : (!tile, !llvm.ptr, i64) -> !tile
    "ame.mss.st"(%m, %dst, %dst_stride) : (!tile, !llvm.ptr, i64) -> ()
    return
  }
}
