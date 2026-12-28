module {
  func.func @ipow(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 : i32
    cf.cond_br %0, ^bb1(%arg0, %arg1, %c1_i32 : i32, i32, i32), ^bb3(%c1_i32 : i32)
  ^bb1(%1: i32, %2: i32, %3: i32):  // 2 preds: ^bb0, ^bb2
    %4 = arith.andi %2, %c1_i32 : i32
    %5 = arith.cmpi eq, %4, %c0_i32 : i32
    %6 = arith.muli %3, %1 : i32
    %7 = arith.select %5, %3, %6 : i32
    %8 = arith.muli %1, %1 : i32
    %9 = arith.shrsi %2, %c1_i32 : i32
    %10 = arith.cmpi sgt, %9, %c0_i32 : i32
    cf.cond_br %10, ^bb2, ^bb3(%7 : i32)
  ^bb2:  // pred: ^bb1
    %11 = arith.andi %9, %c1_i32 : i32
    %12 = arith.cmpi eq, %11, %c0_i32 : i32
    %13 = arith.muli %7, %8 : i32
    %14 = arith.select %12, %7, %13 : i32
    %15 = arith.muli %8, %8 : i32
    %16 = arith.shrsi %9, %c1_i32 : i32
    %17 = arith.cmpi sgt, %16, %c0_i32 : i32
    cf.cond_br %17, ^bb1(%15, %16, %14 : i32, i32, i32), ^bb3(%14 : i32)
  ^bb3(%18: i32):  // 3 preds: ^bb0, ^bb1, ^bb2
    return %18 : i32
  }
}
