module {
  func.func @branchloop(%arg0: i32) -> i32 {
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c3_i32 = arith.constant 3 : i32
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.cmpi sgt, %arg0, %c1_i32 : i32
    cf.cond_br %0, ^bb1(%arg0, %c0_i32 : i32, i32), ^bb8(%c0_i32 : i32)
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb7
    %3 = arith.andi %1, %c1_i32 : i32
    %4 = arith.cmpi eq, %3, %c0_i32 : i32
    cf.cond_br %4, ^bb6, ^bb2
  ^bb2:  // pred: ^bb1
    %5 = arith.andi %1, %c3_i32 : i32
    %6 = arith.cmpi eq, %5, %c3_i32 : i32
    cf.cond_br %6, ^bb3(%1, %2 : i32, i32), ^bb5(%2, %1 : i32, i32)
  ^bb3(%7: i32, %8: i32):  // 2 preds: ^bb2, ^bb4
    %9 = arith.shrsi %7, %c1_i32 : i32
    %10 = arith.addi %8, %c1_i32 : i32
    %11 = arith.andi %9, %c3_i32 : i32
    %12 = arith.cmpi eq, %11, %c3_i32 : i32
    cf.cond_br %12, ^bb4, ^bb5(%10, %9 : i32, i32)
  ^bb4:  // pred: ^bb3
    %13 = arith.shrsi %9, %c1_i32 : i32
    %14 = arith.addi %8, %c2_i32 : i32
    %15 = arith.andi %13, %c3_i32 : i32
    %16 = arith.cmpi eq, %15, %c3_i32 : i32
    cf.cond_br %16, ^bb3(%13, %14 : i32, i32), ^bb5(%14, %13 : i32, i32)
  ^bb5(%17: i32, %18: i32):  // 3 preds: ^bb2, ^bb3, ^bb4
    %19 = arith.addi %18, %c1_i32 : i32
    cf.br ^bb7(%17, %19 : i32, i32)
  ^bb6:  // pred: ^bb1
    %20 = arith.shrsi %1, %c1_i32 : i32
    cf.br ^bb7(%2, %20 : i32, i32)
  ^bb7(%21: i32, %22: i32):  // 2 preds: ^bb5, ^bb6
    %23 = arith.addi %21, %c1_i32 : i32
    %24 = arith.cmpi sgt, %22, %c1_i32 : i32
    cf.cond_br %24, ^bb1(%22, %23 : i32, i32), ^bb8(%23 : i32)
  ^bb8(%25: i32):  // 2 preds: ^bb0, ^bb7
    return %25 : i32
  }
}
