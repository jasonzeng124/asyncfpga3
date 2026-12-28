module {
  func.func @nested(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
    %c2_i32 = arith.constant 2 : i32
    %c3_i32 = arith.constant 3 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg0 : i32
    cf.cond_br %0, ^bb1, ^bb8(%c1_i32 : i32)
  ^bb1:  // pred: ^bb0
    %1 = arith.addi %arg1, %c-1_i32 : i32
    %2 = arith.shrui %arg1, %c1_i32 : i32
    %3 = arith.shli %2, %c1_i32 : i32
    %4 = arith.addi %3, %c-2_i32 : i32
    %5 = arith.shrui %4, %c1_i32 : i32
    %6 = arith.shli %5, %c1_i32 : i32
    %7 = arith.addi %6, %c2_i32 : i32
    cf.br ^bb2(%c0_i32, %c1_i32 : i32, i32)
  ^bb2(%8: i32, %9: i32):  // 2 preds: ^bb1, ^bb7
    %10 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %10, ^bb3, ^bb7(%9 : i32)
  ^bb3:  // pred: ^bb2
    %11 = arith.andi %arg1, %c1_i32 : i32
    %12 = arith.cmpi ult, %1, %c1_i32 : i32
    cf.cond_br %12, ^bb6(%c0_i32, %c0_i32, %9 : i32, i32, i32), ^bb4
  ^bb4:  // pred: ^bb3
    %13 = arith.subi %arg1, %11 : i32
    cf.br ^bb5(%c0_i32, %9 : i32, i32)
  ^bb5(%14: i32, %15: i32):  // 2 preds: ^bb4, ^bb5
    %16 = arith.shli %15, %c3_i32 : i32
    %17 = arith.xori %15, %16 : i32
    %18 = arith.addi %17, %8 : i32
    %19 = arith.addi %18, %14 : i32
    %20 = arith.addi %14, %c1_i32 : i32
    %21 = arith.shli %19, %c3_i32 : i32
    %22 = arith.xori %19, %21 : i32
    %23 = arith.addi %22, %8 : i32
    %24 = arith.addi %23, %20 : i32
    %25 = arith.addi %14, %c2_i32 : i32
    %26 = arith.cmpi ne, %25, %13 : i32
    cf.cond_br %26, ^bb5(%25, %24 : i32, i32), ^bb6(%24, %7, %24 : i32, i32, i32)
  ^bb6(%27: i32, %28: i32, %29: i32):  // 2 preds: ^bb3, ^bb5
    %30 = arith.cmpi ne, %11, %c0_i32 : i32
    %31 = arith.shli %29, %c3_i32 : i32
    %32 = arith.xori %29, %31 : i32
    %33 = arith.addi %32, %8 : i32
    %34 = arith.addi %33, %28 : i32
    %35 = arith.select %30, %34, %27 : i32
    cf.br ^bb7(%35 : i32)
  ^bb7(%36: i32):  // 2 preds: ^bb2, ^bb6
    %37 = arith.addi %8, %c1_i32 : i32
    %38 = arith.cmpi ne, %37, %arg0 : i32
    cf.cond_br %38, ^bb2(%37, %36 : i32, i32), ^bb8(%36 : i32)
  ^bb8(%39: i32):  // 2 preds: ^bb0, ^bb7
    return %39 : i32
  }
}
