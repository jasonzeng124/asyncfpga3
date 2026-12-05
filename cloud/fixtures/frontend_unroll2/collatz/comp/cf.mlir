module {
  func.func @collatz(%arg0: i32) -> i32 {
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c3_i32 = arith.constant 3 : i32
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.cmpi eq, %arg0, %c1_i32 : i32
    cf.cond_br %0, ^bb3(%c0_i32 : i32), ^bb1(%arg0, %c0_i32 : i32, i32)
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb2
    %3 = arith.andi %1, %c1_i32 : i32
    %4 = arith.cmpi eq, %3, %c0_i32 : i32
    %5 = arith.shrsi %1, %c1_i32 : i32
    %6 = arith.muli %1, %c3_i32 : i32
    %7 = arith.addi %6, %c1_i32 : i32
    %8 = arith.select %4, %5, %7 : i32
    %9 = arith.addi %2, %c1_i32 : i32
    %10 = arith.cmpi eq, %8, %c1_i32 : i32
    cf.cond_br %10, ^bb3(%9 : i32), ^bb2
  ^bb2:  // pred: ^bb1
    %11 = arith.andi %8, %c1_i32 : i32
    %12 = arith.cmpi eq, %11, %c0_i32 : i32
    %13 = arith.shrsi %8, %c1_i32 : i32
    %14 = arith.muli %8, %c3_i32 : i32
    %15 = arith.addi %14, %c1_i32 : i32
    %16 = arith.select %12, %13, %15 : i32
    %17 = arith.addi %2, %c2_i32 : i32
    %18 = arith.cmpi eq, %16, %c1_i32 : i32
    cf.cond_br %18, ^bb3(%17 : i32), ^bb1(%16, %17 : i32, i32)
  ^bb3(%19: i32):  // 3 preds: ^bb0, ^bb1, ^bb2
    return %19 : i32
  }
}
