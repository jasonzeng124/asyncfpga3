module {
  func.func @ipow(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %true = arith.constant true
    %0 = arith.cmpi sgt, %arg1, %c0_i32 : i32
    cf.cond_br %0, ^bb1(%arg0, %arg1, %c1_i32 : i32, i32, i32), ^bb2(%c1_i32 : i32)
  ^bb1(%1: i32, %2: i32, %3: i32):  // 2 preds: ^bb0, ^bb1
    %4 = arith.andi %2, %c1_i32 : i32
    %5 = arith.cmpi eq, %4, %c0_i32 : i32
    %6 = arith.muli %3, %1 : i32
    %7 = arith.select %5, %3, %6 : i32
    %8 = arith.muli %1, %1 : i32
    %9 = arith.shrsi %2, %c1_i32 : i32
    %10 = arith.cmpi sgt, %9, %c0_i32 : i32
    %11 = arith.xori %10, %true : i1
    %12 = arith.andi %9, %c1_i32 : i32
    %13 = arith.cmpi eq, %12, %c0_i32 : i32
    %14 = arith.muli %7, %8 : i32
    %15 = arith.select %13, %7, %14 : i32
    %16 = arith.muli %8, %8 : i32
    %17 = arith.shrsi %9, %c1_i32 : i32
    %18 = arith.cmpi sgt, %17, %c0_i32 : i32
    %19 = arith.xori %18, %true : i1
    %20 = arith.ori %11, %19 : i1
    %21 = arith.select %11, %7, %15 : i32
    cf.cond_br %20, ^bb2(%21 : i32), ^bb1(%16, %17, %15 : i32, i32, i32)
  ^bb2(%22: i32):  // 2 preds: ^bb0, ^bb1
    return %22 : i32
  }
}
