module {
  func.func @nest3(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c74565_i32 = arith.constant 74565 : i32
    %c3_i32 = arith.constant 3 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c5_i32 = arith.constant 5 : i32
    %c4_i32 = arith.constant 4 : i32
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg0 : i32
    cf.cond_br %0, ^bb1(%c74565_i32, %c0_i32 : i32, i32), ^bb10(%c74565_i32 : i32)
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb9
    %3 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %3, ^bb2(%c0_i32, %1 : i32, i32), ^bb9(%1 : i32)
  ^bb2(%4: i32, %5: i32):  // 2 preds: ^bb1, ^bb8
    %6 = arith.xori %2, %4 : i32
    %7 = arith.andi %6, %c3_i32 : i32
    %8 = arith.cmpi ult, %c0_i32, %7 : i32
    cf.cond_br %8, ^bb3, ^bb8(%5 : i32)
  ^bb3:  // pred: ^bb2
    %9 = arith.addi %7, %c-1_i32 : i32
    %10 = arith.andi %7, %c1_i32 : i32
    %11 = arith.cmpi ult, %9, %c1_i32 : i32
    cf.cond_br %11, ^bb6(%c0_i32, %c0_i32, %5 : i32, i32, i32), ^bb4
  ^bb4:  // pred: ^bb3
    %12 = arith.subi %7, %10 : i32
    cf.br ^bb5(%c0_i32, %5 : i32, i32)
  ^bb5(%13: i32, %14: i32):  // 2 preds: ^bb4, ^bb5
    %15 = arith.shrui %14, %c5_i32 : i32
    %16 = arith.xori %14, %15 : i32
    %17 = arith.shli %2, %c4_i32 : i32
    %18 = arith.shli %4, %c2_i32 : i32
    %19 = arith.xori %17, %18 : i32
    %20 = arith.xori %19, %13 : i32
    %21 = arith.addi %16, %20 : i32
    %22 = arith.addi %21, %c1_i32 : i32
    %23 = arith.addi %13, %c1_i32 : i32
    %24 = arith.shrui %22, %c5_i32 : i32
    %25 = arith.xori %22, %24 : i32
    %26 = arith.shli %2, %c4_i32 : i32
    %27 = arith.shli %4, %c2_i32 : i32
    %28 = arith.xori %26, %27 : i32
    %29 = arith.xori %28, %23 : i32
    %30 = arith.addi %25, %29 : i32
    %31 = arith.addi %30, %c1_i32 : i32
    %32 = arith.addi %13, %c2_i32 : i32
    %33 = arith.cmpi ne, %32, %12 : i32
    cf.cond_br %33, ^bb5(%32, %31 : i32, i32), ^bb6(%31, %32, %31 : i32, i32, i32)
  ^bb6(%34: i32, %35: i32, %36: i32):  // 2 preds: ^bb3, ^bb5
    %37 = arith.cmpi ne, %10, %c0_i32 : i32
    cf.cond_br %37, ^bb7, ^bb8(%34 : i32)
  ^bb7:  // pred: ^bb6
    %38 = arith.shrui %36, %c5_i32 : i32
    %39 = arith.xori %36, %38 : i32
    %40 = arith.shli %2, %c4_i32 : i32
    %41 = arith.shli %4, %c2_i32 : i32
    %42 = arith.xori %40, %41 : i32
    %43 = arith.xori %42, %35 : i32
    %44 = arith.addi %39, %43 : i32
    %45 = arith.addi %44, %c1_i32 : i32
    cf.br ^bb8(%45 : i32)
  ^bb8(%46: i32):  // 3 preds: ^bb2, ^bb6, ^bb7
    %47 = arith.addi %4, %c1_i32 : i32
    %48 = arith.cmpi ne, %47, %arg1 : i32
    cf.cond_br %48, ^bb2(%47, %46 : i32, i32), ^bb9(%46 : i32)
  ^bb9(%49: i32):  // 2 preds: ^bb1, ^bb8
    %50 = arith.addi %2, %c1_i32 : i32
    %51 = arith.cmpi ne, %50, %arg0 : i32
    cf.cond_br %51, ^bb1(%49, %50 : i32, i32), ^bb10(%49 : i32)
  ^bb10(%52: i32):  // 2 preds: ^bb0, ^bb9
    return %52 : i32
  }
}
