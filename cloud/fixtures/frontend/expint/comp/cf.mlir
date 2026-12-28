module {
  func.func @expint(%arg0: i32, %arg1: i64) -> i32 {
    %c-1_i32 = arith.constant -1 : i32
    %c1_i64 = arith.constant 1 : i64
    %c1_i32 = arith.constant 1 : i32
    %c30000000_i64 = arith.constant 30000000 : i64
    %c2000000_i32 = arith.constant 2000000 : i32
    %c0_i32 = arith.constant 0 : i32
    %c2_i64 = arith.constant 2 : i64
    %c10_i64 = arith.constant 10 : i64
    %c10000_i64 = arith.constant 10000 : i64
    %c101_i32 = arith.constant 101 : i32
    %false = arith.constant false
    %c0_i64 = arith.constant 0 : i64
    %c32_i64 = arith.constant 32 : i64
    %c1000_i32 = arith.constant 1000 : i32
    %c2_i32 = arith.constant 2 : i32
    %c255_i64 = arith.constant 255 : i64
    %c8_i64 = arith.constant 8 : i64
    %c4_i64 = arith.constant 4 : i64
    %0 = arith.addi %arg0, %c-1_i32 : i32
    %1 = arith.cmpi sgt, %arg1, %c1_i64 : i64
    cf.cond_br %1, ^bb1, ^bb5
  ^bb1:  // pred: ^bb0
    %2 = arith.extsi %arg0 : i32 to i64
    %3 = arith.addi %2, %arg1 : i64
    cf.br ^bb2(%c1_i32, %c30000000_i64, %3, %c2000000_i32, %c30000000_i64 : i32, i64, i64, i32, i64)
  ^bb2(%4: i32, %5: i64, %6: i64, %7: i32, %8: i64):  // 2 preds: ^bb1, ^bb2
    %9 = arith.addi %0, %4 : i32
    %10 = arith.muli %4, %9 : i32
    %11 = arith.subi %c0_i32, %10 : i32
    %12 = arith.extsi %11 : i32 to i64
    %13 = arith.addi %6, %c2_i64 : i64
    %14 = arith.muli %8, %12 : i64
    %15 = arith.addi %14, %13 : i64
    %16 = arith.muli %15, %c10_i64 : i64
    %17 = arith.divsi %11, %7 : i32
    %18 = arith.extsi %17 : i32 to i64
    %19 = arith.addi %13, %18 : i64
    %20 = arith.muli %19, %16 : i64
    %21 = arith.muli %5, %20 : i64
    %22 = arith.cmpi slt, %20, %c10000_i64 : i64
    %23 = arith.addi %4, %c1_i32 : i32
    %24 = arith.trunci %19 : i64 to i32
    %25 = arith.cmpi ult, %23, %c101_i32 : i32
    %26 = arith.select %22, %false, %25 : i1
    cf.cond_br %26, ^bb2(%23, %21, %13, %24, %16 : i32, i64, i64, i32, i64), ^bb3
  ^bb3:  // pred: ^bb2
    %27 = llvm.mlir.undef : i64
    cf.cond_br %22, ^bb4(%21 : i64), ^bb12(%27 : i64)
  ^bb4(%28: i64):  // pred: ^bb3
    %29 = arith.muli %28, %arg1 : i64
    %30 = arith.subi %c0_i64, %29 : i64
    %31 = arith.shrui %30, %c32_i64 : i64
    %32 = arith.xori %31, %30 : i64
    %33 = arith.trunci %32 : i64 to i32
    cf.br ^bb13(%33 : i32)
  ^bb5:  // pred: ^bb0
    %34 = arith.cmpi eq, %0, %c0_i32 : i32
    %35 = arith.select %34, %c1000_i32, %c2_i32 : i32
    %36 = arith.extui %35 : i32 to i64
    %37 = arith.trunci %arg1 : i64 to i32
    %38 = arith.subi %c0_i32, %37 : i32
    cf.br ^bb6(%36, %c1_i32, %c1_i64 : i64, i32, i64)
  ^bb6(%39: i64, %40: i32, %41: i64):  // 2 preds: ^bb5, ^bb11
    %42 = arith.divsi %38, %40 : i32
    %43 = arith.extsi %42 : i32 to i64
    %44 = arith.muli %41, %43 : i64
    %45 = arith.cmpi eq, %40, %0 : i32
    cf.cond_br %45, ^bb7, ^bb8
  ^bb7:  // pred: ^bb6
    %46 = arith.cmpi slt, %c1_i32, %arg0 : i32
    cf.cond_br %46, ^bb9(%c255_i64, %c1_i32 : i64, i32), ^bb10(%c255_i64 : i64)
  ^bb8:  // pred: ^bb6
    %47 = arith.trunci %44 : i64 to i32
    %48 = arith.subi %c0_i32, %47 : i32
    %49 = arith.subi %40, %0 : i32
    %50 = arith.divsi %48, %49 : i32
    %51 = arith.extsi %50 : i32 to i64
    cf.br ^bb11(%51 : i64)
  ^bb9(%52: i64, %53: i32):  // 2 preds: ^bb7, ^bb9
    %54 = arith.addi %53, %0 : i32
    %55 = arith.extsi %54 : i32 to i64
    %56 = arith.addi %52, %55 : i64
    %57 = arith.addi %53, %c1_i32 : i32
    %58 = arith.cmpi slt, %57, %arg0 : i32
    cf.cond_br %58, ^bb9(%56, %57 : i64, i32), ^bb10(%56 : i64)
  ^bb10(%59: i64):  // 2 preds: ^bb7, ^bb9
    %60 = arith.addi %arg1, %c8_i64 : i64
    %61 = arith.muli %60, %arg1 : i64
    %62 = arith.subi %c4_i64, %arg1 : i64
    %63 = arith.shli %61, %62 : i64
    %64 = arith.muli %44, %63 : i64
    %65 = arith.addi %59, %64 : i64
    cf.br ^bb11(%65 : i64)
  ^bb11(%66: i64):  // 2 preds: ^bb8, ^bb10
    %67 = arith.addi %39, %66 : i64
    %68 = arith.addi %40, %c1_i32 : i32
    %69 = arith.cmpi ult, %68, %c101_i32 : i32
    cf.cond_br %69, ^bb6(%67, %68, %44 : i64, i32, i64), ^bb12(%67 : i64)
  ^bb12(%70: i64):  // 2 preds: ^bb3, ^bb11
    %71 = arith.shrui %70, %c32_i64 : i64
    %72 = arith.xori %70, %71 : i64
    %73 = arith.trunci %72 : i64 to i32
    cf.br ^bb13(%73 : i32)
  ^bb13(%74: i32):  // 2 preds: ^bb4, ^bb12
    return %74 : i32
  }
}
