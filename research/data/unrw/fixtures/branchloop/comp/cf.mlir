module {
  func.func @branchloop(%arg0: i32) -> i32 {
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c3_i32 = arith.constant 3 : i32
    %true = arith.constant true
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.cmpi sgt, %arg0, %c1_i32 : i32
    cf.cond_br %0, ^bb1(%arg0, %c0_i32 : i32, i32), ^bb7(%c0_i32 : i32)
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb6
    %3 = arith.andi %1, %c1_i32 : i32
    %4 = arith.cmpi eq, %3, %c0_i32 : i32
    cf.cond_br %4, ^bb5, ^bb2
  ^bb2:  // pred: ^bb1
    %5 = arith.andi %1, %c3_i32 : i32
    %6 = arith.cmpi eq, %5, %c3_i32 : i32
    cf.cond_br %6, ^bb3(%1, %2 : i32, i32), ^bb4(%2, %1 : i32, i32)
  ^bb3(%7: i32, %8: i32):  // 2 preds: ^bb2, ^bb3
    %9 = arith.shrsi %7, %c1_i32 : i32
    %10 = arith.addi %8, %c1_i32 : i32
    %11 = arith.andi %9, %c3_i32 : i32
    %12 = arith.cmpi eq, %11, %c3_i32 : i32
    %13 = arith.xori %12, %true : i1
    %14 = arith.shrsi %9, %c1_i32 : i32
    %15 = arith.addi %8, %c2_i32 : i32
    %16 = arith.andi %14, %c3_i32 : i32
    %17 = arith.cmpi eq, %16, %c3_i32 : i32
    %18 = arith.xori %17, %true : i1
    %19 = arith.ori %13, %18 : i1
    %20 = arith.select %13, %10, %15 : i32
    %21 = arith.select %13, %9, %14 : i32
    cf.cond_br %19, ^bb4(%20, %21 : i32, i32), ^bb3(%14, %15 : i32, i32)
  ^bb4(%22: i32, %23: i32):  // 2 preds: ^bb2, ^bb3
    %24 = arith.addi %23, %c1_i32 : i32
    cf.br ^bb6(%22, %24 : i32, i32)
  ^bb5:  // pred: ^bb1
    %25 = arith.shrsi %1, %c1_i32 : i32
    cf.br ^bb6(%2, %25 : i32, i32)
  ^bb6(%26: i32, %27: i32):  // 2 preds: ^bb4, ^bb5
    %28 = arith.addi %26, %c1_i32 : i32
    %29 = arith.cmpi sgt, %27, %c1_i32 : i32
    cf.cond_br %29, ^bb1(%27, %28 : i32, i32), ^bb7(%28 : i32)
  ^bb7(%30: i32):  // 2 preds: ^bb0, ^bb6
    return %30 : i32
  }
}
