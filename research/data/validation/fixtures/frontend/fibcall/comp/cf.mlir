module {
  func.func @fibcall(%arg0: i32) -> i32 {
    %c2_i32 = arith.constant 2 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c-2_i32 = arith.constant -2 : i32
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %0 = arith.cmpi sgt, %c2_i32, %arg0 : i32
    cf.cond_br %0, ^bb5(%c1_i32 : i32), ^bb1
  ^bb1:  // pred: ^bb0
    %1 = arith.addi %arg0, %c-1_i32 : i32
    %2 = arith.addi %arg0, %c-2_i32 : i32
    %3 = arith.andi %1, %c1_i32 : i32
    %4 = arith.cmpi ult, %2, %c1_i32 : i32
    cf.cond_br %4, ^bb4(%c0_i32, %c0_i32, %c1_i32 : i32, i32, i32), ^bb2
  ^bb2:  // pred: ^bb1
    %5 = arith.subi %1, %3 : i32
    cf.br ^bb3(%c0_i32, %c1_i32, %c0_i32 : i32, i32, i32)
  ^bb3(%6: i32, %7: i32, %8: i32):  // 2 preds: ^bb2, ^bb3
    %9 = arith.addi %7, %6 : i32
    %10 = arith.addi %9, %7 : i32
    %11 = arith.addi %8, %c2_i32 : i32
    %12 = arith.cmpi eq, %11, %5 : i32
    cf.cond_br %12, ^bb4(%10, %9, %10 : i32, i32, i32), ^bb3(%9, %10, %11 : i32, i32, i32)
  ^bb4(%13: i32, %14: i32, %15: i32):  // 2 preds: ^bb1, ^bb3
    %16 = arith.cmpi ne, %3, %c0_i32 : i32
    %17 = arith.addi %15, %14 : i32
    %18 = arith.select %16, %17, %13 : i32
    cf.br ^bb5(%18 : i32)
  ^bb5(%19: i32):  // 2 preds: ^bb0, ^bb4
    return %19 : i32
  }
}
