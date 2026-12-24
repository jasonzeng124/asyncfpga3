module {
  func.func @lfsrfind(%arg0: i32, %arg1: i32) -> i32 {
    %c65535_i32 = arith.constant 65535 : i32
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %c46080_i32 = arith.constant 46080 : i32
    %c2_i32 = arith.constant 2 : i32
    %c256_i32 = arith.constant 256 : i32
    %true = arith.constant true
    %0 = arith.andi %arg0, %c65535_i32 : i32
    %1 = arith.andi %arg1, %c65535_i32 : i32
    cf.br ^bb1(%c0_i32, %0 : i32, i32)
  ^bb1(%2: i32, %3: i32):  // 2 preds: ^bb0, ^bb1
    %4 = arith.cmpi eq, %3, %1 : i32
    %5 = arith.shrui %3, %c1_i32 : i32
    %6 = arith.andi %3, %c1_i32 : i32
    %7 = arith.cmpi eq, %6, %c0_i32 : i32
    %8 = arith.select %7, %c0_i32, %c46080_i32 : i32
    %9 = arith.xori %5, %8 : i32
    %10 = arith.addi %2, %c1_i32 : i32
    %11 = arith.cmpi eq, %9, %1 : i32
    %12 = arith.shrui %9, %c1_i32 : i32
    %13 = arith.andi %9, %c1_i32 : i32
    %14 = arith.cmpi eq, %13, %c0_i32 : i32
    %15 = arith.select %14, %c0_i32, %c46080_i32 : i32
    %16 = arith.xori %12, %15 : i32
    %17 = arith.addi %2, %c2_i32 : i32
    %18 = arith.cmpi ult, %17, %c256_i32 : i32
    %19 = arith.xori %18, %true : i1
    %20 = arith.ori %4, %11 : i1
    %21 = arith.ori %20, %19 : i1
    %22 = arith.select %11, %10, %c256_i32 : i32
    %23 = arith.select %4, %2, %22 : i32
    cf.cond_br %21, ^bb2(%23 : i32), ^bb1(%17, %16 : i32, i32)
  ^bb2(%24: i32):  // pred: ^bb1
    return %24 : i32
  }
}
