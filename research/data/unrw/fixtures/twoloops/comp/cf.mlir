module {
  func.func @twoloops(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c-1_i32 = arith.constant -1 : i32
    %c1_i32 = arith.constant 1 : i32
    %c-2_i32 = arith.constant -2 : i32
    %c7_i32 = arith.constant 7 : i32
    %c2_i32 = arith.constant 2 : i32
    %c255_i32 = arith.constant 255 : i32
    %c3_i32 = arith.constant 3 : i32
    %c40503_i32 = arith.constant 40503 : i32
    %0 = arith.cmpi slt, %c0_i32, %arg1 : i32
    cf.cond_br %0, ^bb1, ^bb6(%arg0 : i32)
  ^bb1:  // pred: ^bb0
    %1 = arith.addi %arg1, %c-1_i32 : i32
    %2 = arith.andi %arg1, %c1_i32 : i32
    %3 = arith.cmpi ult, %1, %c1_i32 : i32
    cf.cond_br %3, ^bb5(%c0_i32, %arg0, %c0_i32 : i32, i32, i32), ^bb2
  ^bb2:  // pred: ^bb1
    %4 = arith.subi %arg1, %2 : i32
    %5 = arith.addi %4, %c-2_i32 : i32
    %6 = arith.shrui %5, %c1_i32 : i32
    %7 = arith.shli %6, %c1_i32 : i32
    %8 = arith.addi %4, %c-2_i32 : i32
    cf.br ^bb3(%arg0, %c0_i32 : i32, i32)
  ^bb3(%9: i32, %10: i32):  // 2 preds: ^bb2, ^bb3
    %11 = arith.shli %9, %c7_i32 : i32
    %12 = arith.xori %9, %11 : i32
    %13 = arith.addi %12, %10 : i32
    %14 = arith.addi %10, %c1_i32 : i32
    %15 = arith.shli %13, %c7_i32 : i32
    %16 = arith.xori %13, %15 : i32
    %17 = arith.addi %16, %14 : i32
    %18 = arith.addi %10, %c2_i32 : i32
    %19 = arith.cmpi ne, %10, %8 : i32
    cf.cond_br %19, ^bb3(%17, %18 : i32, i32), ^bb4(%17 : i32)
  ^bb4(%20: i32):  // pred: ^bb3
    %21 = arith.addi %7, %c2_i32 : i32
    cf.br ^bb5(%20, %20, %21 : i32, i32, i32)
  ^bb5(%22: i32, %23: i32, %24: i32):  // 2 preds: ^bb1, ^bb4
    %25 = arith.cmpi ne, %2, %c0_i32 : i32
    %26 = arith.shli %23, %c7_i32 : i32
    %27 = arith.xori %23, %26 : i32
    %28 = arith.addi %27, %24 : i32
    %29 = arith.select %25, %28, %22 : i32
    cf.br ^bb6(%29 : i32)
  ^bb6(%30: i32):  // 2 preds: ^bb0, ^bb5
    %31 = arith.andi %30, %c255_i32 : i32
    %32 = arith.cmpi ult, %c0_i32, %31 : i32
    cf.cond_br %32, ^bb7, ^bb11(%30 : i32)
  ^bb7:  // pred: ^bb6
    %33 = arith.addi %31, %c-1_i32 : i32
    %34 = arith.andi %31, %c1_i32 : i32
    %35 = arith.cmpi ult, %33, %c1_i32 : i32
    cf.cond_br %35, ^bb10(%c0_i32, %30 : i32, i32), ^bb8
  ^bb8:  // pred: ^bb7
    %36 = arith.subi %31, %34 : i32
    %37 = arith.addi %36, %c-2_i32 : i32
    cf.br ^bb9(%c0_i32, %30 : i32, i32)
  ^bb9(%38: i32, %39: i32):  // 2 preds: ^bb8, ^bb9
    %40 = arith.shrui %39, %c3_i32 : i32
    %41 = arith.xori %39, %40 : i32
    %42 = arith.addi %41, %c40503_i32 : i32
    %43 = arith.shrui %42, %c3_i32 : i32
    %44 = arith.xori %42, %43 : i32
    %45 = arith.addi %44, %c40503_i32 : i32
    %46 = arith.addi %38, %c2_i32 : i32
    %47 = arith.cmpi ne, %38, %37 : i32
    cf.cond_br %47, ^bb9(%46, %45 : i32, i32), ^bb10(%45, %45 : i32, i32)
  ^bb10(%48: i32, %49: i32):  // 2 preds: ^bb7, ^bb9
    %50 = arith.cmpi ne, %34, %c0_i32 : i32
    %51 = arith.shrui %49, %c3_i32 : i32
    %52 = arith.xori %49, %51 : i32
    %53 = arith.addi %52, %c40503_i32 : i32
    %54 = arith.select %50, %53, %48 : i32
    cf.br ^bb11(%54 : i32)
  ^bb11(%55: i32):  // 2 preds: ^bb6, ^bb10
    return %55 : i32
  }
}
