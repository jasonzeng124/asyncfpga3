module {
  func.func @fir(%arg0: memref<1000xi32>, %arg1: memref<1000xi32>) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c999_i32 = arith.constant 999 : i32
    %c1_i32 = arith.constant 1 : i32
    %c2_i32 = arith.constant 2 : i32
    %c1000_i32 = arith.constant 1000 : i32
    cf.br ^bb1(%c0_i32, %c0_i32 : i32, i32)
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb1
    %2 = arith.extui %0 : i32 to i64
    %3 = arith.index_cast %2 : i64 to index
    %4 = memref.load %arg1[%3] {handshake.name = "load0"} : memref<1000xi32>
    %5 = arith.subi %c999_i32, %0 : i32
    %6 = arith.extui %5 : i32 to i64
    %7 = arith.index_cast %6 : i64 to index
    %8 = memref.load %arg0[%7] {handshake.name = "load1"} : memref<1000xi32>
    %9 = arith.muli %4, %8 : i32
    %10 = arith.addi %1, %9 : i32
    %11 = arith.addi %0, %c1_i32 : i32
    %12 = arith.extui %11 : i32 to i64
    %13 = arith.index_cast %12 : i64 to index
    %14 = memref.load %arg1[%13] {handshake.name = "load2"} : memref<1000xi32>
    %15 = arith.subi %c999_i32, %11 : i32
    %16 = arith.extui %15 : i32 to i64
    %17 = arith.index_cast %16 : i64 to index
    %18 = memref.load %arg0[%17] {handshake.name = "load3"} : memref<1000xi32>
    %19 = arith.muli %14, %18 : i32
    %20 = arith.addi %10, %19 : i32
    %21 = arith.addi %0, %c2_i32 : i32
    %22 = arith.cmpi ult, %21, %c1000_i32 : i32
    cf.cond_br %22, ^bb1(%21, %20 : i32, i32), ^bb2(%20 : i32)
  ^bb2(%23: i32):  // pred: ^bb1
    return %23 : i32
  }
}
