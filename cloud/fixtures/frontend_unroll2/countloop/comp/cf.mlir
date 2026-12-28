module {
  func.func @countloop(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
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
    %10 = arith.addi %9, %8 : i32
    %11 = arith.xori %10, %arg0 : i32
    %12 = arith.addi %8, %c1_i32 : i32
    %13 = arith.addi %11, %12 : i32
    %14 = arith.xori %13, %arg0 : i32
    %15 = arith.addi %8, %c2_i32 : i32
    %16 = arith.cmpi ne, %15, %4 : i32
    cf.cond_br %16, ^bb3(%15, %14 : i32, i32), ^bb4(%14 : i32)
  ^bb4(%17: i32):  // pred: ^bb3
    %18 = arith.addi %7, %c2_i32 : i32
    cf.br ^bb5(%17, %18, %17 : i32, i32, i32)
  ^bb5(%19: i32, %20: i32, %21: i32):  // 2 preds: ^bb1, ^bb4
    %22 = arith.cmpi ne, %2, %c0_i32 : i32
    %23 = arith.addi %21, %20 : i32
    %24 = arith.xori %23, %arg0 : i32
    %25 = arith.select %22, %24, %19 : i32
    cf.br ^bb6(%25 : i32)
  ^bb6(%26: i32):  // 2 preds: ^bb0, ^bb5
    return %26 : i32
  }
}
