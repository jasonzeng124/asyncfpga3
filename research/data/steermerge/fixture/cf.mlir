module {
  func.func @collatz(%arg0: i32) -> i32 {
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c3_i32 = arith.constant 3 : i32
    %0 = arith.cmpi eq, %arg0, %c1_i32 : i32
    cf.cond_br %0, ^bb5(%c0_i32 : i32), ^bb1(%arg0, %c0_i32 : i32, i32)
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb4
    %3 = arith.andi %1, %c1_i32 : i32
    %4 = arith.cmpi eq, %3, %c0_i32 : i32
    cf.cond_br %4, ^bb2, ^bb3
  ^bb2:  // pred: ^bb1
    %5 = arith.shrsi %1, %c1_i32 : i32
    cf.br ^bb4(%5 : i32)
  ^bb3:  // pred: ^bb1
    %6 = arith.muli %1, %c3_i32 : i32
    %7 = arith.addi %6, %c1_i32 : i32
    cf.br ^bb4(%7 : i32)
  ^bb4(%8: i32):  // 2 preds: ^bb2, ^bb3
    %9 = arith.addi %2, %c1_i32 : i32
    %10 = arith.cmpi eq, %8, %c1_i32 : i32
    cf.cond_br %10, ^bb5(%9 : i32), ^bb1(%8, %9 : i32, i32)
  ^bb5(%11: i32):  // 2 preds: ^bb0, ^bb4
    return %11 : i32
  }
}
