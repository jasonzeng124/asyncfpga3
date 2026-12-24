module {
  func.func @ns_search(%arg0: i32, %arg1: memref<625xi32>, %arg2: memref<625xi32>) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c0_i64 = arith.constant 0 : i64
    %c1_i32 = arith.constant 1 : i32
    %c5_i32 = arith.constant 5 : i32
    %false = arith.constant false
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
    %c125_i64 = arith.constant 125 : i64
    %6 = arith.muli %1, %c125_i64 : i64
    %c25_i64 = arith.constant 25 : i64
    %7 = arith.muli %3, %c25_i64 : i64
    %c5_i64 = arith.constant 5 : i64
    %8 = arith.muli %5, %c5_i64 : i64
    %c0_i64_0 = arith.constant 0 : i64
    %9 = arith.addi %6, %7 : i64
    %10 = arith.addi %8, %c0_i64_0 : i64
    %11 = arith.addi %9, %10 : i64
    %12 = arith.index_cast %11 : i64 to index
    %13 = memref.load %arg1[%12] {handshake.name = "load0"} : memref<625xi32>
    cf.br ^bb4(%c0_i32, %13 : i32, i32)
  ^bb4(%14: i32, %15: i32):  // 2 preds: ^bb3, ^bb4
    %16 = arith.addi %14, %c1_i32 : i32
    %17 = arith.cmpi ult, %16, %c5_i32 : i32
    %18 = arith.select %17, %16, %14 : i32
    %19 = arith.extui %18 : i32 to i64
    %c125_i64_1 = arith.constant 125 : i64
    %20 = arith.muli %1, %c125_i64_1 : i64
    %c25_i64_2 = arith.constant 25 : i64
    %21 = arith.muli %3, %c25_i64_2 : i64
    %c5_i64_3 = arith.constant 5 : i64
    %22 = arith.muli %5, %c5_i64_3 : i64
    %23 = arith.addi %20, %21 : i64
    %24 = arith.addi %22, %19 : i64
    %25 = arith.addi %23, %24 : i64
    %26 = arith.index_cast %25 : i64 to index
    %27 = memref.load %arg1[%26] {handshake.name = "load1"} : memref<625xi32>
    %28 = arith.cmpi eq, %15, %arg0 : i32
    %29 = arith.select %28, %false, %17 : i1
    cf.cond_br %29, ^bb4(%16, %27 : i32, i32), ^bb5
  ^bb5:  // pred: ^bb4
    cf.cond_br %28, ^bb6(%0, %2, %4, %14 : i32, i32, i32, i32), ^bb7
  ^bb6(%30: i32, %31: i32, %32: i32, %33: i32):  // pred: ^bb5
    %34 = arith.extui %30 : i32 to i64
    %35 = arith.extui %31 : i32 to i64
    %36 = arith.extui %32 : i32 to i64
    %37 = arith.extui %33 : i32 to i64
    %c125_i64_4 = arith.constant 125 : i64
    %38 = arith.muli %34, %c125_i64_4 : i64
    %c25_i64_5 = arith.constant 25 : i64
    %39 = arith.muli %35, %c25_i64_5 : i64
    %c5_i64_6 = arith.constant 5 : i64
    %40 = arith.muli %36, %c5_i64_6 : i64
    %41 = arith.addi %38, %39 : i64
    %42 = arith.addi %40, %37 : i64
    %43 = arith.addi %41, %42 : i64
    %44 = arith.index_cast %43 : i64 to index
    %45 = memref.load %arg2[%44] {handshake.name = "load2"} : memref<625xi32>
    %46 = arith.addi %45, %15 : i32
    cf.br ^bb10(%46 : i32)
  ^bb7:  // pred: ^bb5
    %47 = arith.addi %4, %c1_i32 : i32
    %48 = arith.cmpi ult, %47, %c5_i32 : i32
    cf.cond_br %48, ^bb3(%47 : i32), ^bb8
  ^bb8:  // pred: ^bb7
    %49 = arith.addi %2, %c1_i32 : i32
    %50 = arith.cmpi ult, %49, %c5_i32 : i32
    cf.cond_br %50, ^bb2(%49 : i32), ^bb9
  ^bb9:  // pred: ^bb8
    %51 = arith.addi %0, %c1_i32 : i32
    %52 = arith.cmpi ult, %51, %c5_i32 : i32
    cf.cond_br %52, ^bb1(%51 : i32), ^bb10(%c-1_i32 : i32)
  ^bb10(%53: i32):  // 2 preds: ^bb6, ^bb9
    return %53 : i32
  }
}
