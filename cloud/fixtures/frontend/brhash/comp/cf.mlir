module {
  func.func @brhash(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
    %c9_i32 = arith.constant 9 : i32
    %c2_i32 = arith.constant 2 : i32
    %c5_i32 = arith.constant 5 : i32
    %c625341585_i32 = arith.constant 625341585 : i32
    %c-306674912_i32 = arith.constant -306674912 : i32
    %c17_i32 = arith.constant 17 : i32
    %c13_i32 = arith.constant 13 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %0, ^bb1, ^bb7(%arg0 : i32)
  ^bb1:  // pred: ^bb0
    %1 = arith.addi %arg1, %c-1_i32 : i32
    %2 = arith.andi %arg1, %c1_i32 : i32
    %3 = arith.cmpi ult, %1, %c1_i32 : i32
    cf.cond_br %3, ^bb5(%c0_i32, %c0_i32, %arg0 : i32, i32, i32), ^bb2
  ^bb2:  // pred: ^bb1
    %4 = arith.subi %arg1, %2 : i32
    %5 = arith.addi %4, %c-2_i32 : i32
    %6 = arith.shrui %5, %c1_i32 : i32
    %7 = arith.shli %6, %c1_i32 : i32
    cf.br ^bb3(%c0_i32, %arg0 : i32, i32)
  ^bb3(%8: i32, %9: i32):  // 2 preds: ^bb2, ^bb3
    %10 = arith.andi %9, %c1_i32 : i32
    %11 = arith.cmpi eq, %10, %c0_i32 : i32
    %12 = arith.shli %9, %c9_i32 : i32
    %13 = arith.xori %9, %12 : i32
    %14 = arith.shrui %13, %c2_i32 : i32
    %15 = arith.shli %8, %c1_i32 : i32
    %16 = arith.addi %14, %15 : i32
    %17 = arith.shli %16, %c5_i32 : i32
    %18 = arith.xori %16, %17 : i32
    %19 = arith.xori %18, %c625341585_i32 : i32
    %20 = arith.shrui %9, %c1_i32 : i32
    %21 = arith.xori %20, %c-306674912_i32 : i32
    %22 = arith.muli %21, %c17_i32 : i32
    %23 = arith.addi %22, %8 : i32
    %24 = arith.shrui %23, %c13_i32 : i32
    %25 = arith.xori %23, %24 : i32
    %26 = arith.select %11, %19, %25 : i32
    %27 = arith.addi %8, %c1_i32 : i32
    %28 = arith.andi %26, %c1_i32 : i32
    %29 = arith.cmpi eq, %28, %c0_i32 : i32
    %30 = arith.shli %26, %c9_i32 : i32
    %31 = arith.xori %26, %30 : i32
    %32 = arith.shrui %31, %c2_i32 : i32
    %33 = arith.shli %27, %c1_i32 : i32
    %34 = arith.addi %32, %33 : i32
    %35 = arith.shli %34, %c5_i32 : i32
    %36 = arith.xori %34, %35 : i32
    %37 = arith.xori %36, %c625341585_i32 : i32
    %38 = arith.shrui %26, %c1_i32 : i32
    %39 = arith.xori %38, %c-306674912_i32 : i32
    %40 = arith.muli %39, %c17_i32 : i32
    %41 = arith.addi %40, %27 : i32
    %42 = arith.shrui %41, %c13_i32 : i32
    %43 = arith.xori %41, %42 : i32
    %44 = arith.select %29, %37, %43 : i32
    %45 = arith.addi %8, %c2_i32 : i32
    %46 = arith.cmpi ne, %45, %4 : i32
    cf.cond_br %46, ^bb3(%45, %44 : i32, i32), ^bb4(%44 : i32)
  ^bb4(%47: i32):  // pred: ^bb3
    %48 = arith.addi %7, %c2_i32 : i32
    cf.br ^bb5(%47, %48, %47 : i32, i32, i32)
  ^bb5(%49: i32, %50: i32, %51: i32):  // 2 preds: ^bb1, ^bb4
    %52 = arith.cmpi ne, %2, %c0_i32 : i32
    cf.cond_br %52, ^bb6, ^bb7(%49 : i32)
  ^bb6:  // pred: ^bb5
    %53 = arith.andi %51, %c1_i32 : i32
    %54 = arith.cmpi eq, %53, %c0_i32 : i32
    %55 = arith.shli %51, %c9_i32 : i32
    %56 = arith.xori %51, %55 : i32
    %57 = arith.shrui %56, %c2_i32 : i32
    %58 = arith.shli %50, %c1_i32 : i32
    %59 = arith.addi %57, %58 : i32
    %60 = arith.shli %59, %c5_i32 : i32
    %61 = arith.xori %59, %60 : i32
    %62 = arith.xori %61, %c625341585_i32 : i32
    %63 = arith.shrui %51, %c1_i32 : i32
    %64 = arith.xori %63, %c-306674912_i32 : i32
    %65 = arith.muli %64, %c17_i32 : i32
    %66 = arith.addi %65, %50 : i32
    %67 = arith.shrui %66, %c13_i32 : i32
    %68 = arith.xori %66, %67 : i32
    %69 = arith.select %54, %62, %68 : i32
    cf.br ^bb7(%69 : i32)
  ^bb7(%70: i32):  // 3 preds: ^bb0, ^bb5, ^bb6
    return %70 : i32
  }
}
