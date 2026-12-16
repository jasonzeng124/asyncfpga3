module {
  func.func @iterative_division(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %true = arith.constant true
    %0 = arith.cmpi eq, %arg1, %c0_i32 : i32
    cf.cond_br %0, ^bb4(%c-1_i32 : i32), ^bb1
  ^bb1:  // pred: ^bb0
    %1 = arith.cmpi sgt, %arg0, %c-1_i32 : i32
    %2 = arith.subi %c0_i32, %arg0 : i32
    %3 = arith.select %1, %arg0, %2 : i32
    %4 = arith.cmpi sgt, %arg1, %c-1_i32 : i32
    %5 = arith.subi %c0_i32, %arg1 : i32
    %6 = arith.select %4, %arg1, %5 : i32
    %7 = arith.cmpi slt, %3, %6 : i32
    cf.cond_br %7, ^bb3(%c0_i32 : i32), ^bb2(%3, %c0_i32 : i32, i32)
  ^bb2(%8: i32, %9: i32):  // 2 preds: ^bb1, ^bb2
    %10 = arith.subi %8, %6 : i32
    %11 = arith.addi %9, %c1_i32 : i32
    %12 = arith.cmpi slt, %10, %6 : i32
    %13 = arith.subi %10, %6 : i32
    %14 = arith.addi %11, %c1_i32 : i32
    %15 = arith.cmpi slt, %13, %6 : i32
    %16 = arith.select %12, %10, %13 : i32
    %17 = arith.select %12, %11, %14 : i32
    %18 = arith.select %12, %true, %15 : i1
    %19 = arith.subi %13, %6 : i32
    %20 = arith.addi %14, %c1_i32 : i32
    %21 = arith.cmpi slt, %19, %6 : i32
    %22 = arith.select %18, %16, %19 : i32
    %23 = arith.select %18, %17, %20 : i32
    %24 = arith.select %18, %true, %21 : i1
    %25 = arith.subi %19, %6 : i32
    %26 = arith.addi %20, %c1_i32 : i32
    %27 = arith.cmpi slt, %25, %6 : i32
    %28 = arith.select %24, %22, %25 : i32
    %29 = arith.select %24, %23, %26 : i32
    %30 = arith.select %24, %true, %27 : i1
    cf.cond_br %30, ^bb3(%29 : i32), ^bb2(%28, %29 : i32, i32)
  ^bb3(%31: i32):  // 2 preds: ^bb1, ^bb2
    %32 = arith.xori %arg0, %arg1 : i32
    %33 = arith.cmpi slt, %32, %c0_i32 : i32
    %34 = arith.subi %c0_i32, %31 : i32
    %35 = arith.select %33, %34, %31 : i32
    cf.br ^bb4(%35 : i32)
  ^bb4(%36: i32):  // 2 preds: ^bb0, ^bb3
    return %36 : i32
  }
}
