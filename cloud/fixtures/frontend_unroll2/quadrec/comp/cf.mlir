module {
  func.func @quadrec(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c1013904242_i32 = arith.constant 1013904242 : i32
    %c1779033703_i32 = arith.constant 1779033703 : i32
    %c-1150833019_i32 = arith.constant -1150833019 : i32
    %c3_i32 = arith.constant 3 : i32
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %0, ^bb1, ^bb6(%c-1150833019_i32, %c1779033703_i32, %arg0, %c1013904242_i32 : i32, i32, i32, i32)
  ^bb1:  // pred: ^bb0
    %1 = arith.addi %arg1, %c-1_i32 : i32
    %2 = arith.andi %arg1, %c1_i32 : i32
    %3 = arith.cmpi ult, %1, %c1_i32 : i32
    cf.cond_br %3, ^bb4(%c0_i32, %c0_i32, %c0_i32, %c0_i32, %c1013904242_i32, %arg0, %c1779033703_i32, %c-1150833019_i32 : i32, i32, i32, i32, i32, i32, i32, i32), ^bb2
  ^bb2:  // pred: ^bb1
    %4 = arith.subi %arg1, %2 : i32
    cf.br ^bb3(%c0_i32, %c1013904242_i32, %arg0, %c1779033703_i32, %c-1150833019_i32 : i32, i32, i32, i32, i32)
  ^bb3(%5: i32, %6: i32, %7: i32, %8: i32, %9: i32):  // 2 preds: ^bb2, ^bb3
    %10 = arith.xori %8, %9 : i32
    %11 = arith.addi %7, %10 : i32
    %12 = arith.shrui %6, %c3_i32 : i32
    %13 = arith.addi %11, %12 : i32
    %14 = arith.xori %9, %6 : i32
    %15 = arith.addi %8, %14 : i32
    %16 = arith.shrui %13, %c3_i32 : i32
    %17 = arith.addi %15, %16 : i32
    %18 = arith.addi %5, %c2_i32 : i32
    %19 = arith.cmpi ne, %18, %4 : i32
    cf.cond_br %19, ^bb3(%18, %17, %9, %6, %13 : i32, i32, i32, i32, i32), ^bb4(%13, %9, %6, %17, %17, %9, %6, %13 : i32, i32, i32, i32, i32, i32, i32, i32)
  ^bb4(%20: i32, %21: i32, %22: i32, %23: i32, %24: i32, %25: i32, %26: i32, %27: i32):  // 2 preds: ^bb1, ^bb3
    %28 = arith.cmpi ne, %2, %c0_i32 : i32
    cf.cond_br %28, ^bb5, ^bb6(%20, %22, %21, %23 : i32, i32, i32, i32)
  ^bb5:  // pred: ^bb4
    %29 = arith.xori %26, %27 : i32
    %30 = arith.addi %25, %29 : i32
    %31 = arith.shrui %24, %c3_i32 : i32
    %32 = arith.addi %30, %31 : i32
    cf.br ^bb6(%24, %27, %26, %32 : i32, i32, i32, i32)
  ^bb6(%33: i32, %34: i32, %35: i32, %36: i32):  // 3 preds: ^bb0, ^bb4, ^bb5
    %37 = arith.shli %34, %c1_i32 : i32
    %38 = arith.shli %33, %c2_i32 : i32
    %39 = arith.xori %37, %38 : i32
    %40 = arith.shli %36, %c3_i32 : i32
    %41 = arith.xori %39, %40 : i32
    %42 = arith.xori %41, %35 : i32
    return %42 : i32
  }
}
