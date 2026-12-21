module {
  func.func @prime(%arg0: i32) -> i8 {
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c9_i32 = arith.constant 9 : i32
    %c2_i32 = arith.constant 2 : i32
    %c3_i32 = arith.constant 3 : i32
    %false = arith.constant false
    %0 = arith.andi %arg0, %c1_i32 : i32
    %1 = arith.cmpi eq, %0, %c0_i32 : i32
    cf.cond_br %1, ^bb2, ^bb1
  ^bb1:  // pred: ^bb0
    %2 = arith.cmpi ugt, %c9_i32, %arg0 : i32
    cf.cond_br %2, ^bb5, ^bb4(%c3_i32 : i32)
  ^bb2:  // pred: ^bb0
    %3 = arith.cmpi eq, %arg0, %c2_i32 : i32
    cf.br ^bb6(%3 : i1)
  ^bb3:  // pred: ^bb4
    %4 = arith.muli %11, %11 : i32
    %5 = arith.cmpi ugt, %4, %arg0 : i32
    cf.cond_br %5, ^bb5, ^bb4(%11 : i32)
  ^bb4(%6: i32):  // 2 preds: ^bb1, ^bb3
    %7 = arith.divui %arg0, %6 : i32
    %8 = arith.muli %7, %6 : i32
    %9 = arith.subi %arg0, %8 : i32
    %10 = arith.cmpi eq, %9, %c0_i32 : i32
    %11 = arith.addi %6, %c2_i32 : i32
    cf.cond_br %10, ^bb6(%false : i1), ^bb3
  ^bb5:  // 2 preds: ^bb1, ^bb3
    %12 = arith.cmpi ugt, %arg0, %c1_i32 : i32
    cf.br ^bb6(%12 : i1)
  ^bb6(%13: i1):  // 3 preds: ^bb2, ^bb4, ^bb5
    %14 = arith.extui %13 : i1 to i8
    return %14 : i8
  }
}
