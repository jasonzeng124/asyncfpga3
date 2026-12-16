module {
  func.func @gcd(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %true = arith.constant true
    %c2_i32 = arith.constant 2 : i32
    %c-1_i32 = arith.constant -1 : i32
    %0 = arith.cmpi eq, %arg0, %c0_i32 : i32
    cf.cond_br %0, ^bb16(%arg1 : i32), ^bb1
  ^bb1:  // pred: ^bb0
    %1 = arith.cmpi eq, %arg1, %c0_i32 : i32
    cf.cond_br %1, ^bb16(%arg0 : i32), ^bb2
  ^bb2:  // pred: ^bb1
    %2 = arith.ori %arg0, %arg1 : i32
    %3 = arith.andi %2, %c1_i32 : i32
    %4 = arith.cmpi eq, %3, %c0_i32 : i32
    cf.cond_br %4, ^bb3(%arg0, %arg1, %c0_i32 : i32, i32, i32), ^bb4(%c0_i32, %arg1, %arg0 : i32, i32, i32)
  ^bb3(%5: i32, %6: i32, %7: i32):  // 2 preds: ^bb2, ^bb3
    %8 = arith.shrsi %5, %c1_i32 : i32
    %9 = arith.shrsi %6, %c1_i32 : i32
    %10 = arith.addi %7, %c1_i32 : i32
    %11 = arith.ori %8, %9 : i32
    %12 = arith.andi %11, %c1_i32 : i32
    %13 = arith.cmpi eq, %12, %c0_i32 : i32
    %14 = arith.xori %13, %true : i1
    %15 = arith.shrsi %8, %c1_i32 : i32
    %16 = arith.shrsi %9, %c1_i32 : i32
    %17 = arith.addi %7, %c2_i32 : i32
    %18 = arith.ori %15, %16 : i32
    %19 = arith.andi %18, %c1_i32 : i32
    %20 = arith.cmpi eq, %19, %c0_i32 : i32
    %21 = arith.xori %20, %true : i1
    %22 = arith.ori %14, %21 : i1
    %23 = arith.select %14, %10, %17 : i32
    %24 = arith.select %14, %9, %16 : i32
    %25 = arith.select %14, %8, %15 : i32
    cf.cond_br %22, ^bb4(%23, %24, %25 : i32, i32, i32), ^bb3(%15, %16, %17 : i32, i32, i32)
  ^bb4(%26: i32, %27: i32, %28: i32):  // 2 preds: ^bb2, ^bb3
    cf.br ^bb5(%28 : i32)
  ^bb5(%29: i32):  // 2 preds: ^bb4, ^bb6
    %30 = arith.cmpi slt, %29, %c1_i32 : i32
    %31 = arith.andi %29, %c1_i32 : i32
    %32 = arith.cmpi ne, %31, %c0_i32 : i32
    %33 = arith.ori %32, %30 : i1
    %34 = arith.shrsi %29, %c1_i32 : i32
    cf.cond_br %33, ^bb7(%29 : i32), ^bb6
  ^bb6:  // pred: ^bb5
    %35 = arith.cmpi slt, %34, %c1_i32 : i32
    %36 = arith.andi %34, %c1_i32 : i32
    %37 = arith.cmpi ne, %36, %c0_i32 : i32
    %38 = arith.ori %37, %35 : i1
    %39 = arith.shrsi %34, %c1_i32 : i32
    cf.cond_br %38, ^bb7(%34 : i32), ^bb5(%39 : i32)
  ^bb7(%40: i32):  // 2 preds: ^bb5, ^bb6
    cf.br ^bb8(%27 : i32)
  ^bb8(%41: i32):  // 2 preds: ^bb7, ^bb9
    %42 = arith.cmpi slt, %41, %c1_i32 : i32
    %43 = arith.andi %41, %c1_i32 : i32
    %44 = arith.cmpi ne, %43, %c0_i32 : i32
    %45 = arith.ori %44, %42 : i1
    %46 = arith.shrsi %41, %c1_i32 : i32
    cf.cond_br %45, ^bb10(%41 : i32), ^bb9
  ^bb9:  // pred: ^bb8
    %47 = arith.cmpi slt, %46, %c1_i32 : i32
    %48 = arith.andi %46, %c1_i32 : i32
    %49 = arith.cmpi ne, %48, %c0_i32 : i32
    %50 = arith.ori %49, %47 : i1
    %51 = arith.shrsi %46, %c1_i32 : i32
    cf.cond_br %50, ^bb10(%46 : i32), ^bb8(%51 : i32)
  ^bb10(%52: i32):  // 2 preds: ^bb8, ^bb9
    %53 = arith.cmpi eq, %40, %c0_i32 : i32
    cf.cond_br %53, ^bb15(%52 : i32), ^bb12(%40, %52 : i32, i32)
  ^bb11(%54: i32):  // 2 preds: ^bb13, ^bb14
    %55 = arith.cmpi slt, %58, %59 : i32
    %56 = arith.select %55, %58, %59 : i32
    %57 = arith.cmpi eq, %54, %c0_i32 : i32
    cf.cond_br %57, ^bb15(%56 : i32), ^bb12(%54, %56 : i32, i32)
  ^bb12(%58: i32, %59: i32):  // 2 preds: ^bb10, ^bb11
    %60 = arith.subi %58, %59 : i32
    %61 = arith.cmpi sgt, %60, %c-1_i32 : i32
    %62 = arith.subi %c0_i32, %60 : i32
    %63 = arith.select %61, %60, %62 : i32
    cf.br ^bb13(%63 : i32)
  ^bb13(%64: i32):  // 2 preds: ^bb12, ^bb14
    %65 = arith.cmpi slt, %64, %c1_i32 : i32
    %66 = arith.andi %64, %c1_i32 : i32
    %67 = arith.cmpi ne, %66, %c0_i32 : i32
    %68 = arith.ori %67, %65 : i1
    %69 = arith.shrsi %64, %c1_i32 : i32
    cf.cond_br %68, ^bb11(%64 : i32), ^bb14
  ^bb14:  // pred: ^bb13
    %70 = arith.cmpi slt, %69, %c1_i32 : i32
    %71 = arith.andi %69, %c1_i32 : i32
    %72 = arith.cmpi ne, %71, %c0_i32 : i32
    %73 = arith.ori %72, %70 : i1
    %74 = arith.shrsi %69, %c1_i32 : i32
    cf.cond_br %73, ^bb11(%69 : i32), ^bb13(%74 : i32)
  ^bb15(%75: i32):  // 2 preds: ^bb10, ^bb11
    %76 = arith.shli %75, %26 : i32
    cf.br ^bb16(%76 : i32)
  ^bb16(%77: i32):  // 3 preds: ^bb0, ^bb1, ^bb15
    return %77 : i32
  }
}
