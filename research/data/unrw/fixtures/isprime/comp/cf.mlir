module {
  func.func @isprime(%arg0: i32) -> i32 {
    %c2_i32 = arith.constant 2 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %0 = arith.cmpi slt, %arg0, %c2_i32 : i32
    cf.cond_br %0, ^bb9(%c0_i32 : i32), ^bb1
  ^bb1:  // pred: ^bb0
    %1 = arith.cmpi sgt, %c4_i32, %arg0 : i32
    cf.cond_br %1, ^bb9(%c1_i32 : i32), ^bb3(%c2_i32 : i32)
  ^bb2:  // pred: ^bb8
    %2 = arith.muli %29, %29 : i32
    %3 = arith.cmpi sgt, %2, %arg0 : i32
    cf.cond_br %3, ^bb9(%c1_i32 : i32), ^bb3(%29 : i32)
  ^bb3(%4: i32):  // 2 preds: ^bb1, ^bb2
    %5 = arith.shrsi %arg0, %c1_i32 : i32
    cf.br ^bb4(%4 : i32)
  ^bb4(%6: i32):  // 2 preds: ^bb3, ^bb4
    %7 = arith.cmpi sgt, %6, %5 : i32
    %8 = arith.shli %6, %c1_i32 : i32
    %9 = arith.cmpi sgt, %8, %5 : i32
    %10 = arith.shli %8, %c1_i32 : i32
    %11 = arith.ori %7, %9 : i1
    %12 = arith.select %7, %6, %8 : i32
    cf.cond_br %11, ^bb5(%12 : i32), ^bb4(%10 : i32)
  ^bb5(%13: i32):  // pred: ^bb4
    %14 = arith.cmpi slt, %13, %4 : i32
    cf.cond_br %14, ^bb8(%arg0 : i32), ^bb6(%13, %arg0 : i32, i32)
  ^bb6(%15: i32, %16: i32):  // 2 preds: ^bb5, ^bb7
    %17 = arith.cmpi slt, %16, %15 : i32
    %18 = arith.subi %16, %15 : i32
    %19 = arith.select %17, %16, %18 : i32
    %20 = arith.shrsi %15, %c1_i32 : i32
    %21 = arith.cmpi slt, %20, %4 : i32
    cf.cond_br %21, ^bb8(%19 : i32), ^bb7
  ^bb7:  // pred: ^bb6
    %22 = arith.cmpi slt, %19, %20 : i32
    %23 = arith.subi %19, %20 : i32
    %24 = arith.select %22, %19, %23 : i32
    %25 = arith.shrsi %20, %c1_i32 : i32
    %26 = arith.cmpi slt, %25, %4 : i32
    cf.cond_br %26, ^bb8(%24 : i32), ^bb6(%25, %24 : i32, i32)
  ^bb8(%27: i32):  // 3 preds: ^bb5, ^bb6, ^bb7
    %28 = arith.cmpi eq, %27, %c0_i32 : i32
    %29 = arith.addi %4, %c1_i32 : i32
    cf.cond_br %28, ^bb9(%c0_i32 : i32), ^bb2
  ^bb9(%30: i32):  // 4 preds: ^bb0, ^bb1, ^bb2, ^bb8
    return %30 : i32
  }
}
