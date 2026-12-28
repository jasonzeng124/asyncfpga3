module {
  func.func @branchloop(%arg0: i32) -> i32 {
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c3_i32 = arith.constant 3 : i32
    %false = arith.constant false
    %0 = arith.cmpi sgt, %arg0, %c1_i32 : i32
    cf.cond_br %0, ^bb1(%arg0, %c0_i32 : i32, i32), ^bb7(%c0_i32 : i32)
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb6
    %3 = arith.andi %1, %c1_i32 : i32
    %4 = arith.cmpi eq, %3, %c0_i32 : i32
    cf.cond_br %4, ^bb5, ^bb2
  ^bb2:  // pred: ^bb1
    %5 = arith.andi %1, %c3_i32 : i32
    %6 = arith.cmpi eq, %5, %c3_i32 : i32
    cf.cond_br %6, ^bb3(%1, %2 : i32, i32), ^bb4(%2, %1 : i32, i32)
  ^bb3(%7: i32, %8: i32):  // 2 preds: ^bb2, ^bb3
    %9 = arith.shrsi %7, %c1_i32 : i32
    %10 = arith.addi %8, %c1_i32 : i32
    %11 = arith.andi %9, %c3_i32 : i32
    %12 = arith.cmpi eq, %11, %c3_i32 : i32
    %13 = arith.shrsi %9, %c1_i32 : i32
    %14 = arith.addi %10, %c1_i32 : i32
    %15 = arith.andi %13, %c3_i32 : i32
    %16 = arith.cmpi eq, %15, %c3_i32 : i32
    %17 = arith.select %12, %13, %9 : i32
    %18 = arith.select %12, %14, %10 : i32
    %19 = arith.select %12, %16, %false : i1
    %20 = arith.shrsi %13, %c1_i32 : i32
    %21 = arith.addi %14, %c1_i32 : i32
    %22 = arith.andi %20, %c3_i32 : i32
    %23 = arith.cmpi eq, %22, %c3_i32 : i32
    %24 = arith.select %19, %20, %17 : i32
    %25 = arith.select %19, %21, %18 : i32
    %26 = arith.select %19, %23, %false : i1
    %27 = arith.shrsi %20, %c1_i32 : i32
    %28 = arith.addi %21, %c1_i32 : i32
    %29 = arith.andi %27, %c3_i32 : i32
    %30 = arith.cmpi eq, %29, %c3_i32 : i32
    %31 = arith.select %26, %27, %24 : i32
    %32 = arith.select %26, %28, %25 : i32
    %33 = arith.select %26, %30, %false : i1
    cf.cond_br %33, ^bb3(%31, %32 : i32, i32), ^bb4(%32, %31 : i32, i32)
  ^bb4(%34: i32, %35: i32):  // 2 preds: ^bb2, ^bb3
    %36 = arith.addi %35, %c1_i32 : i32
    cf.br ^bb6(%34, %36 : i32, i32)
  ^bb5:  // pred: ^bb1
    %37 = arith.shrsi %1, %c1_i32 : i32
    cf.br ^bb6(%2, %37 : i32, i32)
  ^bb6(%38: i32, %39: i32):  // 2 preds: ^bb4, ^bb5
    %40 = arith.addi %38, %c1_i32 : i32
    %41 = arith.cmpi sgt, %39, %c1_i32 : i32
    cf.cond_br %41, ^bb1(%39, %40 : i32, i32), ^bb7(%40 : i32)
  ^bb7(%42: i32):  // 2 preds: ^bb0, ^bb6
    return %42 : i32
  }
}
