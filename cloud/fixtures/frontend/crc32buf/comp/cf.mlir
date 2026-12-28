module {
  func.func @crc32buf(%arg0: memref<256xi8>, %arg1: i64, %arg2: memref<256xi32>) -> i32 {
    %c0_i64 = arith.constant 0 : i64
    %c4294967295_i64 = arith.constant 4294967295 : i64
    %c8_i64 = arith.constant 8 : i64
    %c-1_i64 = arith.constant -1 : i64
    %c1_i64 = arith.constant 1 : i64
    %c32_i64 = arith.constant 32 : i64
    %c-1_i32 = arith.constant -1 : i32
    %0 = arith.cmpi eq, %arg1, %c0_i64 : i64
    cf.cond_br %0, ^bb2(%c4294967295_i64 : i64), ^bb1(%c0_i64, %arg1, %c4294967295_i64 : i64, i64, i64)
  ^bb1(%1: i64, %2: i64, %3: i64):  // 2 preds: ^bb0, ^bb1
    %4 = arith.index_cast %1 : i64 to index
    %5 = memref.load %arg0[%4] {handshake.name = "load0"} : memref<256xi8>
    %6 = arith.trunci %3 : i64 to i8
    %7 = arith.xori %5, %6 : i8
    %8 = arith.extui %7 : i8 to i64
    %9 = arith.index_cast %8 : i64 to index
    %10 = memref.load %arg2[%9] {handshake.name = "load1"} : memref<256xi32>
    %11 = arith.extui %10 : i32 to i64
    %12 = arith.shrui %3, %c8_i64 : i64
    %13 = arith.xori %12, %11 : i64
    %14 = arith.addi %2, %c-1_i64 : i64
    %15 = arith.addi %1, %c1_i64 : i64
    %16 = arith.cmpi eq, %14, %c0_i64 : i64
    cf.cond_br %16, ^bb2(%13 : i64), ^bb1(%15, %14, %13 : i64, i64, i64)
  ^bb2(%17: i64):  // 2 preds: ^bb0, ^bb1
    %18 = arith.xori %17, %c-1_i64 : i64
    %19 = arith.shrui %18, %c32_i64 : i64
    %20 = arith.xori %17, %19 : i64
    %21 = arith.trunci %20 : i64 to i32
    %22 = arith.xori %21, %c-1_i32 : i32
    return %22 : i32
  }
}
