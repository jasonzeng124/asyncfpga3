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
    cf.br ^bb3(%c0_i32, %c0_i32 : i32, i32)
  ^bb3(%8: i32, %9: i32):  // 2 preds: ^bb2, ^bb3
    %10 = arith.muli %9, %arg0 : i32
    %11 = arith.xori %8, %c90_i32 : i32
    %12 = arith.addi %10, %11 : i32
    %13 = arith.addi %8, %c1_i32 : i32
    %14 = arith.muli %12, %arg0 : i32
    %15 = arith.xori %13, %c90_i32 : i32
    %16 = arith.addi %14, %15 : i32
    %17 = arith.addi %8, %c2_i32 : i32
    %18 = arith.cmpi ne, %17, %4 : i32
    cf.cond_br %18, ^bb3(%17, %16 : i32, i32), ^bb4(%16 : i32)
  ^bb4(%19: i32):  // pred: ^bb3
    %20 = arith.addi %7, %c2_i32 : i32
    cf.br ^bb5(%19, %20, %19 : i32, i32, i32)
  ^bb5(%21: i32, %22: i32, %23: i32):  // 2 preds: ^bb1, ^bb4
    %24 = arith.cmpi ne, %2, %c0_i32 : i32
    %25 = arith.muli %23, %arg0 : i32
    %26 = arith.xori %22, %c90_i32 : i32
    %27 = arith.addi %25, %26 : i32
    %28 = arith.select %24, %27, %21 : i32
    cf.br ^bb6(%28 : i32)
  ^bb6(%29: i32):  // 2 preds: ^bb0, ^bb5
    return %29 : i32
  }
}
