module {
  func.func @ipow(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %false = arith.constant false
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
    %11 = arith.andi %9, %c1_i32 : i32
    %12 = arith.cmpi eq, %11, %c0_i32 : i32
    %13 = arith.muli %7, %8 : i32
    %14 = arith.select %12, %7, %13 : i32
    %15 = arith.muli %8, %8 : i32
    %16 = arith.shrsi %9, %c1_i32 : i32
    %17 = arith.cmpi sgt, %16, %c0_i32 : i32
    %18 = arith.select %10, %14, %7 : i32
    %19 = arith.select %10, %15, %8 : i32
    %20 = arith.select %10, %16, %9 : i32
    %21 = arith.select %10, %17, %false : i1
    %22 = arith.andi %16, %c1_i32 : i32
    %23 = arith.cmpi eq, %22, %c0_i32 : i32
    %24 = arith.muli %14, %15 : i32
    %25 = arith.select %23, %14, %24 : i32
    %26 = arith.muli %15, %15 : i32
    %27 = arith.shrsi %16, %c1_i32 : i32
    %28 = arith.cmpi sgt, %27, %c0_i32 : i32
    %29 = arith.select %21, %25, %18 : i32
    %30 = arith.select %21, %26, %19 : i32
    %31 = arith.select %21, %27, %20 : i32
    %32 = arith.select %21, %28, %false : i1
    %33 = arith.andi %27, %c1_i32 : i32
    %34 = arith.cmpi eq, %33, %c0_i32 : i32
    %35 = arith.muli %25, %26 : i32
    %36 = arith.select %34, %25, %35 : i32
    %37 = arith.muli %26, %26 : i32
    %38 = arith.shrsi %27, %c1_i32 : i32
    %39 = arith.cmpi sgt, %38, %c0_i32 : i32
    %40 = arith.select %32, %36, %29 : i32
    %41 = arith.select %32, %37, %30 : i32
    %42 = arith.select %32, %38, %31 : i32
    %43 = arith.select %32, %39, %false : i1
    cf.cond_br %43, ^bb1(%41, %42, %40 : i32, i32, i32), ^bb2(%40 : i32)
  ^bb2(%44: i32):  // 2 preds: ^bb0, ^bb1
    return %44 : i32
  }
}
