module {
  func.func @test_flatten_array(%arg0: memref<512xi32>, %arg1: memref<512xi32>) {
    %c0_i32 = arith.constant 0 : i32
    %c7_i32 = arith.constant 7 : i32
    %c15_i32 = arith.constant 15 : i32
    %c1_i32 = arith.constant 1 : i32
    %c2_i32 = arith.constant 2 : i32
    %c16_i32 = arith.constant 16 : i32
    %c8_i32 = arith.constant 8 : i32
    %c4_i32 = arith.constant 4 : i32
    cf.br ^bb1(%c0_i32 : i32)
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb5
    %1 = arith.extui %0 : i32 to i64
    %2 = arith.extui %0 : i32 to i64
    cf.br ^bb2(%c0_i32 : i32)
  ^bb2(%3: i32):  // 2 preds: ^bb1, ^bb4
    %4 = arith.subi %c7_i32, %3 : i32
    %5 = arith.extsi %4 : i32 to i64
    %6 = arith.extui %3 : i32 to i64
    cf.br ^bb3(%c0_i32 : i32)
  ^bb3(%7: i32):  // 2 preds: ^bb2, ^bb3
    %8 = arith.subi %c15_i32, %7 : i32
    %9 = arith.extsi %8 : i32 to i64
    %c7_i64 = arith.constant 7 : i64
    %10 = arith.shli %1, %c7_i64 : i64
    %c4_i64 = arith.constant 4 : i64
    %11 = arith.shli %5, %c4_i64 : i64
    %12 = arith.addi %11, %9 : i64
    %13 = arith.addi %10, %12 : i64
    %14 = arith.index_cast %13 : i64 to index
    %15 = memref.load %arg0[%14] {handshake.name = "load0"} : memref<512xi32>
    %16 = arith.extui %7 : i32 to i64
    %c7_i64_0 = arith.constant 7 : i64
    %17 = arith.shli %2, %c7_i64_0 : i64
    %c4_i64_1 = arith.constant 4 : i64
    %18 = arith.shli %6, %c4_i64_1 : i64
    %19 = arith.addi %18, %16 : i64
    %20 = arith.addi %17, %19 : i64
    %21 = arith.index_cast %20 : i64 to index
    memref.store %15, %arg1[%21] {handshake.name = "store1"} : memref<512xi32>
    %22 = arith.addi %7, %c1_i32 : i32
    %23 = arith.subi %c15_i32, %22 : i32
    %24 = arith.extsi %23 : i32 to i64
    %c7_i64_2 = arith.constant 7 : i64
    %25 = arith.shli %1, %c7_i64_2 : i64
    %c4_i64_3 = arith.constant 4 : i64
    %26 = arith.shli %5, %c4_i64_3 : i64
    %27 = arith.addi %26, %24 : i64
    %28 = arith.addi %25, %27 : i64
    %29 = arith.index_cast %28 : i64 to index
    %30 = memref.load %arg0[%29] {handshake.name = "load2"} : memref<512xi32>
    %31 = arith.extui %22 : i32 to i64
    %c7_i64_4 = arith.constant 7 : i64
    %32 = arith.shli %2, %c7_i64_4 : i64
    %c4_i64_5 = arith.constant 4 : i64
    %33 = arith.shli %6, %c4_i64_5 : i64
    %34 = arith.addi %33, %31 : i64
    %35 = arith.addi %32, %34 : i64
    %36 = arith.index_cast %35 : i64 to index
    memref.store %30, %arg1[%36] {handshake.name = "store3"} : memref<512xi32>
    %37 = arith.addi %7, %c2_i32 : i32
    %38 = arith.cmpi ult, %37, %c16_i32 : i32
    cf.cond_br %38, ^bb3(%37 : i32), ^bb4
  ^bb4:  // pred: ^bb3
    %39 = arith.addi %3, %c1_i32 : i32
    %40 = arith.cmpi ne, %39, %c8_i32 : i32
    cf.cond_br %40, ^bb2(%39 : i32), ^bb5
  ^bb5:  // pred: ^bb4
    %41 = arith.addi %0, %c1_i32 : i32
    %42 = arith.cmpi ne, %41, %c4_i32 : i32
    cf.cond_br %42, ^bb1(%41 : i32), ^bb6
  ^bb6:  // pred: ^bb5
    return
  }
}
