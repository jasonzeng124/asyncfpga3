module {
  func.func @countnegative(%arg0: memref<400xi32>, %arg1: memref<4xi32>) {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c20_i32 = arith.constant 20 : i32
    %c1_i64 = arith.constant 1 : i64
    %c2_i64 = arith.constant 2 : i64
    %c3_i64 = arith.constant 3 : i64
    cf.br ^bb1(%c0_i32, %c0_i32, %c0_i32, %c0_i32, %c0_i32 : i32, i32, i32, i32, i32)
  ^bb1(%0: i32, %1: i32, %2: i32, %3: i32, %4: i32):  // 2 preds: ^bb0, ^bb3
    %5 = arith.extui %2 : i32 to i64
    cf.br ^bb2(%0, %1, %c0_i32, %3, %4 : i32, i32, i32, i32, i32)
  ^bb2(%6: i32, %7: i32, %8: i32, %9: i32, %10: i32):  // 2 preds: ^bb1, ^bb2
    %11 = arith.extui %8 : i32 to i64
    %c20_i64 = arith.constant 20 : i64
    %12 = arith.muli %5, %c20_i64 : i64
    %13 = arith.addi %12, %11 : i64
    %14 = arith.index_cast %13 : i64 to index
    %15 = memref.load %arg0[%14] {handshake.name = "load0"} : memref<400xi32>
    %16 = arith.cmpi sgt, %15, %c-1_i32 : i32
    %17 = arith.addi %9, %15 : i32
    %18 = arith.addi %7, %c1_i32 : i32
    %19 = arith.addi %10, %15 : i32
    %20 = arith.addi %6, %c1_i32 : i32
    %21 = arith.select %16, %10, %19 : i32
    %22 = arith.select %16, %17, %9 : i32
    %23 = arith.select %16, %18, %7 : i32
    %24 = arith.select %16, %6, %20 : i32
    %25 = arith.addi %8, %c1_i32 : i32
    %26 = arith.cmpi ult, %25, %c20_i32 : i32
    cf.cond_br %26, ^bb2(%24, %23, %25, %22, %21 : i32, i32, i32, i32, i32), ^bb3(%21, %22, %23, %24 : i32, i32, i32, i32)
  ^bb3(%27: i32, %28: i32, %29: i32, %30: i32):  // pred: ^bb2
    %31 = arith.addi %2, %c1_i32 : i32
    %32 = arith.cmpi ult, %31, %c20_i32 : i32
    cf.cond_br %32, ^bb1(%30, %29, %31, %28, %27 : i32, i32, i32, i32, i32), ^bb4(%27, %28, %29, %30 : i32, i32, i32, i32)
  ^bb4(%33: i32, %34: i32, %35: i32, %36: i32):  // pred: ^bb3
    %c0 = arith.constant 0 : index
    memref.store %34, %arg1[%c0] {handshake.name = "store1"} : memref<4xi32>
    %c1_i64_0 = arith.constant 1 : i64
    %37 = arith.index_cast %c1_i64_0 : i64 to index
    memref.store %35, %arg1[%37] {handshake.name = "store2"} : memref<4xi32>
    %c2_i64_1 = arith.constant 2 : i64
    %38 = arith.index_cast %c2_i64_1 : i64 to index
    memref.store %33, %arg1[%38] {handshake.name = "store3"} : memref<4xi32>
    %c3_i64_2 = arith.constant 3 : i64
    %39 = arith.index_cast %c3_i64_2 : i64 to index
    memref.store %36, %arg1[%39] {handshake.name = "store4"} : memref<4xi32>
    return
  }
}
