module {
  func.func @horner(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
    %c90_i32 = arith.constant 90 : i32
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %0, ^bb1, ^bb6(%c0_i32 : i32)
  ^bb1:  // pred: ^bb0
    %1 = arith.addi %arg1, %c-1_i32 : i32
    %2 = arith.andi %arg1, %c1_i32 : i32
    %3 = arith.cmpi ult, %1, %c1_i32 : i32
    cf.cond_br %3, ^bb5(%c0_i32, %c0_i32, %c0_i32 : i32, i32, i32), ^bb2
  ^bb2:  // pred: ^bb1
    %4 = arith.subi %arg1, %2 : i32
    %5 = arith.addi %4, %c-2_i32 : i32
    %6 = arith.shrui %5, %c1_i32 : i32
    %7 = arith.shli %6, %c1_i32 : i32
    %8 = arith.addi %4, %c-2_i32 : i32
    cf.br ^bb3(%c0_i32, %c0_i32 : i32, i32)
  ^bb3(%9: i32, %10: i32):  // 2 preds: ^bb2, ^bb3
    %11 = arith.muli %10, %arg0 : i32
    %12 = arith.xori %9, %c90_i32 : i32
    %13 = arith.addi %11, %12 : i32
    %14 = arith.addi %9, %c1_i32 : i32
    %15 = arith.muli %13, %arg0 : i32
    %16 = arith.xori %14, %c90_i32 : i32
    %17 = arith.addi %15, %16 : i32
    %18 = arith.addi %9, %c2_i32 : i32
    %19 = arith.cmpi ne, %9, %8 : i32
    cf.cond_br %19, ^bb3(%18, %17 : i32, i32), ^bb4(%17 : i32)
  ^bb4(%20: i32):  // pred: ^bb3
    %21 = arith.addi %7, %c2_i32 : i32
    cf.br ^bb5(%20, %21, %20 : i32, i32, i32)
  ^bb5(%22: i32, %23: i32, %24: i32):  // 2 preds: ^bb1, ^bb4
    %25 = arith.cmpi ne, %2, %c0_i32 : i32
    %26 = arith.muli %24, %arg0 : i32
    %27 = arith.xori %23, %c90_i32 : i32
    %28 = arith.addi %26, %27 : i32
    %29 = arith.select %25, %28, %22 : i32
    cf.br ^bb6(%29 : i32)
  ^bb6(%30: i32):  // 2 preds: ^bb0, ^bb5
    return %30 : i32
  }
}
