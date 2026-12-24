module {
  func.func @bit_count(%arg0: i64) -> i32 {
    %c0_i64 = arith.constant 0 : i64
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-1_i64 = arith.constant -1 : i64
    %true = arith.constant true
    %0 = arith.cmpi eq, %arg0, %c0_i64 : i64
    cf.cond_br %0, ^bb2(%c0_i32 : i32), ^bb1(%c0_i32, %arg0 : i32, i64)
  ^bb1(%1: i32, %2: i64):  // 2 preds: ^bb0, ^bb1
    %3 = arith.addi %1, %c1_i32 : i32
    %4 = arith.addi %2, %c-1_i64 : i64
    %5 = arith.andi %2, %4 : i64
    %6 = arith.cmpi eq, %5, %c0_i64 : i64
    %7 = arith.addi %3, %c1_i32 : i32
    %8 = arith.addi %5, %c-1_i64 : i64
    %9 = arith.andi %5, %8 : i64
    %10 = arith.cmpi eq, %9, %c0_i64 : i64
    %11 = arith.select %6, %3, %7 : i32
    %12 = arith.select %6, %5, %9 : i64
    %13 = arith.select %6, %true, %10 : i1
    %14 = arith.addi %7, %c1_i32 : i32
    %15 = arith.addi %9, %c-1_i64 : i64
    %16 = arith.andi %9, %15 : i64
    %17 = arith.cmpi eq, %16, %c0_i64 : i64
    %18 = arith.select %13, %11, %14 : i32
    %19 = arith.select %13, %12, %16 : i64
    %20 = arith.select %13, %true, %17 : i1
    %21 = arith.addi %14, %c1_i32 : i32
    %22 = arith.addi %16, %c-1_i64 : i64
    %23 = arith.andi %16, %22 : i64
    %24 = arith.cmpi eq, %23, %c0_i64 : i64
    %25 = arith.select %20, %18, %21 : i32
    %26 = arith.select %20, %19, %23 : i64
    %27 = arith.select %20, %true, %24 : i1
    cf.cond_br %27, ^bb2(%25 : i32), ^bb1(%25, %26 : i32, i64)
  ^bb2(%28: i32):  // 2 preds: ^bb0, ^bb1
    return %28 : i32
  }
}
