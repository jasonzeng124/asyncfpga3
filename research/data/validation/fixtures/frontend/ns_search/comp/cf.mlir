module {
  func.func @ns_search(%arg0: i32, %arg1: memref<625xi32>, %arg2: memref<625xi32>) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %c5_i32 = arith.constant 5 : i32
    %c-1_i32 = arith.constant -1 : i32
    cf.br ^bb1(%c0_i32 : i32)
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb9
    %1 = arith.extui %0 : i32 to i64
    cf.br ^bb2(%c0_i32 : i32)
  ^bb2(%2: i32):  // 2 preds: ^bb1, ^bb8
    %3 = arith.extui %2 : i32 to i64
    cf.br ^bb3(%c0_i32 : i32)
  ^bb3(%4: i32):  // 2 preds: ^bb2, ^bb7
    %5 = arith.extui %4 : i32 to i64
    cf.br ^bb4(%c0_i32 : i32)
  ^bb4(%6: i32):  // 2 preds: ^bb3, ^bb6
    %7 = arith.extui %6 : i32 to i64
    %c125_i64 = arith.constant 125 : i64
    %8 = arith.muli %1, %c125_i64 : i64
    %c25_i64 = arith.constant 25 : i64
    %9 = arith.muli %3, %c25_i64 : i64
    %c5_i64 = arith.constant 5 : i64
    %10 = arith.muli %5, %c5_i64 : i64
    %11 = arith.addi %8, %9 : i64
    %12 = arith.addi %10, %7 : i64
    %13 = arith.addi %11, %12 : i64
    %14 = arith.index_cast %13 : i64 to index
    %15 = memref.load %arg1[%14] {handshake.name = "load0"} : memref<625xi32>
    %16 = arith.cmpi eq, %15, %arg0 : i32
    cf.cond_br %16, ^bb5(%0, %2, %4, %6 : i32, i32, i32, i32), ^bb6
  ^bb5(%17: i32, %18: i32, %19: i32, %20: i32):  // pred: ^bb4
    %21 = arith.extui %17 : i32 to i64
    %22 = arith.extui %18 : i32 to i64
    %23 = arith.extui %19 : i32 to i64
    %24 = arith.extui %20 : i32 to i64
    %c125_i64_0 = arith.constant 125 : i64
    %25 = arith.muli %21, %c125_i64_0 : i64
    %c25_i64_1 = arith.constant 25 : i64
    %26 = arith.muli %22, %c25_i64_1 : i64
    %c5_i64_2 = arith.constant 5 : i64
    %27 = arith.muli %23, %c5_i64_2 : i64
    %28 = arith.addi %25, %26 : i64
    %29 = arith.addi %27, %24 : i64
    %30 = arith.addi %28, %29 : i64
    %31 = arith.index_cast %30 : i64 to index
    %32 = memref.load %arg2[%31] {handshake.name = "load1"} : memref<625xi32>
    %33 = arith.extui %17 : i32 to i64
    %34 = arith.extui %18 : i32 to i64
    %35 = arith.extui %19 : i32 to i64
    %36 = arith.extui %20 : i32 to i64
    %c125_i64_3 = arith.constant 125 : i64
    %37 = arith.muli %33, %c125_i64_3 : i64
    %c25_i64_4 = arith.constant 25 : i64
    %38 = arith.muli %34, %c25_i64_4 : i64
    %c5_i64_5 = arith.constant 5 : i64
    %39 = arith.muli %35, %c5_i64_5 : i64
    %40 = arith.addi %37, %38 : i64
    %41 = arith.addi %39, %36 : i64
    %42 = arith.addi %40, %41 : i64
    %43 = arith.index_cast %42 : i64 to index
    %44 = memref.load %arg1[%43] {handshake.name = "load2"} : memref<625xi32>
    %45 = arith.addi %32, %44 : i32
    cf.br ^bb10(%45 : i32)
  ^bb6:  // pred: ^bb4
    %46 = arith.addi %6, %c1_i32 : i32
    %47 = arith.cmpi ult, %46, %c5_i32 : i32
    cf.cond_br %47, ^bb4(%46 : i32), ^bb7
  ^bb7:  // pred: ^bb6
    %48 = arith.addi %4, %c1_i32 : i32
    %49 = arith.cmpi ult, %48, %c5_i32 : i32
    cf.cond_br %49, ^bb3(%48 : i32), ^bb8
  ^bb8:  // pred: ^bb7
    %50 = arith.addi %2, %c1_i32 : i32
    %51 = arith.cmpi ult, %50, %c5_i32 : i32
    cf.cond_br %51, ^bb2(%50 : i32), ^bb9
  ^bb9:  // pred: ^bb8
    %52 = arith.addi %0, %c1_i32 : i32
    %53 = arith.cmpi ult, %52, %c5_i32 : i32
    cf.cond_br %53, ^bb1(%52 : i32), ^bb10(%c-1_i32 : i32)
  ^bb10(%54: i32):  // 2 preds: ^bb5, ^bb9
    return %54 : i32
  }
}
