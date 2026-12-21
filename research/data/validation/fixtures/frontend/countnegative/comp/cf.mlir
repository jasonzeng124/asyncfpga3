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
  ^bb1(%0: i32, %1: i32, %2: i32, %3: i32, %4: i32):  // 2 preds: ^bb0, ^bb6
    %5 = arith.extui %2 : i32 to i64
    cf.br ^bb2(%0, %1, %c0_i32, %3, %4 : i32, i32, i32, i32, i32)
  ^bb2(%6: i32, %7: i32, %8: i32, %9: i32, %10: i32):  // 2 preds: ^bb1, ^bb5
    %11 = arith.extui %8 : i32 to i64
    %c20_i64 = arith.constant 20 : i64
    %12 = arith.muli %5, %c20_i64 : i64
    %13 = arith.addi %12, %11 : i64
    %14 = arith.index_cast %13 : i64 to index
    %15 = memref.load %arg0[%14] {handshake.name = "load0"} : memref<400xi32>
    %16 = arith.cmpi sgt, %15, %c-1_i32 : i32
    cf.cond_br %16, ^bb3, ^bb4
  ^bb3:  // pred: ^bb2
    %17 = arith.extui %2 : i32 to i64
    %18 = arith.extui %8 : i32 to i64
    %c20_i64_0 = arith.constant 20 : i64
    %19 = arith.muli %17, %c20_i64_0 : i64
    %20 = arith.addi %19, %18 : i64
    %21 = arith.index_cast %20 : i64 to index
    %22 = memref.load %arg0[%21] {handshake.name = "load1"} : memref<400xi32>
    %23 = arith.addi %9, %22 : i32
    %24 = arith.addi %7, %c1_i32 : i32
    cf.br ^bb5(%10, %23, %24, %6 : i32, i32, i32, i32)
  ^bb4:  // pred: ^bb2
    %25 = arith.extui %2 : i32 to i64
    %26 = arith.extui %8 : i32 to i64
    %c20_i64_1 = arith.constant 20 : i64
    %27 = arith.muli %25, %c20_i64_1 : i64
    %28 = arith.addi %27, %26 : i64
    %29 = arith.index_cast %28 : i64 to index
    %30 = memref.load %arg0[%29] {handshake.name = "load2"} : memref<400xi32>
    %31 = arith.addi %10, %30 : i32
    %32 = arith.addi %6, %c1_i32 : i32
    cf.br ^bb5(%31, %9, %7, %32 : i32, i32, i32, i32)
  ^bb5(%33: i32, %34: i32, %35: i32, %36: i32):  // 2 preds: ^bb3, ^bb4
    %37 = arith.addi %8, %c1_i32 : i32
    %38 = arith.cmpi ult, %37, %c20_i32 : i32
    cf.cond_br %38, ^bb2(%36, %35, %37, %34, %33 : i32, i32, i32, i32, i32), ^bb6(%33, %34, %35, %36 : i32, i32, i32, i32)
  ^bb6(%39: i32, %40: i32, %41: i32, %42: i32):  // pred: ^bb5
    %43 = arith.addi %2, %c1_i32 : i32
    %44 = arith.cmpi ult, %43, %c20_i32 : i32
    cf.cond_br %44, ^bb1(%42, %41, %43, %40, %39 : i32, i32, i32, i32, i32), ^bb7(%39, %40, %41, %42 : i32, i32, i32, i32)
  ^bb7(%45: i32, %46: i32, %47: i32, %48: i32):  // pred: ^bb6
    %c0 = arith.constant 0 : index
    memref.store %46, %arg1[%c0] {handshake.name = "store3"} : memref<4xi32>
    %c1_i64_2 = arith.constant 1 : i64
    %49 = arith.index_cast %c1_i64_2 : i64 to index
    memref.store %47, %arg1[%49] {handshake.name = "store4"} : memref<4xi32>
    %c2_i64_3 = arith.constant 2 : i64
    %50 = arith.index_cast %c2_i64_3 : i64 to index
    memref.store %45, %arg1[%50] {handshake.name = "store5"} : memref<4xi32>
    %c3_i64_4 = arith.constant 3 : i64
    %51 = arith.index_cast %c3_i64_4 : i64 to index
    memref.store %48, %arg1[%51] {handshake.name = "store6"} : memref<4xi32>
    return
  }
}
