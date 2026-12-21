module {
  func.func @modul64(%arg0: i64, %arg1: i64, %arg2: i64) -> i32 {
    %c1_i64 = arith.constant 1 : i64
    %c63_i64 = arith.constant 63 : i64
    %c65_i64 = arith.constant 65 : i64
    %c32_i64 = arith.constant 32 : i64
    cf.br ^bb1(%arg0, %arg1, %c1_i64 : i64, i64, i64)
  ^bb1(%0: i64, %1: i64, %2: i64):  // 2 preds: ^bb0, ^bb1
    %3 = arith.shrsi %0, %c63_i64 : i64
    %4 = arith.extui %0 : i64 to i128
    %5 = arith.extui %1 : i64 to i128
    %6 = arith.extui %c1_i64 : i64 to i128
    %c64_i128 = arith.constant 64 : i128
    %7 = arith.shli %4, %c64_i128 : i128
    %8 = arith.ori %7, %5 : i128
    %9 = arith.shli %8, %6 : i128
    %10 = arith.shrui %9, %c64_i128 : i128
    %11 = arith.trunci %10 : i128 to i64
    %12 = arith.shli %1, %c1_i64 : i64
    %13 = arith.ori %11, %3 : i64
    %14 = arith.cmpi ult, %13, %arg2 : i64
    %15 = arith.subi %11, %arg2 : i64
    %16 = arith.ori %12, %c1_i64 : i64
    %17 = arith.select %14, %12, %16 : i64
    %18 = arith.select %14, %11, %15 : i64
    %19 = arith.addi %2, %c1_i64 : i64
    %20 = arith.cmpi ult, %19, %c65_i64 : i64
    cf.cond_br %20, ^bb1(%18, %17, %19 : i64, i64, i64), ^bb2(%18 : i64)
  ^bb2(%21: i64):  // pred: ^bb1
    %22 = arith.shrui %21, %c32_i64 : i64
    %23 = arith.xori %21, %22 : i64
    %24 = arith.trunci %23 : i64 to i32
    return %24 : i32
  }
}
