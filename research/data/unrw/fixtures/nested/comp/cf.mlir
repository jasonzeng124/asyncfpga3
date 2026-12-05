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
    %8 = arith.addi %arg0, %c-1_i32 : i32
    cf.br ^bb2(%c0_i32, %c1_i32 : i32, i32)
  ^bb2(%9: i32, %10: i32):  // 2 preds: ^bb1, ^bb7
    %11 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %11, ^bb3, ^bb7(%10 : i32)
  ^bb3:  // pred: ^bb2
    %12 = arith.andi %arg1, %c1_i32 : i32
    %13 = arith.cmpi ult, %1, %c1_i32 : i32
    cf.cond_br %13, ^bb6(%c0_i32, %c0_i32, %10 : i32, i32, i32), ^bb4
  ^bb4:  // pred: ^bb3
    %14 = arith.subi %arg1, %12 : i32
    %15 = arith.addi %14, %c-2_i32 : i32
    cf.br ^bb5(%c0_i32, %10 : i32, i32)
  ^bb5(%16: i32, %17: i32):  // 2 preds: ^bb4, ^bb5
    %18 = arith.shli %17, %c3_i32 : i32
    %19 = arith.xori %17, %18 : i32
    %20 = arith.addi %19, %9 : i32
    %21 = arith.addi %20, %16 : i32
    %22 = arith.addi %16, %c1_i32 : i32
    %23 = arith.shli %21, %c3_i32 : i32
    %24 = arith.xori %21, %23 : i32
    %25 = arith.addi %24, %9 : i32
    %26 = arith.addi %25, %22 : i32
    %27 = arith.addi %16, %c2_i32 : i32
    %28 = arith.cmpi ne, %16, %15 : i32
    cf.cond_br %28, ^bb5(%27, %26 : i32, i32), ^bb6(%26, %7, %26 : i32, i32, i32)
  ^bb6(%29: i32, %30: i32, %31: i32):  // 2 preds: ^bb3, ^bb5
    %32 = arith.cmpi ne, %12, %c0_i32 : i32
    %33 = arith.shli %31, %c3_i32 : i32
    %34 = arith.xori %31, %33 : i32
    %35 = arith.addi %34, %9 : i32
    %36 = arith.addi %35, %30 : i32
    %37 = arith.select %32, %36, %29 : i32
    cf.br ^bb7(%37 : i32)
  ^bb7(%38: i32):  // 2 preds: ^bb2, ^bb6
    %39 = arith.addi %9, %c1_i32 : i32
    %40 = arith.cmpi ne, %9, %8 : i32
    cf.cond_br %40, ^bb2(%39, %38 : i32, i32), ^bb8(%38 : i32)
  ^bb8(%41: i32):  // 2 preds: ^bb0, ^bb7
    return %41 : i32
  }
}
