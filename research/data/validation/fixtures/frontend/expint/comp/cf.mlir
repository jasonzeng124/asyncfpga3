module {
  func.func @expint(%arg0: i32, %arg1: i64) -> i32 {
    %c-1_i32 = arith.constant -1 : i32
    %c1_i64 = arith.constant 1 : i64
    %c101_i32 = arith.constant 101 : i32
    %c1_i32 = arith.constant 1 : i32
    %c30000000_i64 = arith.constant 30000000 : i64
    %c2000000_i32 = arith.constant 2000000 : i32
    %c0_i32 = arith.constant 0 : i32
    %c2_i64 = arith.constant 2 : i64
    %c10_i64 = arith.constant 10 : i64
    %c10000_i64 = arith.constant 10000 : i64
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
    cf.br ^bb3(%c1_i32, %c30000000_i64, %3, %c2000000_i32, %c30000000_i64 : i32, i64, i64, i32, i64)
  ^bb2(%4: i64, %5: i32, %6: i64, %7: i64, %8: i32):  // pred: ^bb3
    %9 = arith.cmpi ult, %8, %c101_i32 : i32
    %10 = llvm.mlir.undef : i64
    cf.cond_br %9, ^bb3(%8, %7, %6, %5, %4 : i32, i64, i64, i32, i64), ^bb12(%10 : i64)
  ^bb3(%11: i32, %12: i64, %13: i64, %14: i32, %15: i64):  // 2 preds: ^bb1, ^bb2
    %16 = arith.addi %0, %11 : i32
    %17 = arith.muli %11, %16 : i32
    %18 = arith.subi %c0_i32, %17 : i32
    %19 = arith.extsi %18 : i32 to i64
    %20 = arith.addi %13, %c2_i64 : i64
    %21 = arith.muli %15, %19 : i64
    %22 = arith.addi %21, %20 : i64
    %23 = arith.muli %22, %c10_i64 : i64
    %24 = arith.divsi %18, %14 : i32
    %25 = arith.extsi %24 : i32 to i64
    %26 = arith.addi %20, %25 : i64
    %27 = arith.muli %26, %23 : i64
    %28 = arith.muli %12, %27 : i64
    %29 = arith.cmpi slt, %27, %c10000_i64 : i64
    %30 = arith.addi %11, %c1_i32 : i32
    %31 = arith.trunci %26 : i64 to i32
    cf.cond_br %29, ^bb4(%28 : i64), ^bb2(%23, %31, %20, %28, %30 : i64, i32, i64, i64, i32)
  ^bb4(%32: i64):  // pred: ^bb3
    %33 = arith.muli %32, %arg1 : i64
    %34 = arith.subi %c0_i64, %33 : i64
    %35 = arith.shrui %34, %c32_i64 : i64
    %36 = arith.xori %35, %34 : i64
    %37 = arith.trunci %36 : i64 to i32
    cf.br ^bb13(%37 : i32)
  ^bb5:  // pred: ^bb0
    %38 = arith.cmpi eq, %0, %c0_i32 : i32
    %39 = arith.select %38, %c1000_i32, %c2_i32 : i32
    %40 = arith.extui %39 : i32 to i64
    %41 = arith.trunci %arg1 : i64 to i32
    %42 = arith.subi %c0_i32, %41 : i32
    cf.br ^bb6(%40, %c1_i32, %c1_i64 : i64, i32, i64)
  ^bb6(%43: i64, %44: i32, %45: i64):  // 2 preds: ^bb5, ^bb11
    %46 = arith.divsi %42, %44 : i32
    %47 = arith.extsi %46 : i32 to i64
    %48 = arith.muli %45, %47 : i64
    %49 = arith.cmpi eq, %44, %0 : i32
    cf.cond_br %49, ^bb7, ^bb8
  ^bb7:  // pred: ^bb6
    %50 = arith.cmpi slt, %c1_i32, %arg0 : i32
    cf.cond_br %50, ^bb9(%c255_i64, %c1_i32 : i64, i32), ^bb10(%c255_i64 : i64)
  ^bb8:  // pred: ^bb6
    %51 = arith.trunci %48 : i64 to i32
    %52 = arith.subi %c0_i32, %51 : i32
    %53 = arith.subi %44, %0 : i32
    %54 = arith.divsi %52, %53 : i32
    %55 = arith.extsi %54 : i32 to i64
    cf.br ^bb11(%55 : i64)
  ^bb9(%56: i64, %57: i32):  // 2 preds: ^bb7, ^bb9
    %58 = arith.addi %57, %0 : i32
    %59 = arith.extsi %58 : i32 to i64
    %60 = arith.addi %56, %59 : i64
    %61 = arith.addi %57, %c1_i32 : i32
    %62 = arith.cmpi slt, %61, %arg0 : i32
    cf.cond_br %62, ^bb9(%60, %61 : i64, i32), ^bb10(%60 : i64)
  ^bb10(%63: i64):  // 2 preds: ^bb7, ^bb9
    %64 = arith.addi %arg1, %c8_i64 : i64
    %65 = arith.muli %64, %arg1 : i64
    %66 = arith.subi %c4_i64, %arg1 : i64
    %67 = arith.shli %65, %66 : i64
    %68 = arith.muli %48, %67 : i64
    %69 = arith.addi %63, %68 : i64
    cf.br ^bb11(%69 : i64)
  ^bb11(%70: i64):  // 2 preds: ^bb8, ^bb10
    %71 = arith.addi %43, %70 : i64
    %72 = arith.addi %44, %c1_i32 : i32
    %73 = arith.cmpi ult, %72, %c101_i32 : i32
    cf.cond_br %73, ^bb6(%71, %72, %48 : i64, i32, i64), ^bb12(%71 : i64)
  ^bb12(%74: i64):  // 2 preds: ^bb2, ^bb11
    %75 = arith.shrui %74, %c32_i64 : i64
    %76 = arith.xori %74, %75 : i64
    %77 = arith.trunci %76 : i64 to i32
    cf.br ^bb13(%77 : i32)
  ^bb13(%78: i32):  // 2 preds: ^bb4, ^bb12
    return %78 : i32
  }
}
