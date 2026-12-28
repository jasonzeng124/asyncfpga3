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
    %8 = arith.addi %arg0, %c-1_i32 {handshake.name = "addi3"} : i32
    cf.br ^bb2(%c0_i32_1, %c1_i32_0 : i32, i32) {handshake.name = "br0"}
  ^bb2(%9: i32, %10: i32):  // 2 preds: ^bb1, ^bb7
    %c0_i32_2 = arith.constant {handshake.name = "constant11"} 0 : i32
    %11 = arith.cmpi sgt, %arg1, %c0_i32_2 {handshake.name = "cmpi1"} : i32
    cf.cond_br %11, ^bb3, ^bb7(%10 : i32) {handshake.name = "cond_br1"}
  ^bb3:  // pred: ^bb2
    %c1_i32_3 = arith.constant {handshake.name = "constant12"} 1 : i32
    %c0_i32_4 = arith.constant {handshake.name = "constant13"} 0 : i32
    %12 = arith.andi %arg1, %c1_i32_3 {handshake.name = "andi0"} : i32
    %13 = arith.cmpi ult, %1, %c1_i32_3 {handshake.name = "cmpi2"} : i32
    cf.cond_br %13, ^bb6(%c0_i32_4, %c0_i32_4, %10 : i32, i32, i32), ^bb4 {handshake.name = "cond_br2"}
  ^bb4:  // pred: ^bb3
    %c-2_i32_5 = arith.constant {handshake.name = "constant14"} -2 : i32
    %c0_i32_6 = arith.constant {handshake.name = "constant15"} 0 : i32
    %14 = arith.subi %arg1, %12 {handshake.name = "subi0"} : i32
    %15 = arith.addi %14, %c-2_i32_5 {handshake.name = "addi4"} : i32
    cf.br ^bb5(%c0_i32_6, %10 : i32, i32) {handshake.name = "br1"}
  ^bb5(%16: i32, %17: i32):  // 2 preds: ^bb4, ^bb5
    %c3_i32 = arith.constant {handshake.name = "constant16"} 3 : i32
    %c2_i32_7 = arith.constant {handshake.name = "constant17"} 2 : i32
    %c1_i32_8 = arith.constant {handshake.name = "constant18"} 1 : i32
    %18 = arith.shli %17, %c3_i32 {handshake.name = "shli2"} : i32
    %19 = arith.xori %17, %18 {handshake.name = "xori0"} : i32
    %20 = arith.addi %19, %9 {handshake.name = "addi5"} : i32
    %21 = arith.addi %20, %16 {handshake.name = "addi6"} : i32
    %22 = arith.addi %16, %c1_i32_8 {handshake.name = "addi7"} : i32
    %23 = arith.shli %21, %c3_i32 {handshake.name = "shli3"} : i32
    %24 = arith.xori %21, %23 {handshake.name = "xori1"} : i32
    %25 = arith.addi %24, %9 {handshake.name = "addi8"} : i32
    %26 = arith.addi %25, %22 {handshake.name = "addi9"} : i32
    %27 = arith.addi %16, %c2_i32_7 {handshake.name = "addi10"} : i32
    %28 = arith.cmpi ne, %16, %15 {handshake.name = "cmpi3"} : i32
    cf.cond_br %28, ^bb5(%27, %26 : i32, i32), ^bb6(%26, %7, %26 : i32, i32, i32) {handshake.name = "cond_br3"}
  ^bb6(%29: i32, %30: i32, %31: i32):  // 2 preds: ^bb3, ^bb5
    %c3_i32_9 = arith.constant {handshake.name = "constant19"} 3 : i32
    %c0_i32_10 = arith.constant {handshake.name = "constant20"} 0 : i32
    %32 = arith.cmpi ne, %12, %c0_i32_10 {handshake.name = "cmpi4"} : i32
    %33 = arith.shli %31, %c3_i32_9 {handshake.name = "shli4"} : i32
    %34 = arith.xori %31, %33 {handshake.name = "xori2"} : i32
    %35 = arith.addi %34, %9 {handshake.name = "addi11"} : i32
    %36 = arith.addi %35, %30 {handshake.name = "addi12"} : i32
    %37 = arith.select %32, %36, %29 {handshake.name = "select0"} : i32
    cf.br ^bb7(%37 : i32) {handshake.name = "br2"}
  ^bb7(%38: i32):  // 2 preds: ^bb2, ^bb6
    %c1_i32_11 = arith.constant {handshake.name = "constant21"} 1 : i32
    %39 = arith.addi %9, %c1_i32_11 {handshake.name = "addi13"} : i32
    %40 = arith.cmpi ne, %9, %8 {handshake.name = "cmpi5"} : i32
    cf.cond_br %40, ^bb2(%39, %38 : i32, i32), ^bb8(%38 : i32) {handshake.name = "cond_br4"}
  ^bb8(%41: i32):  // 2 preds: ^bb0, ^bb7
    return {handshake.name = "return0"} %41 : i32
  }
}

