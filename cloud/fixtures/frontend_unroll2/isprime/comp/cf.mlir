module {
  func.func @isprime(%arg0: i32) -> i32 {
    %c2_i32 = arith.constant 2 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %0 = arith.cmpi slt, %arg0, %c2_i32 : i32
    cf.cond_br %0, ^bb10(%c0_i32 : i32), ^bb1
  ^bb1:  // pred: ^bb0
    %1 = arith.cmpi sgt, %c4_i32, %arg0 : i32
    cf.cond_br %1, ^bb10(%c1_i32 : i32), ^bb3(%c2_i32 : i32)
  ^bb2:  // pred: ^bb9
    %2 = arith.muli %27, %27 : i32
    %3 = arith.cmpi sgt, %2, %arg0 : i32
    cf.cond_br %3, ^bb10(%c1_i32 : i32), ^bb3(%27 : i32)
  ^bb3(%4: i32):  // 2 preds: ^bb1, ^bb2
    %5 = arith.shrsi %arg0, %c1_i32 : i32
    cf.br ^bb4(%4 : i32)
  ^bb4(%6: i32):  // 2 preds: ^bb3, ^bb5
    %7 = arith.cmpi sgt, %6, %5 : i32
    %8 = arith.shli %6, %c1_i32 : i32
    cf.cond_br %7, ^bb6(%6 : i32), ^bb5
  ^bb5:  // pred: ^bb4
    %9 = arith.cmpi sgt, %8, %5 : i32
    %10 = arith.shli %8, %c1_i32 : i32
    cf.cond_br %9, ^bb6(%8 : i32), ^bb4(%10 : i32)
  ^bb6(%11: i32):  // 2 preds: ^bb4, ^bb5
    %12 = arith.cmpi slt, %11, %4 : i32
    cf.cond_br %12, ^bb9(%arg0 : i32), ^bb7(%11, %arg0 : i32, i32)
  ^bb7(%13: i32, %14: i32):  // 2 preds: ^bb6, ^bb8
    %15 = arith.cmpi slt, %14, %13 : i32
    %16 = arith.subi %14, %13 : i32
    %17 = arith.select %15, %14, %16 : i32
    %18 = arith.shrsi %13, %c1_i32 : i32
    %19 = arith.cmpi slt, %18, %4 : i32
    cf.cond_br %19, ^bb9(%17 : i32), ^bb8
  ^bb8:  // pred: ^bb7
    %20 = arith.cmpi slt, %17, %18 : i32
    %21 = arith.subi %17, %18 : i32
    %22 = arith.select %20, %17, %21 : i32
    %23 = arith.shrsi %18, %c1_i32 : i32
    %24 = arith.cmpi slt, %23, %4 : i32
    cf.cond_br %24, ^bb9(%22 : i32), ^bb7(%23, %22 : i32, i32)
  ^bb9(%25: i32):  // 3 preds: ^bb6, ^bb7, ^bb8
    %26 = arith.cmpi eq, %25, %c0_i32 : i32
    %27 = arith.addi %4, %c1_i32 : i32
    cf.cond_br %26, ^bb10(%c0_i32 : i32), ^bb2
  ^bb10(%28: i32):  // 4 preds: ^bb0, ^bb1, ^bb2, ^bb9
    return %28 : i32
  }
}
