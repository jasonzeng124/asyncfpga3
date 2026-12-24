module {
  func.func @quadrec(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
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
    %5 = arith.addi %4, %c-2_i32 : i32
    cf.br ^bb3(%c0_i32, %c1013904242_i32, %arg0, %c1779033703_i32, %c-1150833019_i32 : i32, i32, i32, i32, i32)
  ^bb3(%6: i32, %7: i32, %8: i32, %9: i32, %10: i32):  // 2 preds: ^bb2, ^bb3
    %11 = arith.xori %9, %10 : i32
    %12 = arith.addi %8, %11 : i32
    %13 = arith.shrui %7, %c3_i32 : i32
    %14 = arith.addi %12, %13 : i32
    %15 = arith.xori %10, %7 : i32
    %16 = arith.addi %9, %15 : i32
    %17 = arith.shrui %14, %c3_i32 : i32
    %18 = arith.addi %16, %17 : i32
    %19 = arith.addi %6, %c2_i32 : i32
    %20 = arith.cmpi ne, %6, %5 : i32
    cf.cond_br %20, ^bb3(%19, %18, %10, %7, %14 : i32, i32, i32, i32, i32), ^bb4(%14, %10, %7, %18, %18, %10, %7, %14 : i32, i32, i32, i32, i32, i32, i32, i32)
  ^bb4(%21: i32, %22: i32, %23: i32, %24: i32, %25: i32, %26: i32, %27: i32, %28: i32):  // 2 preds: ^bb1, ^bb3
    %29 = arith.cmpi ne, %2, %c0_i32 : i32
    cf.cond_br %29, ^bb5, ^bb6(%21, %23, %22, %24 : i32, i32, i32, i32)
  ^bb5:  // pred: ^bb4
    %30 = arith.xori %27, %28 : i32
    %31 = arith.addi %26, %30 : i32
    %32 = arith.shrui %25, %c3_i32 : i32
    %33 = arith.addi %31, %32 : i32
    cf.br ^bb6(%25, %28, %27, %33 : i32, i32, i32, i32)
  ^bb6(%34: i32, %35: i32, %36: i32, %37: i32):  // 3 preds: ^bb0, ^bb4, ^bb5
    %38 = arith.shli %35, %c1_i32 : i32
    %39 = arith.shli %34, %c2_i32 : i32
    %40 = arith.xori %38, %39 : i32
    %41 = arith.shli %37, %c3_i32 : i32
    %42 = arith.xori %40, %41 : i32
    %43 = arith.xori %42, %36 : i32
    return %43 : i32
  }
}
