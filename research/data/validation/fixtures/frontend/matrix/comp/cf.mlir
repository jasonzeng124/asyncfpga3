module {
  func.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>) {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %c2_i32 = arith.constant 2 : i32
    %c30_i32 = arith.constant 30 : i32
    cf.br ^bb1(%c0_i32 : i32)
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb5
    %1 = arith.extui %0 : i32 to i64
    %2 = arith.extui %0 : i32 to i64
    cf.br ^bb2(%c0_i32 : i32)
  ^bb2(%3: i32):  // 2 preds: ^bb1, ^bb4
    %4 = arith.extui %3 : i32 to i64
    cf.br ^bb3(%c0_i32, %c0_i32 : i32, i32)
  ^bb3(%5: i32, %6: i32):  // 2 preds: ^bb2, ^bb3
    %7 = arith.extui %5 : i32 to i64
    %c30_i64 = arith.constant 30 : i64
    %8 = arith.muli %1, %c30_i64 : i64
    %9 = arith.addi %8, %7 : i64
    %10 = arith.index_cast %9 : i64 to index
    %11 = memref.load %arg0[%10] {handshake.name = "load0"} : memref<900xi32>
    %12 = arith.extui %5 : i32 to i64
    %c30_i64_0 = arith.constant 30 : i64
    %13 = arith.muli %12, %c30_i64_0 : i64
    %14 = arith.addi %13, %4 : i64
    %15 = arith.index_cast %14 : i64 to index
    %16 = memref.load %arg1[%15] {handshake.name = "load1"} : memref<900xi32>
    %17 = arith.muli %11, %16 : i32
    %18 = arith.addi %6, %17 : i32
    %19 = arith.addi %5, %c1_i32 : i32
    %20 = arith.extui %19 : i32 to i64
    %c30_i64_1 = arith.constant 30 : i64
    %21 = arith.muli %1, %c30_i64_1 : i64
    %22 = arith.addi %21, %20 : i64
    %23 = arith.index_cast %22 : i64 to index
    %24 = memref.load %arg0[%23] {handshake.name = "load2"} : memref<900xi32>
    %25 = arith.extui %19 : i32 to i64
    %c30_i64_2 = arith.constant 30 : i64
    %26 = arith.muli %25, %c30_i64_2 : i64
    %27 = arith.addi %26, %4 : i64
    %28 = arith.index_cast %27 : i64 to index
    %29 = memref.load %arg1[%28] {handshake.name = "load3"} : memref<900xi32>
    %30 = arith.muli %24, %29 : i32
    %31 = arith.addi %18, %30 : i32
    %32 = arith.addi %5, %c2_i32 : i32
    %33 = arith.cmpi ult, %32, %c30_i32 : i32
    cf.cond_br %33, ^bb3(%32, %31 : i32, i32), ^bb4(%31 : i32)
  ^bb4(%34: i32):  // pred: ^bb3
    %35 = arith.extui %3 : i32 to i64
    %c30_i64_3 = arith.constant 30 : i64
    %36 = arith.muli %2, %c30_i64_3 : i64
    %37 = arith.addi %36, %35 : i64
    %38 = arith.index_cast %37 : i64 to index
    memref.store %34, %arg2[%38] {handshake.name = "store4"} : memref<900xi32>
    %39 = arith.addi %3, %c1_i32 : i32
    %40 = arith.cmpi ne, %39, %c30_i32 : i32
    cf.cond_br %40, ^bb2(%39 : i32), ^bb5
  ^bb5:  // pred: ^bb4
    %41 = arith.addi %0, %c1_i32 : i32
    %42 = arith.cmpi ne, %41, %c30_i32 : i32
    cf.cond_br %42, ^bb1(%41 : i32), ^bb6
  ^bb6:  // pred: ^bb5
    return
  }
}
