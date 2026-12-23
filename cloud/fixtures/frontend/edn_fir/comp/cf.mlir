module {
  func.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>) {
    %c0_i64 = arith.constant 0 : i64
    %c1_i64 = arith.constant 1 : i64
    %c2_i64 = arith.constant 2 : i64
    %c50_i64 = arith.constant 50 : i64
    %c15_i64 = arith.constant 15 : i64
    cf.br ^bb1(%c0_i64 : i64)
  ^bb1(%0: i64):  // 2 preds: ^bb0, ^bb3
    cf.br ^bb2(%c0_i64, %c0_i64 : i64, i64)
  ^bb2(%1: i64, %2: i64):  // 2 preds: ^bb1, ^bb2
    %3 = arith.addi %0, %2 : i64
    %4 = arith.index_cast %3 : i64 to index
    %5 = memref.load %arg0[%4] {handshake.name = "load0"} : memref<100xi16>
    %6 = arith.extsi %5 : i16 to i32
    %7 = arith.index_cast %2 : i64 to index
    %8 = memref.load %arg1[%7] {handshake.name = "load1"} : memref<50xi16>
    %9 = arith.extsi %8 : i16 to i32
    %10 = arith.muli %6, %9 : i32
    %11 = arith.extsi %10 : i32 to i64
    %12 = arith.addi %1, %11 : i64
    %13 = arith.addi %2, %c1_i64 : i64
    %14 = arith.addi %0, %13 : i64
    %15 = arith.index_cast %14 : i64 to index
    %16 = memref.load %arg0[%15] {handshake.name = "load2"} : memref<100xi16>
    %17 = arith.extsi %16 : i16 to i32
    %18 = arith.index_cast %13 : i64 to index
    %19 = memref.load %arg1[%18] {handshake.name = "load3"} : memref<50xi16>
    %20 = arith.extsi %19 : i16 to i32
    %21 = arith.muli %17, %20 : i32
    %22 = arith.extsi %21 : i32 to i64
    %23 = arith.addi %12, %22 : i64
    %24 = arith.addi %2, %c2_i64 : i64
    %25 = arith.cmpi ult, %24, %c50_i64 : i64
    cf.cond_br %25, ^bb2(%23, %24 : i64, i64), ^bb3(%23 : i64)
  ^bb3(%26: i64):  // pred: ^bb2
    %27 = arith.shrui %26, %c15_i64 : i64
    %28 = arith.trunci %27 : i64 to i32
    %29 = arith.index_cast %0 : i64 to index
    memref.store %28, %arg2[%29] {handshake.name = "store4"} : memref<50xi32>
    %30 = arith.addi %0, %c1_i64 : i64
    %31 = arith.cmpi ult, %30, %c50_i64 : i64
    cf.cond_br %31, ^bb1(%30 : i64), ^bb4
  ^bb4:  // pred: ^bb3
    return
  }
}
