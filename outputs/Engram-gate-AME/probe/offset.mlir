module {
  func.func @probe_offset(%a: memref<8x8xf32>, %row: index, %out: memref<8xf32>) {
    %stride = arith.constant 16 : i64
    %view = memref.subview %a[%row, 0] [1, 8] [1, 1] : memref<8x8xf32> to memref<8xf32, strided<[1], offset: ?>>
    %type = bosc_ame.msettypei 32 : i64
    %m = bosc_ame.msettilemi 2 : i64
    %n = bosc_ame.msettileni 4 : i64
    %k = bosc_ame.msettileki 4 : i64
    %v = bosc_ame.mlce32.m %view, %stride : memref<8xf32, strided<[1], offset: ?>> -> vector<2x4xf32>
    bosc_ame.msce32.m %v, %out, %stride : vector<2x4xf32>, memref<8xf32>
    return
  }
}
