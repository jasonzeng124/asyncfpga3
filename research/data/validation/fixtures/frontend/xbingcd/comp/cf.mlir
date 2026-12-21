module {
  func.func @xbingcd(%arg0: i64, %arg1: i64) -> i32 {
    %c0_i64 = arith.constant 0 : i64
    %c1_i64 = arith.constant 1 : i64
    %c32_i64 = arith.constant 32 : i64
    %0 = arith.cmpi eq, %arg0, %c0_i64 : i64
    cf.cond_br %0, ^bb5(%c1_i64, %c0_i64 : i64, i64), ^bb1(%arg0, %c0_i64, %c1_i64 : i64, i64, i64)
  ^bb1(%1: i64, %2: i64, %3: i64):  // 2 preds: ^bb0, ^bb4
    %4 = arith.andi %3, %c1_i64 : i64
    %5 = arith.cmpi eq, %4, %c0_i64 : i64
    cf.cond_br %5, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    %6 = arith.shrui %3, %c1_i64 : i64
    %7 = arith.shrui %2, %c1_i64 : i64
    cf.br ^bb4(%6, %7 : i64, i64)
  ^bb3:  // pred: ^bb1
    %8 = arith.xori %3, %arg1 : i64
    %9 = arith.shrui %8, %c1_i64 : i64
    %10 = arith.andi %3, %arg1 : i64
    %11 = arith.addi %9, %10 : i64
    %12 = arith.shrui %2, %c1_i64 : i64
    %13 = arith.addi %12, %arg0 : i64
    cf.br ^bb4(%11, %13 : i64, i64)
  ^bb4(%14: i64, %15: i64):  // 2 preds: ^bb2, ^bb3
    %16 = arith.shrui %1, %c1_i64 : i64
    %17 = arith.cmpi eq, %16, %c0_i64 : i64
    cf.cond_br %17, ^bb5(%14, %15 : i64, i64), ^bb1(%16, %15, %14 : i64, i64, i64)
  ^bb5(%18: i64, %19: i64):  // 2 preds: ^bb0, ^bb4
    %20 = arith.xori %18, %19 : i64
    %21 = arith.shrui %20, %c32_i64 : i64
    %22 = arith.xori %19, %21 : i64
    %23 = arith.xori %22, %18 : i64
    %24 = arith.trunci %23 : i64 to i32
    return %24 : i32
  }
}
