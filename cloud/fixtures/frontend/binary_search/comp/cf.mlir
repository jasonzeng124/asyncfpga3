module {
  func.func @binary_search(%arg0: i32, %arg1: memref<101xi32>) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c2_i32 = arith.constant 2 : i32
    %c101_i32 = arith.constant 101 : i32
    %false = arith.constant false
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    cf.br ^bb1(%c0_i32 : i32)
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb1
    %1 = arith.extui %0 : i32 to i64
    %2 = arith.index_cast %1 : i64 to index
    %3 = memref.load %arg1[%2] {handshake.name = "load0"} : memref<101xi32>
    %4 = arith.cmpi eq, %3, %arg0 : i32
    %5 = arith.addi %0, %c2_i32 : i32
    %6 = arith.cmpi ult, %5, %c101_i32 : i32
    %7 = arith.select %4, %false, %6 : i1
    cf.cond_br %7, ^bb1(%5 : i32), ^bb2
  ^bb2:  // pred: ^bb1
    %8 = arith.select %4, %0, %c-1_i32 : i32
    cf.br ^bb3(%c1_i32 : i32)
  ^bb3(%9: i32):  // 2 preds: ^bb2, ^bb3
    %10 = arith.extui %9 : i32 to i64
    %11 = arith.index_cast %10 : i64 to index
    %12 = memref.load %arg1[%11] {handshake.name = "load1"} : memref<101xi32>
    %13 = arith.cmpi eq, %12, %arg0 : i32
    %14 = arith.addi %9, %c2_i32 : i32
    %15 = arith.cmpi ult, %14, %c101_i32 : i32
    %16 = arith.select %13, %false, %15 : i1
    cf.cond_br %16, ^bb3(%14 : i32), ^bb4
  ^bb4:  // pred: ^bb3
    %17 = arith.select %13, %9, %c-1_i32 : i32
    %18 = arith.cmpi eq, %8, %c-1_i32 : i32
    %19 = arith.cmpi eq, %17, %c-1_i32 : i32
    %20 = arith.select %19, %c-1_i32, %17 : i32
    %21 = arith.select %18, %20, %8 : i32
    return %21 : i32
  }
}
