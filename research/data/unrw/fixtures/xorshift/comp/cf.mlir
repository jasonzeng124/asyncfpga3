module {
  func.func @xorshift(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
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
    %5 = arith.addi %4, %c-2_i32 : i32
    cf.br ^bb3(%c0_i32, %arg0 : i32, i32)
  ^bb3(%6: i32, %7: i32):  // 2 preds: ^bb2, ^bb3
    %8 = arith.shli %7, %c13_i32 : i32
    %9 = arith.xori %7, %8 : i32
    %10 = arith.shrui %9, %c17_i32 : i32
    %11 = arith.xori %9, %10 : i32
    %12 = arith.shli %11, %c5_i32 : i32
    %13 = arith.xori %11, %12 : i32
    %14 = arith.shli %13, %c13_i32 : i32
    %15 = arith.xori %13, %14 : i32
    %16 = arith.shrui %15, %c17_i32 : i32
    %17 = arith.xori %15, %16 : i32
    %18 = arith.shli %17, %c5_i32 : i32
    %19 = arith.xori %17, %18 : i32
    %20 = arith.addi %6, %c2_i32 : i32
    %21 = arith.cmpi ne, %6, %5 : i32
    cf.cond_br %21, ^bb3(%20, %19 : i32, i32), ^bb4(%19, %19 : i32, i32)
  ^bb4(%22: i32, %23: i32):  // 2 preds: ^bb1, ^bb3
    %24 = arith.cmpi ne, %2, %c0_i32 : i32
    cf.cond_br %24, ^bb5, ^bb6(%22 : i32)
  ^bb5:  // pred: ^bb4
    %25 = arith.shli %23, %c13_i32 : i32
    %26 = arith.xori %23, %25 : i32
    %27 = arith.shrui %26, %c17_i32 : i32
    %28 = arith.xori %26, %27 : i32
    %29 = arith.shli %28, %c5_i32 : i32
    %30 = arith.xori %28, %29 : i32
    cf.br ^bb6(%30 : i32)
  ^bb6(%31: i32):  // 3 preds: ^bb0, ^bb4, ^bb5
    return %31 : i32
  }
}
