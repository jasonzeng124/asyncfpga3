module {
  func.func @prime(%arg0: i32) -> i8 {
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c9_i32 = arith.constant 9 : i32
    %c2_i32 = arith.constant 2 : i32
    %c3_i32 = arith.constant 3 : i32
    %true = arith.constant true
    %false = arith.constant false
    %0 = arith.andi %arg0, %c1_i32 : i32
    %1 = arith.cmpi eq, %0, %c0_i32 : i32
    cf.cond_br %1, ^bb2, ^bb1
  ^bb1:  // pred: ^bb0
    %2 = arith.cmpi ugt, %c9_i32, %arg0 : i32
    cf.cond_br %2, ^bb5, ^bb3(%c3_i32 : i32)
  ^bb2:  // pred: ^bb0
    %3 = arith.cmpi eq, %arg0, %c2_i32 : i32
    cf.br ^bb6(%3 : i1)
  ^bb3(%4: i32):  // 2 preds: ^bb1, ^bb3
    %5 = arith.divui %arg0, %4 : i32
    %6 = arith.muli %5, %4 : i32
    %7 = arith.subi %arg0, %6 : i32
    %8 = arith.cmpi eq, %7, %c0_i32 : i32
    %9 = arith.addi %4, %c2_i32 : i32
    %10 = arith.muli %9, %9 : i32
    %11 = arith.cmpi ugt, %10, %arg0 : i32
    %12 = arith.select %8, %true, %11 : i1
    cf.cond_br %12, ^bb4, ^bb3(%9 : i32)
  ^bb4:  // pred: ^bb3
    cf.cond_br %8, ^bb6(%false : i1), ^bb5
  ^bb5:  // 2 preds: ^bb1, ^bb4
    %13 = arith.cmpi ugt, %arg0, %c1_i32 : i32
    cf.br ^bb6(%13 : i1)
  ^bb6(%14: i1):  // 3 preds: ^bb2, ^bb4, ^bb5
    %15 = arith.extui %14 : i1 to i8
    return %15 : i8
  }
}
