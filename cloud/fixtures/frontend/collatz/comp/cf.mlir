module {
  func.func @collatz(%arg0: i32) -> i32 {
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c3_i32 = arith.constant 3 : i32
    %true = arith.constant true
    %0 = arith.cmpi eq, %arg0, %c1_i32 : i32
    cf.cond_br %0, ^bb2(%c0_i32 : i32), ^bb1(%arg0, %c0_i32 : i32, i32)
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb1
    %3 = arith.andi %1, %c1_i32 : i32
    %4 = arith.cmpi eq, %3, %c0_i32 : i32
    %5 = arith.shrsi %1, %c1_i32 : i32
    %6 = arith.muli %1, %c3_i32 : i32
    %7 = arith.addi %6, %c1_i32 : i32
    %8 = arith.select %4, %5, %7 : i32
    %9 = arith.addi %2, %c1_i32 : i32
    %10 = arith.cmpi eq, %8, %c1_i32 : i32
    %11 = arith.andi %8, %c1_i32 : i32
    %12 = arith.cmpi eq, %11, %c0_i32 : i32
    %13 = arith.shrsi %8, %c1_i32 : i32
    %14 = arith.muli %8, %c3_i32 : i32
    %15 = arith.addi %14, %c1_i32 : i32
    %16 = arith.select %12, %13, %15 : i32
    %17 = arith.addi %9, %c1_i32 : i32
    %18 = arith.cmpi eq, %16, %c1_i32 : i32
    %19 = arith.select %10, %8, %16 : i32
    %20 = arith.select %10, %9, %17 : i32
    %21 = arith.select %10, %true, %18 : i1
    %22 = arith.andi %16, %c1_i32 : i32
    %23 = arith.cmpi eq, %22, %c0_i32 : i32
    %24 = arith.shrsi %16, %c1_i32 : i32
    %25 = arith.muli %16, %c3_i32 : i32
    %26 = arith.addi %25, %c1_i32 : i32
    %27 = arith.select %23, %24, %26 : i32
    %28 = arith.addi %17, %c1_i32 : i32
    %29 = arith.cmpi eq, %27, %c1_i32 : i32
    %30 = arith.select %21, %19, %27 : i32
    %31 = arith.select %21, %20, %28 : i32
    %32 = arith.select %21, %true, %29 : i1
    %33 = arith.andi %27, %c1_i32 : i32
    %34 = arith.cmpi eq, %33, %c0_i32 : i32
    %35 = arith.shrsi %27, %c1_i32 : i32
    %36 = arith.muli %27, %c3_i32 : i32
    %37 = arith.addi %36, %c1_i32 : i32
    %38 = arith.select %34, %35, %37 : i32
    %39 = arith.addi %28, %c1_i32 : i32
    %40 = arith.cmpi eq, %38, %c1_i32 : i32
    %41 = arith.select %32, %30, %38 : i32
    %42 = arith.select %32, %31, %39 : i32
    %43 = arith.select %32, %true, %40 : i1
    cf.cond_br %43, ^bb2(%42 : i32), ^bb1(%41, %42 : i32, i32)
  ^bb2(%44: i32):  // 2 preds: ^bb0, ^bb1
    return %44 : i32
  }
}
