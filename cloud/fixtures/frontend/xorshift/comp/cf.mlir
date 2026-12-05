module {
  func.func @xorshift(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c13_i32 = arith.constant 13 : i32
    %c17_i32 = arith.constant 17 : i32
    %c5_i32 = arith.constant 5 : i32
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %0, ^bb1, ^bb6(%arg0 : i32)
  ^bb1:  // pred: ^bb0
    %1 = arith.addi %arg1, %c-1_i32 : i32
    %2 = arith.andi %arg1, %c1_i32 : i32
    %3 = arith.cmpi ult, %1, %c1_i32 : i32
    cf.cond_br %3, ^bb4(%c0_i32, %arg0 : i32, i32), ^bb2
  ^bb2:  // pred: ^bb1
    %4 = arith.subi %arg1, %2 : i32
    cf.br ^bb3(%c0_i32, %arg0 : i32, i32)
  ^bb3(%5: i32, %6: i32):  // 2 preds: ^bb2, ^bb3
    %7 = arith.shli %6, %c13_i32 : i32
    %8 = arith.xori %6, %7 : i32
    %9 = arith.shrui %8, %c17_i32 : i32
    %10 = arith.xori %8, %9 : i32
    %11 = arith.shli %10, %c5_i32 : i32
    %12 = arith.xori %10, %11 : i32
    %13 = arith.shli %12, %c13_i32 : i32
    %14 = arith.xori %12, %13 : i32
    %15 = arith.shrui %14, %c17_i32 : i32
    %16 = arith.xori %14, %15 : i32
    %17 = arith.shli %16, %c5_i32 : i32
    %18 = arith.xori %16, %17 : i32
    %19 = arith.addi %5, %c2_i32 : i32
    %20 = arith.cmpi ne, %19, %4 : i32
    cf.cond_br %20, ^bb3(%19, %18 : i32, i32), ^bb4(%18, %18 : i32, i32)
  ^bb4(%21: i32, %22: i32):  // 2 preds: ^bb1, ^bb3
    %23 = arith.cmpi ne, %2, %c0_i32 : i32
    cf.cond_br %23, ^bb5, ^bb6(%21 : i32)
  ^bb5:  // pred: ^bb4
    %24 = arith.shli %22, %c13_i32 : i32
    %25 = arith.xori %22, %24 : i32
    %26 = arith.shrui %25, %c17_i32 : i32
    %27 = arith.xori %25, %26 : i32
    %28 = arith.shli %27, %c5_i32 : i32
    %29 = arith.xori %27, %28 : i32
    cf.br ^bb6(%29 : i32)
  ^bb6(%30: i32):  // 3 preds: ^bb0, ^bb4, ^bb5
    return %30 : i32
  }
}
