module {
  func.func @quadrec(%arg0: i32 {handshake.arg_name = "x"}, %arg1: i32 {handshake.arg_name = "n"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c1013904242_i32 = arith.constant {handshake.name = "constant3"} 1013904242 : i32
    %c1779033703_i32 = arith.constant {handshake.name = "constant4"} 1779033703 : i32
    %c-1150833019_i32 = arith.constant {handshake.name = "constant5"} -1150833019 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1, ^bb6(%c-1150833019_i32, %c1779033703_i32, %arg0, %c1013904242_i32 : i32, i32, i32, i32) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c-1150833019_i32_0 = arith.constant {handshake.name = "constant8"} -1150833019 : i32
    %c1779033703_i32_1 = arith.constant {handshake.name = "constant9"} 1779033703 : i32
    %c1013904242_i32_2 = arith.constant {handshake.name = "constant10"} 1013904242 : i32
    %c1_i32 = arith.constant {handshake.name = "constant11"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant12"} -1 : i32
    %c0_i32_3 = arith.constant {handshake.name = "constant13"} 0 : i32
    %1 = arith.addi %arg1, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.andi %arg1, %c1_i32 {handshake.name = "andi0"} : i32
    %3 = arith.cmpi ult, %1, %c1_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %3, ^bb4(%c0_i32_3, %c0_i32_3, %c0_i32_3, %c0_i32_3, %c1013904242_i32_2, %arg0, %c1779033703_i32_1, %c-1150833019_i32_0 : i32, i32, i32, i32, i32, i32, i32, i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c-1150833019_i32_4 = arith.constant {handshake.name = "constant14"} -1150833019 : i32
    %c1779033703_i32_5 = arith.constant {handshake.name = "constant15"} 1779033703 : i32
    %c1013904242_i32_6 = arith.constant {handshake.name = "constant16"} 1013904242 : i32
    %c0_i32_7 = arith.constant {handshake.name = "constant17"} 0 : i32
    %4 = arith.subi %arg1, %2 {handshake.name = "subi0"} : i32
    cf.br ^bb3(%c0_i32_7, %c1013904242_i32_6, %arg0, %c1779033703_i32_5, %c-1150833019_i32_4 : i32, i32, i32, i32, i32) {handshake.name = "br0"}
  ^bb3(%5: i32, %6: i32, %7: i32, %8: i32, %9: i32):  // 2 preds: ^bb2, ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant18"} 2 : i32
    %c3_i32 = arith.constant {handshake.name = "constant19"} 3 : i32
    %10 = arith.xori %8, %9 {handshake.name = "xori0"} : i32
    %11 = arith.addi %7, %10 {handshake.name = "addi1"} : i32
    %12 = arith.shrui %6, %c3_i32 {handshake.name = "shrui0"} : i32
    %13 = arith.addi %11, %12 {handshake.name = "addi2"} : i32
    %14 = arith.xori %9, %6 {handshake.name = "xori1"} : i32
    %15 = arith.addi %8, %14 {handshake.name = "addi3"} : i32
    %16 = arith.shrui %13, %c3_i32 {handshake.name = "shrui1"} : i32
    %17 = arith.addi %15, %16 {handshake.name = "addi4"} : i32
    %18 = arith.addi %5, %c2_i32 {handshake.name = "addi5"} : i32
    %19 = arith.cmpi ne, %18, %4 {handshake.name = "cmpi2"} : i32
    cf.cond_br %19, ^bb3(%18, %17, %9, %6, %13 : i32, i32, i32, i32, i32), ^bb4(%13, %9, %6, %17, %17, %9, %6, %13 : i32, i32, i32, i32, i32, i32, i32, i32) {handshake.name = "cond_br2"}
  ^bb4(%20: i32, %21: i32, %22: i32, %23: i32, %24: i32, %25: i32, %26: i32, %27: i32):  // 2 preds: ^bb1, ^bb3
    %c0_i32_8 = arith.constant {handshake.name = "constant20"} 0 : i32
    %28 = arith.cmpi ne, %2, %c0_i32_8 {handshake.name = "cmpi3"} : i32
    cf.cond_br %28, ^bb5, ^bb6(%20, %22, %21, %23 : i32, i32, i32, i32) {handshake.name = "cond_br3"}
  ^bb5:  // pred: ^bb4
    %c3_i32_9 = arith.constant {handshake.name = "constant21"} 3 : i32
    %29 = arith.xori %26, %27 {handshake.name = "xori2"} : i32
    %30 = arith.addi %25, %29 {handshake.name = "addi6"} : i32
    %31 = arith.shrui %24, %c3_i32_9 {handshake.name = "shrui2"} : i32
    %32 = arith.addi %30, %31 {handshake.name = "addi7"} : i32
    cf.br ^bb6(%24, %27, %26, %32 : i32, i32, i32, i32) {handshake.name = "br1"}
  ^bb6(%33: i32, %34: i32, %35: i32, %36: i32):  // 3 preds: ^bb0, ^bb4, ^bb5
    %c2_i32_10 = arith.constant {handshake.name = "constant22"} 2 : i32
    %c3_i32_11 = arith.constant {handshake.name = "constant23"} 3 : i32
    %c1_i32_12 = arith.constant {handshake.name = "constant24"} 1 : i32
    %37 = arith.shli %34, %c1_i32_12 {handshake.name = "shli0"} : i32
    %38 = arith.shli %33, %c2_i32_10 {handshake.name = "shli1"} : i32
    %39 = arith.xori %37, %38 {handshake.name = "xori3"} : i32
    %40 = arith.shli %36, %c3_i32_11 {handshake.name = "shli2"} : i32
    %41 = arith.xori %39, %40 {handshake.name = "xori4"} : i32
    %42 = arith.xori %41, %35 {handshake.name = "xori5"} : i32
    return {handshake.name = "return0"} %42 : i32
  }
}

