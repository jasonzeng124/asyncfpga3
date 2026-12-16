module {
  func.func @isprime(%arg0: i32) -> i32 {
    %c2_i32 = arith.constant 2 : i32
    %c4_i32 = arith.constant 4 : i32
    %c1_i32 = arith.constant 1 : i32
    %true = arith.constant true
    %c0_i32 = arith.constant 0 : i32
    %0 = arith.cmpi slt, %arg0, %c2_i32 : i32
    cf.cond_br %0, ^bb8(%c0_i32 : i32), ^bb1
  ^bb1:  // pred: ^bb0
    %1 = arith.cmpi sgt, %c4_i32, %arg0 : i32
    cf.cond_br %1, ^bb8(%c1_i32 : i32), ^bb3(%c2_i32 : i32)
  ^bb2(%2: i32):  // pred: ^bb7
    %3 = arith.muli %2, %2 : i32
    %4 = arith.cmpi sgt, %3, %arg0 : i32
    cf.cond_br %4, ^bb8(%c1_i32 : i32), ^bb3(%2 : i32)
  ^bb3(%5: i32):  // 2 preds: ^bb1, ^bb2
    %6 = arith.shrsi %arg0, %c1_i32 : i32
    cf.br ^bb4(%5 : i32)
  ^bb4(%7: i32):  // 2 preds: ^bb3, ^bb4
    %8 = arith.cmpi sgt, %7, %6 : i32
    %9 = arith.shli %7, %c1_i32 : i32
    %10 = arith.cmpi sgt, %9, %6 : i32
    %11 = arith.shli %9, %c1_i32 : i32
    %12 = arith.select %8, %7, %9 : i32
    %13 = arith.select %8, %9, %11 : i32
    %14 = arith.select %8, %true, %10 : i1
    %15 = arith.cmpi sgt, %11, %6 : i32
    %16 = arith.shli %11, %c1_i32 : i32
    %17 = arith.select %14, %12, %11 : i32
    %18 = arith.select %14, %13, %16 : i32
    %19 = arith.select %14, %true, %15 : i1
    %20 = arith.cmpi sgt, %16, %6 : i32
    %21 = arith.shli %16, %c1_i32 : i32
    %22 = arith.select %19, %17, %16 : i32
    %23 = arith.select %19, %18, %21 : i32
    %24 = arith.select %19, %true, %20 : i1
    cf.cond_br %24, ^bb5(%22 : i32), ^bb4(%23 : i32)
  ^bb5(%25: i32):  // pred: ^bb4
    %26 = arith.cmpi slt, %25, %5 : i32
    cf.cond_br %26, ^bb7(%arg0 : i32), ^bb6(%25, %arg0 : i32, i32)
  ^bb6(%27: i32, %28: i32):  // 2 preds: ^bb5, ^bb6
    %29 = arith.cmpi slt, %28, %27 : i32
    %30 = arith.subi %28, %27 : i32
    %31 = arith.select %29, %28, %30 : i32
    %32 = arith.shrsi %27, %c1_i32 : i32
    %33 = arith.cmpi slt, %32, %5 : i32
    %34 = arith.cmpi slt, %31, %32 : i32
    %35 = arith.subi %31, %32 : i32
    %36 = arith.select %34, %31, %35 : i32
    %37 = arith.shrsi %32, %c1_i32 : i32
    %38 = arith.cmpi slt, %37, %5 : i32
    %39 = arith.select %33, %31, %36 : i32
    %40 = arith.select %33, %32, %37 : i32
    %41 = arith.select %33, %true, %38 : i1
    %42 = arith.cmpi slt, %36, %37 : i32
    %43 = arith.subi %36, %37 : i32
    %44 = arith.select %42, %36, %43 : i32
    %45 = arith.shrsi %37, %c1_i32 : i32
    %46 = arith.cmpi slt, %45, %5 : i32
    %47 = arith.select %41, %39, %44 : i32
    %48 = arith.select %41, %40, %45 : i32
    %49 = arith.select %41, %true, %46 : i1
    %50 = arith.cmpi slt, %44, %45 : i32
    %51 = arith.subi %44, %45 : i32
    %52 = arith.select %50, %44, %51 : i32
    %53 = arith.shrsi %45, %c1_i32 : i32
    %54 = arith.cmpi slt, %53, %5 : i32
    %55 = arith.select %49, %47, %52 : i32
    %56 = arith.select %49, %48, %53 : i32
    %57 = arith.select %49, %true, %54 : i1
    cf.cond_br %57, ^bb7(%55 : i32), ^bb6(%56, %55 : i32, i32)
  ^bb7(%58: i32):  // 2 preds: ^bb5, ^bb6
    %59 = arith.cmpi eq, %58, %c0_i32 : i32
    %60 = arith.addi %5, %c1_i32 : i32
    cf.cond_br %59, ^bb8(%c0_i32 : i32), ^bb2(%60 : i32)
  ^bb8(%61: i32):  // 4 preds: ^bb0, ^bb1, ^bb2, ^bb7
    return %61 : i32
  }
}
