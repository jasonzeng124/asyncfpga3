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
    %8 = arith.addi %4, %c-2_i32 : i32
    cf.br ^bb3(%c0_i32, %arg0 : i32, i32)
  ^bb3(%9: i32, %10: i32):  // 2 preds: ^bb2, ^bb9
    %11 = arith.andi %10, %c1_i32 : i32
    %12 = arith.cmpi eq, %11, %c0_i32 : i32
    cf.cond_br %12, ^bb5, ^bb4
  ^bb4:  // pred: ^bb3
    %13 = arith.shrui %10, %c1_i32 : i32
    %14 = arith.xori %13, %c-306674912_i32 : i32
    %15 = arith.muli %14, %c17_i32 : i32
    %16 = arith.addi %15, %9 : i32
    %17 = arith.shrui %16, %c13_i32 : i32
    %18 = arith.xori %16, %17 : i32
    cf.br ^bb6(%18 : i32)
  ^bb5:  // pred: ^bb3
    %19 = arith.shli %10, %c9_i32 : i32
    %20 = arith.xori %10, %19 : i32
    %21 = arith.shrui %20, %c2_i32 : i32
    %22 = arith.shli %9, %c1_i32 : i32
    %23 = arith.addi %21, %22 : i32
    %24 = arith.shli %23, %c5_i32 : i32
    %25 = arith.xori %23, %24 : i32
    %26 = arith.xori %25, %c625341585_i32 : i32
    cf.br ^bb6(%26 : i32)
  ^bb6(%27: i32):  // 2 preds: ^bb4, ^bb5
    %28 = arith.addi %9, %c1_i32 : i32
    %29 = arith.andi %27, %c1_i32 : i32
    %30 = arith.cmpi eq, %29, %c0_i32 : i32
    cf.cond_br %30, ^bb8, ^bb7
  ^bb7:  // pred: ^bb6
    %31 = arith.shrui %27, %c1_i32 : i32
    %32 = arith.xori %31, %c-306674912_i32 : i32
    %33 = arith.muli %32, %c17_i32 : i32
    %34 = arith.addi %33, %28 : i32
    %35 = arith.shrui %34, %c13_i32 : i32
    %36 = arith.xori %34, %35 : i32
    cf.br ^bb9(%36 : i32)
  ^bb8:  // pred: ^bb6
    %37 = arith.shli %27, %c9_i32 : i32
    %38 = arith.xori %27, %37 : i32
    %39 = arith.shrui %38, %c2_i32 : i32
    %40 = arith.shli %28, %c1_i32 : i32
    %41 = arith.addi %39, %40 : i32
    %42 = arith.shli %41, %c5_i32 : i32
    %43 = arith.xori %41, %42 : i32
    %44 = arith.xori %43, %c625341585_i32 : i32
    cf.br ^bb9(%44 : i32)
  ^bb9(%45: i32):  // 2 preds: ^bb7, ^bb8
    %46 = arith.addi %9, %c2_i32 : i32
    %47 = arith.cmpi ne, %9, %8 : i32
    cf.cond_br %47, ^bb3(%46, %45 : i32, i32), ^bb10(%45 : i32)
  ^bb10(%48: i32):  // pred: ^bb9
    %49 = arith.addi %7, %c2_i32 : i32
    cf.br ^bb11(%48, %49, %48 : i32, i32, i32)
  ^bb11(%50: i32, %51: i32, %52: i32):  // 2 preds: ^bb1, ^bb10
    %53 = arith.cmpi ne, %2, %c0_i32 : i32
    cf.cond_br %53, ^bb12, ^bb15(%50 : i32)
  ^bb12:  // pred: ^bb11
    %54 = arith.andi %52, %c1_i32 : i32
    %55 = arith.cmpi eq, %54, %c0_i32 : i32
    cf.cond_br %55, ^bb14, ^bb13
  ^bb13:  // pred: ^bb12
    %56 = arith.shrui %52, %c1_i32 : i32
    %57 = arith.xori %56, %c-306674912_i32 : i32
    %58 = arith.muli %57, %c17_i32 : i32
    %59 = arith.addi %58, %51 : i32
    %60 = arith.shrui %59, %c13_i32 : i32
    %61 = arith.xori %59, %60 : i32
    cf.br ^bb15(%61 : i32)
  ^bb14:  // pred: ^bb12
    %62 = arith.shli %52, %c9_i32 : i32
    %63 = arith.xori %52, %62 : i32
    %64 = arith.shrui %63, %c2_i32 : i32
    %65 = arith.shli %51, %c1_i32 : i32
    %66 = arith.addi %64, %65 : i32
    %67 = arith.shli %66, %c5_i32 : i32
    %68 = arith.xori %66, %67 : i32
    %69 = arith.xori %68, %c625341585_i32 : i32
    cf.br ^bb15(%69 : i32)
  ^bb15(%70: i32):  // 4 preds: ^bb0, ^bb11, ^bb13, ^bb14
    return %70 : i32
  }
}
