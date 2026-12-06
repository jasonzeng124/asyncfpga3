module {
  func.func @stencil_2d(%arg0: memref<900xi32>, %arg1: memref<10xi32>, %arg2: memref<900xi32>) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c3_i32 = arith.constant 3 : i32
    %c30_i32 = arith.constant 30 : i32
    %c1_i32 = arith.constant 1 : i32
    %c2_i32 = arith.constant 2 : i32
    %c28_i32 = arith.constant 28 : i32
    cf.br ^bb1(%c0_i32 : i32)
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb6
    cf.br ^bb2(%c0_i32, %c0_i32 : i32, i32)
  ^bb2(%1: i32, %2: i32):  // 2 preds: ^bb1, ^bb5
    %3 = arith.muli %1, %c3_i32 : i32
    %4 = arith.muli %1, %c30_i32 : i32
    %5 = arith.addi %4, %0 : i32
    cf.br ^bb3(%c0_i32, %2 : i32, i32)
  ^bb3(%6: i32, %7: i32):  // 2 preds: ^bb2, ^bb4
    %8 = arith.addi %3, %6 : i32
    %9 = arith.extui %8 : i32 to i64
    %10 = arith.index_cast %9 : i64 to index
    %11 = memref.load %arg1[%10] {handshake.name = "load0"} : memref<10xi32>
    %12 = arith.addi %5, %6 : i32
    %13 = arith.extui %12 : i32 to i64
    %14 = arith.index_cast %13 : i64 to index
    %15 = memref.load %arg0[%14] {handshake.name = "load1"} : memref<900xi32>
    %16 = arith.muli %11, %15 : i32
    %17 = arith.addi %7, %16 : i32
    %18 = arith.addi %6, %c1_i32 : i32
    %19 = arith.cmpi ult, %18, %c3_i32 : i32
    cf.cond_br %19, ^bb4, ^bb5(%17 : i32)
  ^bb4:  // pred: ^bb3
    %20 = arith.addi %3, %18 : i32
    %21 = arith.extui %20 : i32 to i64
    %22 = arith.index_cast %21 : i64 to index
    %23 = memref.load %arg1[%22] {handshake.name = "load2"} : memref<10xi32>
    %24 = arith.addi %5, %18 : i32
    %25 = arith.extui %24 : i32 to i64
    %26 = arith.index_cast %25 : i64 to index
    %27 = memref.load %arg0[%26] {handshake.name = "load3"} : memref<900xi32>
    %28 = arith.muli %23, %27 : i32
    %29 = arith.addi %17, %28 : i32
    %30 = arith.addi %6, %c2_i32 : i32
    cf.br ^bb3(%30, %29 : i32, i32)
  ^bb5(%31: i32):  // pred: ^bb3
    %32 = arith.addi %1, %c1_i32 : i32
    %33 = arith.cmpi ne, %32, %c3_i32 : i32
    cf.cond_br %33, ^bb2(%32, %31 : i32, i32), ^bb6(%31 : i32)
  ^bb6(%34: i32):  // pred: ^bb5
    %35 = arith.extui %0 : i32 to i64
    %36 = arith.index_cast %35 : i64 to index
    memref.store %34, %arg2[%36] {handshake.name = "store4"} : memref<900xi32>
    %37 = arith.addi %0, %c1_i32 : i32
    %38 = arith.cmpi ne, %37, %c28_i32 : i32
    cf.cond_br %38, ^bb1(%37 : i32), ^bb7(%34 : i32)
  ^bb7(%39: i32):  // pred: ^bb6
    return %39 : i32
  }
}
