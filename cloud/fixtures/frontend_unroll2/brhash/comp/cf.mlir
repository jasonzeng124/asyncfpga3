module {
  func.func @brhash(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
    %c-306674912_i32 = arith.constant -306674912 : i32
    %c17_i32 = arith.constant 17 : i32
    %c13_i32 = arith.constant 13 : i32
    %c9_i32 = arith.constant 9 : i32
    %c2_i32 = arith.constant 2 : i32
    %c5_i32 = arith.constant 5 : i32
    %c625341585_i32 = arith.constant 625341585 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %0, ^bb1, ^bb15(%arg0 : i32)
  ^bb1:  // pred: ^bb0
    %1 = arith.addi %arg1, %c-1_i32 : i32
    %2 = arith.andi %arg1, %c1_i32 : i32
    %3 = arith.cmpi ult, %1, %c1_i32 : i32
    cf.cond_br %3, ^bb11(%c0_i32, %c0_i32, %arg0 : i32, i32, i32), ^bb2
  ^bb2:  // pred: ^bb1
    %4 = arith.subi %arg1, %2 : i32
    %5 = arith.addi %4, %c-2_i32 : i32
    %6 = arith.shrui %5, %c1_i32 : i32
    %7 = arith.shli %6, %c1_i32 : i32
    cf.br ^bb3(%c0_i32, %arg0 : i32, i32)
  ^bb3(%8: i32, %9: i32):  // 2 preds: ^bb2, ^bb9
    %10 = arith.andi %9, %c1_i32 : i32
    %11 = arith.cmpi eq, %10, %c0_i32 : i32
    cf.cond_br %11, ^bb5, ^bb4
  ^bb4:  // pred: ^bb3
    %12 = arith.shrui %9, %c1_i32 : i32
    %13 = arith.xori %12, %c-306674912_i32 : i32
    %14 = arith.muli %13, %c17_i32 : i32
    %15 = arith.addi %14, %8 : i32
    %16 = arith.shrui %15, %c13_i32 : i32
    %17 = arith.xori %15, %16 : i32
    cf.br ^bb6(%17 : i32)
  ^bb5:  // pred: ^bb3
    %18 = arith.shli %9, %c9_i32 : i32
    %19 = arith.xori %9, %18 : i32
    %20 = arith.shrui %19, %c2_i32 : i32
    %21 = arith.shli %8, %c1_i32 : i32
    %22 = arith.addi %20, %21 : i32
    %23 = arith.shli %22, %c5_i32 : i32
    %24 = arith.xori %22, %23 : i32
    %25 = arith.xori %24, %c625341585_i32 : i32
    cf.br ^bb6(%25 : i32)
  ^bb6(%26: i32):  // 2 preds: ^bb4, ^bb5
    %27 = arith.addi %8, %c1_i32 : i32
    %28 = arith.andi %26, %c1_i32 : i32
    %29 = arith.cmpi eq, %28, %c0_i32 : i32
    cf.cond_br %29, ^bb8, ^bb7
  ^bb7:  // pred: ^bb6
    %30 = arith.shrui %26, %c1_i32 : i32
    %31 = arith.xori %30, %c-306674912_i32 : i32
    %32 = arith.muli %31, %c17_i32 : i32
    %33 = arith.addi %32, %27 : i32
    %34 = arith.shrui %33, %c13_i32 : i32
    %35 = arith.xori %33, %34 : i32
    cf.br ^bb9(%35 : i32)
  ^bb8:  // pred: ^bb6
    %36 = arith.shli %26, %c9_i32 : i32
    %37 = arith.xori %26, %36 : i32
    %38 = arith.shrui %37, %c2_i32 : i32
    %39 = arith.shli %27, %c1_i32 : i32
    %40 = arith.addi %38, %39 : i32
    %41 = arith.shli %40, %c5_i32 : i32
    %42 = arith.xori %40, %41 : i32
    %43 = arith.xori %42, %c625341585_i32 : i32
    cf.br ^bb9(%43 : i32)
  ^bb9(%44: i32):  // 2 preds: ^bb7, ^bb8
    %45 = arith.addi %8, %c2_i32 : i32
    %46 = arith.cmpi ne, %45, %4 : i32
    cf.cond_br %46, ^bb3(%45, %44 : i32, i32), ^bb10(%44 : i32)
  ^bb10(%47: i32):  // pred: ^bb9
    %48 = arith.addi %7, %c2_i32 : i32
    cf.br ^bb11(%47, %48, %47 : i32, i32, i32)
  ^bb11(%49: i32, %50: i32, %51: i32):  // 2 preds: ^bb1, ^bb10
    %52 = arith.cmpi ne, %2, %c0_i32 : i32
    cf.cond_br %52, ^bb12, ^bb15(%49 : i32)
  ^bb12:  // pred: ^bb11
    %53 = arith.andi %51, %c1_i32 : i32
    %54 = arith.cmpi eq, %53, %c0_i32 : i32
    cf.cond_br %54, ^bb14, ^bb13
  ^bb13:  // pred: ^bb12
    %55 = arith.shrui %51, %c1_i32 : i32
    %56 = arith.xori %55, %c-306674912_i32 : i32
    %57 = arith.muli %56, %c17_i32 : i32
    %58 = arith.addi %57, %50 : i32
    %59 = arith.shrui %58, %c13_i32 : i32
    %60 = arith.xori %58, %59 : i32
    cf.br ^bb15(%60 : i32)
  ^bb14:  // pred: ^bb12
    %61 = arith.shli %51, %c9_i32 : i32
    %62 = arith.xori %51, %61 : i32
    %63 = arith.shrui %62, %c2_i32 : i32
    %64 = arith.shli %50, %c1_i32 : i32
    %65 = arith.addi %63, %64 : i32
    %66 = arith.shli %65, %c5_i32 : i32
    %67 = arith.xori %65, %66 : i32
    %68 = arith.xori %67, %c625341585_i32 : i32
    cf.br ^bb15(%68 : i32)
  ^bb15(%69: i32):  // 4 preds: ^bb0, ^bb11, ^bb13, ^bb14
    return %69 : i32
  }
}
