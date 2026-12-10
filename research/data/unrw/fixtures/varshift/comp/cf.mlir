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
    %8 = arith.addi %4, %c-2_i32 : i32
    cf.br ^bb3(%c0_i32, %c1540483477_i32 : i32, i32)
  ^bb3(%9: i32, %10: i32):  // 2 preds: ^bb2, ^bb3
    %11 = arith.shrui %10, %c27_i32 : i32
    %12 = arith.andi %11, %c7_i32 : i32
    %13 = arith.shli %10, %12 : i32
    %14 = arith.shrui %arg0, %11 : i32
    %15 = arith.xori %13, %14 : i32
    %16 = arith.xori %11, %c31_i32 : i32
    %17 = arith.shrsi %10, %16 : i32
    %18 = arith.xori %15, %17 : i32
    %19 = arith.xori %18, %9 : i32
    %20 = arith.addi %9, %c1_i32 : i32
    %21 = arith.shrui %19, %c27_i32 : i32
    %22 = arith.andi %21, %c7_i32 : i32
    %23 = arith.shli %19, %22 : i32
    %24 = arith.shrui %arg0, %21 : i32
    %25 = arith.xori %23, %24 : i32
    %26 = arith.xori %21, %c31_i32 : i32
    %27 = arith.shrsi %19, %26 : i32
    %28 = arith.xori %25, %27 : i32
    %29 = arith.xori %28, %20 : i32
    %30 = arith.addi %9, %c2_i32 : i32
    %31 = arith.cmpi ne, %9, %8 : i32
    cf.cond_br %31, ^bb3(%30, %29 : i32, i32), ^bb4(%29 : i32)
  ^bb4(%32: i32):  // pred: ^bb3
    %33 = arith.addi %7, %c2_i32 : i32
    cf.br ^bb5(%32, %33, %32 : i32, i32, i32)
  ^bb5(%34: i32, %35: i32, %36: i32):  // 2 preds: ^bb1, ^bb4
    %37 = arith.cmpi ne, %2, %c0_i32 : i32
    cf.cond_br %37, ^bb6, ^bb7(%34 : i32)
  ^bb6:  // pred: ^bb5
    %38 = arith.shrui %36, %c27_i32 : i32
    %39 = arith.andi %38, %c7_i32 : i32
    %40 = arith.shli %36, %39 : i32
    %41 = arith.shrui %arg0, %38 : i32
    %42 = arith.xori %40, %41 : i32
    %43 = arith.xori %38, %c31_i32 : i32
    %44 = arith.shrsi %36, %43 : i32
    %45 = arith.xori %42, %44 : i32
    %46 = arith.xori %45, %35 : i32
    cf.br ^bb7(%46 : i32)
  ^bb7(%47: i32):  // 3 preds: ^bb0, ^bb5, ^bb6
    return %47 : i32
  }
}
