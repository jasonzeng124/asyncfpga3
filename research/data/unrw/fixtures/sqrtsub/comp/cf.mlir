module {
  func.func @sqrtsub(%arg0: i32) -> i32 {
    %c1_i32 = arith.constant 1 : i32
    %c0_i32 = arith.constant 0 : i32
    %c2_i32 = arith.constant 2 : i32
    %c4_i32 = arith.constant 4 : i32
    %0 = arith.cmpi slt, %arg0, %c1_i32 : i32
    cf.cond_br %0, ^bb2(%c0_i32 : i32), ^bb1(%arg0, %c0_i32, %c1_i32 : i32, i32, i32)
  ^bb1(%1: i32, %2: i32, %3: i32):  // 2 preds: ^bb0, ^bb1
    %4 = arith.subi %1, %3 : i32
    %5 = arith.addi %3, %c2_i32 : i32
    %6 = arith.addi %2, %c1_i32 : i32
    %7 = arith.cmpi slt, %4, %5 : i32
    %8 = arith.subi %4, %5 : i32
    %9 = arith.addi %3, %c4_i32 : i32
    %10 = arith.addi %2, %c2_i32 : i32
    %11 = arith.cmpi slt, %8, %9 : i32
    %12 = arith.ori %7, %11 : i1
    %13 = arith.select %7, %6, %10 : i32
    cf.cond_br %12, ^bb2(%13 : i32), ^bb1(%8, %10, %9 : i32, i32, i32)
  ^bb2(%14: i32):  // 2 preds: ^bb0, ^bb1
    return %14 : i32
  }
}
