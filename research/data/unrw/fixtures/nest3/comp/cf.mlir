module {
  func.func @nest3(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c74565_i32 = arith.constant 74565 : i32
    %c3_i32 = arith.constant 3 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
    %c5_i32 = arith.constant 5 : i32
    %c4_i32 = arith.constant 4 : i32
    %c2_i32 = arith.constant 2 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg0 : i32
    %1 = arith.addi %arg1, %c-1_i32 : i32
    %2 = arith.addi %arg0, %c-1_i32 : i32
    cf.cond_br %0, ^bb1(%c74565_i32, %c0_i32 : i32, i32), ^bb10(%c74565_i32 : i32)
  ^bb1(%3: i32, %4: i32):  // 2 preds: ^bb0, ^bb9
    %5 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %5, ^bb2(%c0_i32, %3 : i32, i32), ^bb9(%3 : i32)
  ^bb2(%6: i32, %7: i32):  // 2 preds: ^bb1, ^bb8
    %8 = arith.xori %4, %6 : i32
    %9 = arith.andi %8, %c3_i32 : i32
    %10 = arith.cmpi ult, %c0_i32, %9 : i32
    cf.cond_br %10, ^bb3, ^bb8(%7 : i32)
  ^bb3:  // pred: ^bb2
    %11 = arith.addi %9, %c-1_i32 : i32
    %12 = arith.andi %9, %c1_i32 : i32
    %13 = arith.cmpi ult, %11, %c1_i32 : i32
    cf.cond_br %13, ^bb6(%c0_i32, %c0_i32, %7 : i32, i32, i32), ^bb4
  ^bb4:  // pred: ^bb3
    %14 = arith.subi %9, %12 : i32
    %15 = arith.addi %14, %c-2_i32 : i32
    cf.br ^bb5(%c0_i32, %7 : i32, i32)
  ^bb5(%16: i32, %17: i32):  // 2 preds: ^bb4, ^bb5
    %18 = arith.shrui %17, %c5_i32 : i32
    %19 = arith.xori %17, %18 : i32
    %20 = arith.shli %4, %c4_i32 : i32
    %21 = arith.shli %6, %c2_i32 : i32
    %22 = arith.xori %20, %21 : i32
    %23 = arith.xori %22, %16 : i32
    %24 = arith.addi %19, %23 : i32
    %25 = arith.addi %24, %c1_i32 : i32
    %26 = arith.addi %16, %c1_i32 : i32
    %27 = arith.shrui %25, %c5_i32 : i32
    %28 = arith.xori %25, %27 : i32
    %29 = arith.shli %4, %c4_i32 : i32
    %30 = arith.shli %6, %c2_i32 : i32
    %31 = arith.xori %29, %30 : i32
    %32 = arith.xori %31, %26 : i32
    %33 = arith.addi %28, %32 : i32
    %34 = arith.addi %33, %c1_i32 : i32
    %35 = arith.addi %16, %c2_i32 : i32
    %36 = arith.cmpi ne, %16, %15 : i32
    cf.cond_br %36, ^bb5(%35, %34 : i32, i32), ^bb6(%34, %35, %34 : i32, i32, i32)
  ^bb6(%37: i32, %38: i32, %39: i32):  // 2 preds: ^bb3, ^bb5
    %40 = arith.cmpi ne, %12, %c0_i32 : i32
    cf.cond_br %40, ^bb7, ^bb8(%37 : i32)
  ^bb7:  // pred: ^bb6
    %41 = arith.shrui %39, %c5_i32 : i32
    %42 = arith.xori %39, %41 : i32
    %43 = arith.shli %4, %c4_i32 : i32
    %44 = arith.shli %6, %c2_i32 : i32
    %45 = arith.xori %43, %44 : i32
    %46 = arith.xori %45, %38 : i32
    %47 = arith.addi %42, %46 : i32
    %48 = arith.addi %47, %c1_i32 : i32
    cf.br ^bb8(%48 : i32)
  ^bb8(%49: i32):  // 3 preds: ^bb2, ^bb6, ^bb7
    %50 = arith.addi %6, %c1_i32 : i32
    %51 = arith.cmpi ne, %6, %1 : i32
    cf.cond_br %51, ^bb2(%50, %49 : i32, i32), ^bb9(%49 : i32)
  ^bb9(%52: i32):  // 2 preds: ^bb1, ^bb8
    %53 = arith.addi %4, %c1_i32 : i32
    %54 = arith.cmpi ne, %4, %2 : i32
    cf.cond_br %54, ^bb1(%52, %53 : i32, i32), ^bb10(%52 : i32)
  ^bb10(%55: i32):  // 2 preds: ^bb0, ^bb9
    return %55 : i32
  }
}
