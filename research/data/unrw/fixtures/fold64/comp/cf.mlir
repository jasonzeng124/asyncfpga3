module {
  func.func @fold64(%arg0: i64) -> i32 {
    %c255_i32 = arith.constant 255 : i32
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
    %c81985529216486895_i64 = arith.constant 81985529216486895 : i64
    %c7_i64 = arith.constant 7 : i64
    %c3_i64 = arith.constant 3 : i64
    %c11_i64 = arith.constant 11 : i64
    %c2_i32 = arith.constant 2 : i32
    %c0_i64 = arith.constant 0 : i64
    %c32_i64 = arith.constant 32 : i64
    %0 = arith.trunci %arg0 : i64 to i32
    %1 = arith.andi %0, %c255_i32 : i32
    %2 = arith.cmpi ult, %c0_i32, %1 : i32
    cf.cond_br %2, ^bb1, ^bb6(%c81985529216486895_i64 : i64)
  ^bb1:  // pred: ^bb0
    %3 = arith.addi %1, %c-1_i32 : i32
    %4 = arith.andi %1, %c1_i32 : i32
    %5 = arith.cmpi ult, %3, %c1_i32 : i32
    cf.cond_br %5, ^bb4(%c0_i64, %arg0, %c81985529216486895_i64 : i64, i64, i64), ^bb2
  ^bb2:  // pred: ^bb1
    %6 = arith.subi %1, %4 : i32
    %7 = arith.addi %6, %c-2_i32 : i32
    cf.br ^bb3(%c0_i32, %arg0, %c81985529216486895_i64 : i32, i64, i64)
  ^bb3(%8: i32, %9: i64, %10: i64):  // 2 preds: ^bb2, ^bb3
    %11 = arith.shli %10, %c7_i64 : i64
    %12 = arith.xori %9, %11 : i64
    %13 = arith.addi %10, %12 : i64
    %14 = arith.cmpi ult, %13, %9 : i64
    %15 = arith.shrui %9, %c3_i64 : i64
    %16 = arith.addi %13, %15 : i64
    %17 = arith.select %14, %16, %13 : i64
    %18 = arith.shrui %9, %c11_i64 : i64
    %19 = arith.xori %9, %18 : i64
    %20 = arith.shli %17, %c7_i64 : i64
    %21 = arith.xori %19, %20 : i64
    %22 = arith.addi %17, %21 : i64
    %23 = arith.cmpi ult, %22, %19 : i64
    %24 = arith.shrui %19, %c3_i64 : i64
    %25 = arith.addi %22, %24 : i64
    %26 = arith.select %23, %25, %22 : i64
    %27 = arith.shrui %19, %c11_i64 : i64
    %28 = arith.xori %19, %27 : i64
    %29 = arith.addi %8, %c2_i32 : i32
    %30 = arith.cmpi ne, %8, %7 : i32
    cf.cond_br %30, ^bb3(%29, %28, %26 : i32, i64, i64), ^bb4(%26, %28, %26 : i64, i64, i64)
  ^bb4(%31: i64, %32: i64, %33: i64):  // 2 preds: ^bb1, ^bb3
    %34 = arith.cmpi ne, %4, %c0_i32 : i32
    cf.cond_br %34, ^bb5, ^bb6(%31 : i64)
  ^bb5:  // pred: ^bb4
    %35 = arith.shli %33, %c7_i64 : i64
    %36 = arith.xori %32, %35 : i64
    %37 = arith.addi %33, %36 : i64
    %38 = arith.cmpi ult, %37, %32 : i64
    %39 = arith.shrui %32, %c3_i64 : i64
    %40 = arith.addi %37, %39 : i64
    %41 = arith.select %38, %40, %37 : i64
    cf.br ^bb6(%41 : i64)
  ^bb6(%42: i64):  // 3 preds: ^bb0, ^bb4, ^bb5
    %43 = arith.shrui %42, %c32_i64 : i64
    %44 = arith.xori %42, %43 : i64
    %45 = arith.trunci %44 : i64 to i32
    return %45 : i32
  }
}
