module {
  func.func @gcd(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %c2_i32 = arith.constant 2 : i32
    %c-1_i32 = arith.constant -1 : i32
    %0 = arith.cmpi eq, %arg0, %c0_i32 : i32
    cf.cond_br %0, ^bb17(%arg1 : i32), ^bb1
  ^bb1:  // pred: ^bb0
    %1 = arith.cmpi eq, %arg1, %c0_i32 : i32
    cf.cond_br %1, ^bb17(%arg0 : i32), ^bb2
  ^bb2:  // pred: ^bb1
    %2 = arith.ori %arg0, %arg1 : i32
    %3 = arith.andi %2, %c1_i32 : i32
    %4 = arith.cmpi eq, %3, %c0_i32 : i32
    cf.cond_br %4, ^bb3(%arg0, %arg1, %c0_i32 : i32, i32, i32), ^bb5(%c0_i32, %arg1, %arg0 : i32, i32, i32)
  ^bb3(%5: i32, %6: i32, %7: i32):  // 2 preds: ^bb2, ^bb4
    %8 = arith.shrsi %5, %c1_i32 : i32
    %9 = arith.shrsi %6, %c1_i32 : i32
    %10 = arith.addi %7, %c1_i32 : i32
    %11 = arith.ori %8, %9 : i32
    %12 = arith.andi %11, %c1_i32 : i32
    %13 = arith.cmpi eq, %12, %c0_i32 : i32
    cf.cond_br %13, ^bb4, ^bb5(%10, %9, %8 : i32, i32, i32)
  ^bb4:  // pred: ^bb3
    %14 = arith.shrsi %8, %c1_i32 : i32
    %15 = arith.shrsi %9, %c1_i32 : i32
    %16 = arith.addi %7, %c2_i32 : i32
    %17 = arith.ori %14, %15 : i32
    %18 = arith.andi %17, %c1_i32 : i32
    %19 = arith.cmpi eq, %18, %c0_i32 : i32
    cf.cond_br %19, ^bb3(%14, %15, %16 : i32, i32, i32), ^bb5(%16, %15, %14 : i32, i32, i32)
  ^bb5(%20: i32, %21: i32, %22: i32):  // 3 preds: ^bb2, ^bb3, ^bb4
    cf.br ^bb6(%22 : i32)
  ^bb6(%23: i32):  // 2 preds: ^bb5, ^bb7
    %24 = arith.cmpi slt, %23, %c1_i32 : i32
    %25 = arith.andi %23, %c1_i32 : i32
    %26 = arith.cmpi ne, %25, %c0_i32 : i32
    %27 = arith.ori %26, %24 : i1
    %28 = arith.shrsi %23, %c1_i32 : i32
    cf.cond_br %27, ^bb8(%23 : i32), ^bb7
  ^bb7:  // pred: ^bb6
    %29 = arith.cmpi slt, %28, %c1_i32 : i32
    %30 = arith.andi %28, %c1_i32 : i32
    %31 = arith.cmpi ne, %30, %c0_i32 : i32
    %32 = arith.ori %31, %29 : i1
    %33 = arith.shrsi %28, %c1_i32 : i32
    cf.cond_br %32, ^bb8(%28 : i32), ^bb6(%33 : i32)
  ^bb8(%34: i32):  // 2 preds: ^bb6, ^bb7
    cf.br ^bb9(%21 : i32)
  ^bb9(%35: i32):  // 2 preds: ^bb8, ^bb10
    %36 = arith.cmpi slt, %35, %c1_i32 : i32
    %37 = arith.andi %35, %c1_i32 : i32
    %38 = arith.cmpi ne, %37, %c0_i32 : i32
    %39 = arith.ori %38, %36 : i1
    %40 = arith.shrsi %35, %c1_i32 : i32
    cf.cond_br %39, ^bb11(%35 : i32), ^bb10
  ^bb10:  // pred: ^bb9
    %41 = arith.cmpi slt, %40, %c1_i32 : i32
    %42 = arith.andi %40, %c1_i32 : i32
    %43 = arith.cmpi ne, %42, %c0_i32 : i32
    %44 = arith.ori %43, %41 : i1
    %45 = arith.shrsi %40, %c1_i32 : i32
    cf.cond_br %44, ^bb11(%40 : i32), ^bb9(%45 : i32)
  ^bb11(%46: i32):  // 2 preds: ^bb9, ^bb10
    %47 = arith.cmpi eq, %34, %c0_i32 : i32
    cf.cond_br %47, ^bb16(%46 : i32), ^bb13(%34, %46 : i32, i32)
  ^bb12(%48: i32):  // 2 preds: ^bb14, ^bb15
    %49 = arith.cmpi slt, %52, %53 : i32
    %50 = arith.select %49, %52, %53 : i32
    %51 = arith.cmpi eq, %48, %c0_i32 : i32
    cf.cond_br %51, ^bb16(%50 : i32), ^bb13(%48, %50 : i32, i32)
  ^bb13(%52: i32, %53: i32):  // 2 preds: ^bb11, ^bb12
    %54 = arith.subi %52, %53 : i32
    %55 = arith.cmpi sgt, %54, %c-1_i32 : i32
    %56 = arith.subi %c0_i32, %54 : i32
    %57 = arith.select %55, %54, %56 : i32
    cf.br ^bb14(%57 : i32)
  ^bb14(%58: i32):  // 2 preds: ^bb13, ^bb15
    %59 = arith.cmpi slt, %58, %c1_i32 : i32
    %60 = arith.andi %58, %c1_i32 : i32
    %61 = arith.cmpi ne, %60, %c0_i32 : i32
    %62 = arith.ori %61, %59 : i1
    %63 = arith.shrsi %58, %c1_i32 : i32
    cf.cond_br %62, ^bb12(%58 : i32), ^bb15
  ^bb15:  // pred: ^bb14
    %64 = arith.cmpi slt, %63, %c1_i32 : i32
    %65 = arith.andi %63, %c1_i32 : i32
    %66 = arith.cmpi ne, %65, %c0_i32 : i32
    %67 = arith.ori %66, %64 : i1
    %68 = arith.shrsi %63, %c1_i32 : i32
    cf.cond_br %67, ^bb12(%63 : i32), ^bb14(%68 : i32)
  ^bb16(%69: i32):  // 2 preds: ^bb11, ^bb12
    %70 = arith.shli %69, %20 : i32
    cf.br ^bb17(%70 : i32)
  ^bb17(%71: i32):  // 3 preds: ^bb0, ^bb1, ^bb16
    return %71 : i32
  }
}
