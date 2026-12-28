module {
  func.func @usqrt(%arg0: i64) -> i32 {
    %c0_i64 = arith.constant 0 : i64
    %c0_i32 = arith.constant 0 : i32
    %c2_i64 = arith.constant 2 : i64
    %c30_i64 = arith.constant 30 : i64
    %c3_i64 = arith.constant 3 : i64
    %c1_i64 = arith.constant 1 : i64
    %c2_i32 = arith.constant 2 : i32
    %c32_i32 = arith.constant 32 : i32
    %c32_i64 = arith.constant 32 : i64
    cf.br ^bb1(%arg0, %c0_i64, %c0_i64, %c0_i32 : i64, i64, i64, i32)
  ^bb1(%0: i64, %1: i64, %2: i64, %3: i32):  // 2 preds: ^bb0, ^bb1
    %4 = arith.shli %2, %c2_i64 : i64
    %5 = arith.shrui %0, %c30_i64 : i64
    %6 = arith.andi %5, %c3_i64 : i64
    %7 = arith.ori %4, %6 : i64
    %8 = arith.shli %0, %c2_i64 : i64
    %9 = arith.shli %1, %c1_i64 : i64
    %10 = arith.shli %1, %c2_i64 : i64
    %11 = arith.ori %10, %c1_i64 : i64
    %12 = arith.cmpi ult, %7, %11 : i64
    %13 = arith.subi %7, %11 : i64
    %14 = arith.ori %9, %c1_i64 : i64
    %15 = arith.select %12, %7, %13 : i64
    %16 = arith.select %12, %9, %14 : i64
    %17 = arith.shli %15, %c2_i64 : i64
    %18 = arith.shrui %8, %c30_i64 : i64
    %19 = arith.andi %18, %c3_i64 : i64
    %20 = arith.ori %17, %19 : i64
    %21 = arith.shli %8, %c2_i64 : i64
    %22 = arith.shli %16, %c1_i64 : i64
    %23 = arith.shli %16, %c2_i64 : i64
    %24 = arith.ori %23, %c1_i64 : i64
    %25 = arith.cmpi ult, %20, %24 : i64
    %26 = arith.subi %20, %24 : i64
    %27 = arith.ori %22, %c1_i64 : i64
    %28 = arith.select %25, %20, %26 : i64
    %29 = arith.select %25, %22, %27 : i64
    %30 = arith.addi %3, %c2_i32 : i32
    %31 = arith.cmpi ult, %30, %c32_i32 : i32
    cf.cond_br %31, ^bb1(%21, %29, %28, %30 : i64, i64, i64, i32), ^bb2(%29 : i64)
  ^bb2(%32: i64):  // pred: ^bb1
    %33 = arith.shrui %32, %c32_i64 : i64
    %34 = arith.xori %32, %33 : i64
    %35 = arith.trunci %34 : i64 to i32
    return %35 : i32
  }
}
