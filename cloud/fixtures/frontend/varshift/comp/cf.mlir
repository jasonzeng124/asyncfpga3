module {
  func.func @varshift(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
    %c1540483477_i32 = arith.constant 1540483477 : i32
    %c27_i32 = arith.constant 27 : i32
    %c7_i32 = arith.constant 7 : i32
    %c31_i32 = arith.constant 31 : i32
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %0, ^bb1, ^bb7(%c1540483477_i32 : i32)
  ^bb1:  // pred: ^bb0
    %1 = arith.addi %arg1, %c-1_i32 : i32
    %2 = arith.andi %arg1, %c1_i32 : i32
    %3 = arith.cmpi ult, %1, %c1_i32 : i32
    cf.cond_br %3, ^bb5(%c0_i32, %c0_i32, %c1540483477_i32 : i32, i32, i32), ^bb2
  ^bb2:  // pred: ^bb1
    %4 = arith.subi %arg1, %2 : i32
    %5 = arith.addi %4, %c-2_i32 : i32
    %6 = arith.shrui %5, %c1_i32 : i32
    %7 = arith.shli %6, %c1_i32 : i32
    cf.br ^bb3(%c0_i32, %c1540483477_i32 : i32, i32)
  ^bb3(%8: i32, %9: i32):  // 2 preds: ^bb2, ^bb3
    %10 = arith.shrui %9, %c27_i32 : i32
    %11 = arith.andi %10, %c7_i32 : i32
    %12 = arith.shli %9, %11 : i32
    %13 = arith.shrui %arg0, %10 : i32
    %14 = arith.xori %12, %13 : i32
    %15 = arith.xori %10, %c31_i32 : i32
    %16 = arith.shrsi %9, %15 : i32
    %17 = arith.xori %14, %16 : i32
    %18 = arith.xori %17, %8 : i32
    %19 = arith.addi %8, %c1_i32 : i32
    %20 = arith.shrui %18, %c27_i32 : i32
    %21 = arith.andi %20, %c7_i32 : i32
    %22 = arith.shli %18, %21 : i32
    %23 = arith.shrui %arg0, %20 : i32
    %24 = arith.xori %22, %23 : i32
    %25 = arith.xori %20, %c31_i32 : i32
    %26 = arith.shrsi %18, %25 : i32
    %27 = arith.xori %24, %26 : i32
    %28 = arith.xori %27, %19 : i32
    %29 = arith.addi %8, %c2_i32 : i32
    %30 = arith.cmpi ne, %29, %4 : i32
    cf.cond_br %30, ^bb3(%29, %28 : i32, i32), ^bb4(%28 : i32)
  ^bb4(%31: i32):  // pred: ^bb3
    %32 = arith.addi %7, %c2_i32 : i32
    cf.br ^bb5(%31, %32, %31 : i32, i32, i32)
  ^bb5(%33: i32, %34: i32, %35: i32):  // 2 preds: ^bb1, ^bb4
    %36 = arith.cmpi ne, %2, %c0_i32 : i32
    cf.cond_br %36, ^bb6, ^bb7(%33 : i32)
  ^bb6:  // pred: ^bb5
    %37 = arith.shrui %35, %c27_i32 : i32
    %38 = arith.andi %37, %c7_i32 : i32
    %39 = arith.shli %35, %38 : i32
    %40 = arith.shrui %arg0, %37 : i32
    %41 = arith.xori %39, %40 : i32
    %42 = arith.xori %37, %c31_i32 : i32
    %43 = arith.shrsi %35, %42 : i32
    %44 = arith.xori %41, %43 : i32
    %45 = arith.xori %44, %34 : i32
    cf.br ^bb7(%45 : i32)
  ^bb7(%46: i32):  // 3 preds: ^bb0, ^bb5, ^bb6
    return %46 : i32
  }
}
