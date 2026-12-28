module {
  func.func @sqrtsub(%arg0: i32) -> i32 {
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c2_i32 = arith.constant 2 : i32
    %true = arith.constant true
    %0 = arith.cmpi slt, %arg0, %c1_i32 : i32
    cf.cond_br %0, ^bb2(%c0_i32 : i32), ^bb1(%arg0, %c0_i32, %c1_i32 : i32, i32, i32)
  ^bb1(%1: i32, %2: i32, %3: i32):  // 2 preds: ^bb0, ^bb1
    %4 = arith.subi %1, %3 : i32
    %5 = arith.addi %3, %c2_i32 : i32
    %6 = arith.addi %2, %c1_i32 : i32
    %7 = arith.cmpi slt, %4, %5 : i32
    %8 = arith.subi %4, %5 : i32
    %9 = arith.addi %5, %c2_i32 : i32
    %10 = arith.addi %6, %c1_i32 : i32
    %11 = arith.cmpi slt, %8, %9 : i32
    %12 = arith.select %7, %4, %8 : i32
    %13 = arith.select %7, %5, %9 : i32
    %14 = arith.select %7, %6, %10 : i32
    %15 = arith.select %7, %true, %11 : i1
    %16 = arith.subi %8, %9 : i32
    %17 = arith.addi %9, %c2_i32 : i32
    %18 = arith.addi %10, %c1_i32 : i32
    %19 = arith.cmpi slt, %16, %17 : i32
    %20 = arith.select %15, %12, %16 : i32
    %21 = arith.select %15, %13, %17 : i32
    %22 = arith.select %15, %14, %18 : i32
    %23 = arith.select %15, %true, %19 : i1
    %24 = arith.subi %16, %17 : i32
    %25 = arith.addi %17, %c2_i32 : i32
    %26 = arith.addi %18, %c1_i32 : i32
    %27 = arith.cmpi slt, %24, %25 : i32
    %28 = arith.select %23, %20, %24 : i32
    %29 = arith.select %23, %21, %25 : i32
    %30 = arith.select %23, %22, %26 : i32
    %31 = arith.select %23, %true, %27 : i1
    cf.cond_br %31, ^bb2(%30 : i32), ^bb1(%28, %30, %29 : i32, i32, i32)
  ^bb2(%32: i32):  // 2 preds: ^bb0, ^bb1
    return %32 : i32
  }
}
