module {
  func.func @twoloops(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
    %c7_i32 = arith.constant 7 : i32
    %c2_i32 = arith.constant 2 : i32
    %c255_i32 = arith.constant 255 : i32
    %c3_i32 = arith.constant 3 : i32
    %c40503_i32 = arith.constant 40503 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %0, ^bb1, ^bb6(%arg0 : i32)
  ^bb1:  // pred: ^bb0
    %1 = arith.addi %arg1, %c-1_i32 : i32
    %2 = arith.andi %arg1, %c1_i32 : i32
    %3 = arith.cmpi ult, %1, %c1_i32 : i32
    cf.cond_br %3, ^bb5(%c0_i32, %arg0, %c0_i32 : i32, i32, i32), ^bb2
  ^bb2:  // pred: ^bb1
    %4 = arith.subi %arg1, %2 : i32
    %5 = arith.addi %4, %c-2_i32 : i32
    %6 = arith.shrui %5, %c1_i32 : i32
    %7 = arith.shli %6, %c1_i32 : i32
    cf.br ^bb3(%arg0, %c0_i32 : i32, i32)
  ^bb3(%8: i32, %9: i32):  // 2 preds: ^bb2, ^bb3
    %10 = arith.shli %8, %c7_i32 : i32
    %11 = arith.xori %8, %10 : i32
    %12 = arith.addi %11, %9 : i32
    %13 = arith.addi %9, %c1_i32 : i32
    %14 = arith.shli %12, %c7_i32 : i32
    %15 = arith.xori %12, %14 : i32
    %16 = arith.addi %15, %13 : i32
    %17 = arith.addi %9, %c2_i32 : i32
    %18 = arith.cmpi ne, %17, %4 : i32
    cf.cond_br %18, ^bb3(%16, %17 : i32, i32), ^bb4(%16 : i32)
  ^bb4(%19: i32):  // pred: ^bb3
    %20 = arith.addi %7, %c2_i32 : i32
    cf.br ^bb5(%19, %19, %20 : i32, i32, i32)
  ^bb5(%21: i32, %22: i32, %23: i32):  // 2 preds: ^bb1, ^bb4
    %24 = arith.cmpi ne, %2, %c0_i32 : i32
    %25 = arith.shli %22, %c7_i32 : i32
    %26 = arith.xori %22, %25 : i32
    %27 = arith.addi %26, %23 : i32
    %28 = arith.select %24, %27, %21 : i32
    cf.br ^bb6(%28 : i32)
  ^bb6(%29: i32):  // 2 preds: ^bb0, ^bb5
    %30 = arith.andi %29, %c255_i32 : i32
    %31 = arith.cmpi ult, %c0_i32, %30 : i32
    cf.cond_br %31, ^bb7, ^bb11(%29 : i32)
  ^bb7:  // pred: ^bb6
    %32 = arith.addi %30, %c-1_i32 : i32
    %33 = arith.andi %30, %c1_i32 : i32
    %34 = arith.cmpi ult, %32, %c1_i32 : i32
    cf.cond_br %34, ^bb10(%c0_i32, %29 : i32, i32), ^bb8
  ^bb8:  // pred: ^bb7
    %35 = arith.subi %30, %33 : i32
    cf.br ^bb9(%c0_i32, %29 : i32, i32)
  ^bb9(%36: i32, %37: i32):  // 2 preds: ^bb8, ^bb9
    %38 = arith.shrui %37, %c3_i32 : i32
    %39 = arith.xori %37, %38 : i32
    %40 = arith.addi %39, %c40503_i32 : i32
    %41 = arith.shrui %40, %c3_i32 : i32
    %42 = arith.xori %40, %41 : i32
    %43 = arith.addi %42, %c40503_i32 : i32
    %44 = arith.addi %36, %c2_i32 : i32
    %45 = arith.cmpi ne, %44, %35 : i32
    cf.cond_br %45, ^bb9(%44, %43 : i32, i32), ^bb10(%43, %43 : i32, i32)
  ^bb10(%46: i32, %47: i32):  // 2 preds: ^bb7, ^bb9
    %48 = arith.cmpi ne, %33, %c0_i32 : i32
    %49 = arith.shrui %47, %c3_i32 : i32
    %50 = arith.xori %47, %49 : i32
    %51 = arith.addi %50, %c40503_i32 : i32
    %52 = arith.select %48, %51, %46 : i32
    cf.br ^bb11(%52 : i32)
  ^bb11(%53: i32):  // 2 preds: ^bb6, ^bb10
    return %53 : i32
  }
}
