module {
  func.func @fold64(%arg0: i64) -> i32 {
    %c255_i32 = arith.constant 255 : i32
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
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
    cf.br ^bb3(%c0_i32, %arg0, %c81985529216486895_i64 : i32, i64, i64)
  ^bb3(%7: i32, %8: i64, %9: i64):  // 2 preds: ^bb2, ^bb3
    %10 = arith.shli %9, %c7_i64 : i64
    %11 = arith.xori %8, %10 : i64
    %12 = arith.addi %9, %11 : i64
    %13 = arith.cmpi ult, %12, %8 : i64
    %14 = arith.shrui %8, %c3_i64 : i64
    %15 = arith.addi %12, %14 : i64
    %16 = arith.select %13, %15, %12 : i64
    %17 = arith.shrui %8, %c11_i64 : i64
    %18 = arith.xori %8, %17 : i64
    %19 = arith.shli %16, %c7_i64 : i64
    %20 = arith.xori %18, %19 : i64
    %21 = arith.addi %16, %20 : i64
    %22 = arith.cmpi ult, %21, %18 : i64
    %23 = arith.shrui %18, %c3_i64 : i64
    %24 = arith.addi %21, %23 : i64
    %25 = arith.select %22, %24, %21 : i64
    %26 = arith.shrui %18, %c11_i64 : i64
    %27 = arith.xori %18, %26 : i64
    %28 = arith.addi %7, %c2_i32 : i32
    %29 = arith.cmpi ne, %28, %6 : i32
    cf.cond_br %29, ^bb3(%28, %27, %25 : i32, i64, i64), ^bb4(%25, %27, %25 : i64, i64, i64)
  ^bb4(%30: i64, %31: i64, %32: i64):  // 2 preds: ^bb1, ^bb3
    %33 = arith.cmpi ne, %4, %c0_i32 : i32
    cf.cond_br %33, ^bb5, ^bb6(%30 : i64)
  ^bb5:  // pred: ^bb4
    %34 = arith.shli %32, %c7_i64 : i64
    %35 = arith.xori %31, %34 : i64
    %36 = arith.addi %32, %35 : i64
    %37 = arith.cmpi ult, %36, %31 : i64
    %38 = arith.shrui %31, %c3_i64 : i64
    %39 = arith.addi %36, %38 : i64
    %40 = arith.select %37, %39, %36 : i64
    cf.br ^bb6(%40 : i64)
  ^bb6(%41: i64):  // 3 preds: ^bb0, ^bb4, ^bb5
    %42 = arith.shrui %41, %c32_i64 : i64
    %43 = arith.xori %41, %42 : i64
    %44 = arith.trunci %43 : i64 to i32
    return %44 : i32
  }
}
