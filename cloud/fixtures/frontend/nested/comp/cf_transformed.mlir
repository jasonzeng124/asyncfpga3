module {
  func.func @nested(%arg0: i32 {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "b"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c1_i32 = arith.constant {handshake.name = "constant2"} 1 : i32
    %0 = arith.cmpi sgt, %arg0, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1, ^bb8(%c1_i32 : i32) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c2_i32 = arith.constant {handshake.name = "constant6"} 2 : i32
    %c-2_i32 = arith.constant {handshake.name = "constant7"} -2 : i32
    %c1_i32_0 = arith.constant {handshake.name = "constant8"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant9"} -1 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant10"} 0 : i32
    %1 = arith.addi %arg1, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.shrui %arg1, %c1_i32_0 {handshake.name = "shrui0"} : i32
    %3 = arith.shli %2, %c1_i32_0 {handshake.name = "shli0"} : i32
    %4 = arith.addi %3, %c-2_i32 {handshake.name = "addi1"} : i32
    %5 = arith.shrui %4, %c1_i32_0 {handshake.name = "shrui1"} : i32
    %6 = arith.shli %5, %c1_i32_0 {handshake.name = "shli1"} : i32
    %7 = arith.addi %6, %c2_i32 {handshake.name = "addi2"} : i32
    cf.br ^bb2(%c0_i32_1, %c1_i32_0 : i32, i32) {handshake.name = "br0"}
  ^bb2(%8: i32, %9: i32):  // 2 preds: ^bb1, ^bb7
    %c0_i32_2 = arith.constant {handshake.name = "constant11"} 0 : i32
    %10 = arith.cmpi sgt, %arg1, %c0_i32_2 {handshake.name = "cmpi1"} : i32
    cf.cond_br %10, ^bb3, ^bb7(%9 : i32) {handshake.name = "cond_br1"}
  ^bb3:  // pred: ^bb2
    %c1_i32_3 = arith.constant {handshake.name = "constant12"} 1 : i32
    %c0_i32_4 = arith.constant {handshake.name = "constant13"} 0 : i32
    %11 = arith.andi %arg1, %c1_i32_3 {handshake.name = "andi0"} : i32
    %12 = arith.cmpi ult, %1, %c1_i32_3 {handshake.name = "cmpi2"} : i32
    cf.cond_br %12, ^bb6(%c0_i32_4, %c0_i32_4, %9 : i32, i32, i32), ^bb4 {handshake.name = "cond_br2"}
  ^bb4:  // pred: ^bb3
    %c0_i32_5 = arith.constant {handshake.name = "constant14"} 0 : i32
    %13 = arith.subi %arg1, %11 {handshake.name = "subi0"} : i32
    cf.br ^bb5(%c0_i32_5, %9 : i32, i32) {handshake.name = "br1"}
  ^bb5(%14: i32, %15: i32):  // 2 preds: ^bb4, ^bb5
    %c3_i32 = arith.constant {handshake.name = "constant15"} 3 : i32
    %c2_i32_6 = arith.constant {handshake.name = "constant16"} 2 : i32
    %c1_i32_7 = arith.constant {handshake.name = "constant17"} 1 : i32
    %16 = arith.shli %15, %c3_i32 {handshake.name = "shli2"} : i32
    %17 = arith.xori %15, %16 {handshake.name = "xori0"} : i32
    %18 = arith.addi %17, %8 {handshake.name = "addi3"} : i32
    %19 = arith.addi %18, %14 {handshake.name = "addi4"} : i32
    %20 = arith.addi %14, %c1_i32_7 {handshake.name = "addi5"} : i32
    %21 = arith.shli %19, %c3_i32 {handshake.name = "shli3"} : i32
    %22 = arith.xori %19, %21 {handshake.name = "xori1"} : i32
    %23 = arith.addi %22, %8 {handshake.name = "addi6"} : i32
    %24 = arith.addi %23, %20 {handshake.name = "addi7"} : i32
    %25 = arith.addi %14, %c2_i32_6 {handshake.name = "addi8"} : i32
    %26 = arith.cmpi ne, %25, %13 {handshake.name = "cmpi3"} : i32
    cf.cond_br %26, ^bb5(%25, %24 : i32, i32), ^bb6(%24, %7, %24 : i32, i32, i32) {handshake.name = "cond_br3"}
  ^bb6(%27: i32, %28: i32, %29: i32):  // 2 preds: ^bb3, ^bb5
    %c3_i32_8 = arith.constant {handshake.name = "constant18"} 3 : i32
    %c0_i32_9 = arith.constant {handshake.name = "constant19"} 0 : i32
    %30 = arith.cmpi ne, %11, %c0_i32_9 {handshake.name = "cmpi4"} : i32
    %31 = arith.shli %29, %c3_i32_8 {handshake.name = "shli4"} : i32
    %32 = arith.xori %29, %31 {handshake.name = "xori2"} : i32
    %33 = arith.addi %32, %8 {handshake.name = "addi9"} : i32
    %34 = arith.addi %33, %28 {handshake.name = "addi10"} : i32
    %35 = arith.select %30, %34, %27 {handshake.name = "select0"} : i32
    cf.br ^bb7(%35 : i32) {handshake.name = "br2"}
  ^bb7(%36: i32):  // 2 preds: ^bb2, ^bb6
    %c1_i32_10 = arith.constant {handshake.name = "constant20"} 1 : i32
    %37 = arith.addi %8, %c1_i32_10 {handshake.name = "addi11"} : i32
    %38 = arith.cmpi ne, %37, %arg0 {handshake.name = "cmpi5"} : i32
    cf.cond_br %38, ^bb2(%37, %36 : i32, i32), ^bb8(%36 : i32) {handshake.name = "cond_br4"}
  ^bb8(%39: i32):  // 2 preds: ^bb0, ^bb7
    return {handshake.name = "return0"} %39 : i32
  }
}

