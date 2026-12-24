module {
  func.func @xbingcd(%arg0: i64, %arg1: i64) -> i32 {
    %c0_i64 = arith.constant 0 : i64
    %c1_i64 = arith.constant 1 : i64
    %true = arith.constant true
    %c32_i64 = arith.constant 32 : i64
    %0 = arith.cmpi eq, %arg0, %c0_i64 : i64
    cf.cond_br %0, ^bb2(%c1_i64, %c0_i64 : i64, i64), ^bb1(%arg0, %c0_i64, %c1_i64 : i64, i64, i64)
  ^bb1(%1: i64, %2: i64, %3: i64):  // 2 preds: ^bb0, ^bb1
    %4 = arith.andi %3, %c1_i64 : i64
    %5 = arith.cmpi eq, %4, %c0_i64 : i64
    %6 = arith.shrui %3, %c1_i64 : i64
    %7 = arith.shrui %2, %c1_i64 : i64
    %8 = arith.xori %3, %arg1 : i64
    %9 = arith.shrui %8, %c1_i64 : i64
    %10 = arith.andi %3, %arg1 : i64
    %11 = arith.addi %9, %10 : i64
    %12 = arith.shrui %2, %c1_i64 : i64
    %13 = arith.addi %12, %arg0 : i64
    %14 = arith.select %5, %6, %11 : i64
    %15 = arith.select %5, %7, %13 : i64
    %16 = arith.shrui %1, %c1_i64 : i64
    %17 = arith.cmpi eq, %16, %c0_i64 : i64
    %18 = arith.andi %14, %c1_i64 : i64
    %19 = arith.cmpi eq, %18, %c0_i64 : i64
    %20 = arith.shrui %14, %c1_i64 : i64
    %21 = arith.shrui %15, %c1_i64 : i64
    %22 = arith.xori %14, %arg1 : i64
    %23 = arith.shrui %22, %c1_i64 : i64
    %24 = arith.andi %14, %arg1 : i64
    %25 = arith.addi %23, %24 : i64
    %26 = arith.shrui %15, %c1_i64 : i64
    %27 = arith.addi %26, %arg0 : i64
    %28 = arith.select %19, %20, %25 : i64
    %29 = arith.select %19, %21, %27 : i64
    %30 = arith.shrui %16, %c1_i64 : i64
    %31 = arith.cmpi eq, %30, %c0_i64 : i64
    %32 = arith.select %17, %14, %28 : i64
    %33 = arith.select %17, %15, %29 : i64
    %34 = arith.select %17, %16, %30 : i64
    %35 = arith.select %17, %true, %31 : i1
    %36 = arith.andi %28, %c1_i64 : i64
    %37 = arith.cmpi eq, %36, %c0_i64 : i64
    %38 = arith.shrui %28, %c1_i64 : i64
    %39 = arith.shrui %29, %c1_i64 : i64
    %40 = arith.xori %28, %arg1 : i64
    %41 = arith.shrui %40, %c1_i64 : i64
    %42 = arith.andi %28, %arg1 : i64
    %43 = arith.addi %41, %42 : i64
    %44 = arith.shrui %29, %c1_i64 : i64
    %45 = arith.addi %44, %arg0 : i64
    %46 = arith.select %37, %38, %43 : i64
    %47 = arith.select %37, %39, %45 : i64
    %48 = arith.shrui %30, %c1_i64 : i64
    %49 = arith.cmpi eq, %48, %c0_i64 : i64
    %50 = arith.select %35, %32, %46 : i64
    %51 = arith.select %35, %33, %47 : i64
    %52 = arith.select %35, %34, %48 : i64
    %53 = arith.select %35, %true, %49 : i1
    %54 = arith.andi %46, %c1_i64 : i64
    %55 = arith.cmpi eq, %54, %c0_i64 : i64
    %56 = arith.shrui %46, %c1_i64 : i64
    %57 = arith.shrui %47, %c1_i64 : i64
    %58 = arith.xori %46, %arg1 : i64
    %59 = arith.shrui %58, %c1_i64 : i64
    %60 = arith.andi %46, %arg1 : i64
    %61 = arith.addi %59, %60 : i64
    %62 = arith.shrui %47, %c1_i64 : i64
    %63 = arith.addi %62, %arg0 : i64
    %64 = arith.select %55, %56, %61 : i64
    %65 = arith.select %55, %57, %63 : i64
    %66 = arith.shrui %48, %c1_i64 : i64
    %67 = arith.cmpi eq, %66, %c0_i64 : i64
    %68 = arith.select %53, %50, %64 : i64
    %69 = arith.select %53, %51, %65 : i64
    %70 = arith.select %53, %52, %66 : i64
    %71 = arith.select %53, %true, %67 : i1
    cf.cond_br %71, ^bb2(%68, %69 : i64, i64), ^bb1(%70, %69, %68 : i64, i64, i64)
  ^bb2(%72: i64, %73: i64):  // 2 preds: ^bb0, ^bb1
    %74 = arith.xori %72, %73 : i64
    %75 = arith.shrui %74, %c32_i64 : i64
    %76 = arith.xori %73, %75 : i64
    %77 = arith.xori %76, %72 : i64
    %78 = arith.trunci %77 : i64 to i32
    return %78 : i32
  }
}
