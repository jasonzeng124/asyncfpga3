module {
  func.func @quadrec(%arg0: i32 {handshake.arg_name = "x"}, %arg1: i32 {handshake.arg_name = "n"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c1013904242_i32 = arith.constant {handshake.name = "constant4"} 1013904242 : i32
    %c1779033703_i32 = arith.constant {handshake.name = "constant5"} 1779033703 : i32
    %c-1150833019_i32 = arith.constant {handshake.name = "constant6"} -1150833019 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1, ^bb6(%c-1150833019_i32, %c1779033703_i32, %arg0, %c1013904242_i32 : i32, i32, i32, i32) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c-1150833019_i32_0 = arith.constant {handshake.name = "constant9"} -1150833019 : i32
    %c1779033703_i32_1 = arith.constant {handshake.name = "constant10"} 1779033703 : i32
    %c1013904242_i32_2 = arith.constant {handshake.name = "constant11"} 1013904242 : i32
    %c1_i32 = arith.constant {handshake.name = "constant12"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant13"} -1 : i32
    %c0_i32_3 = arith.constant {handshake.name = "constant14"} 0 : i32
    %1 = arith.addi %arg1, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.andi %arg1, %c1_i32 {handshake.name = "andi0"} : i32
    %3 = arith.cmpi ult, %1, %c1_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %3, ^bb4(%c0_i32_3, %c0_i32_3, %c0_i32_3, %c0_i32_3, %c1013904242_i32_2, %arg0, %c1779033703_i32_1, %c-1150833019_i32_0 : i32, i32, i32, i32, i32, i32, i32, i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c-1150833019_i32_4 = arith.constant {handshake.name = "constant15"} -1150833019 : i32
    %c1779033703_i32_5 = arith.constant {handshake.name = "constant16"} 1779033703 : i32
    %c1013904242_i32_6 = arith.constant {handshake.name = "constant17"} 1013904242 : i32
    %c-2_i32 = arith.constant {handshake.name = "constant18"} -2 : i32
    %c0_i32_7 = arith.constant {handshake.name = "constant19"} 0 : i32
    %4 = arith.subi %arg1, %2 {handshake.name = "subi0"} : i32
    %5 = arith.addi %4, %c-2_i32 {handshake.name = "addi1"} : i32
    cf.br ^bb3(%c0_i32_7, %c1013904242_i32_6, %arg0, %c1779033703_i32_5, %c-1150833019_i32_4 : i32, i32, i32, i32, i32) {handshake.name = "br0"}
  ^bb3(%6: i32, %7: i32, %8: i32, %9: i32, %10: i32):  // 2 preds: ^bb2, ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant20"} 2 : i32
    %c3_i32 = arith.constant {handshake.name = "constant21"} 3 : i32
    %11 = arith.xori %9, %10 {handshake.name = "xori0"} : i32
    %12 = arith.addi %8, %11 {handshake.name = "addi2"} : i32
    %13 = arith.shrui %7, %c3_i32 {handshake.name = "shrui0"} : i32
    %14 = arith.addi %12, %13 {handshake.name = "addi3"} : i32
    %15 = arith.xori %10, %7 {handshake.name = "xori1"} : i32
    %16 = arith.addi %9, %15 {handshake.name = "addi4"} : i32
    %17 = arith.shrui %14, %c3_i32 {handshake.name = "shrui1"} : i32
    %18 = arith.addi %16, %17 {handshake.name = "addi5"} : i32
    %19 = arith.addi %6, %c2_i32 {handshake.name = "addi6"} : i32
    %20 = arith.cmpi ne, %6, %5 {handshake.name = "cmpi2"} : i32
    cf.cond_br %20, ^bb3(%19, %18, %10, %7, %14 : i32, i32, i32, i32, i32), ^bb4(%14, %10, %7, %18, %18, %10, %7, %14 : i32, i32, i32, i32, i32, i32, i32, i32) {handshake.name = "cond_br2"}
  ^bb4(%21: i32, %22: i32, %23: i32, %24: i32, %25: i32, %26: i32, %27: i32, %28: i32):  // 2 preds: ^bb1, ^bb3
    %c0_i32_8 = arith.constant {handshake.name = "constant22"} 0 : i32
    %29 = arith.cmpi ne, %2, %c0_i32_8 {handshake.name = "cmpi3"} : i32
    cf.cond_br %29, ^bb5, ^bb6(%21, %23, %22, %24 : i32, i32, i32, i32) {handshake.name = "cond_br3"}
  ^bb5:  // pred: ^bb4
    %c3_i32_9 = arith.constant {handshake.name = "constant23"} 3 : i32
    %30 = arith.xori %27, %28 {handshake.name = "xori2"} : i32
    %31 = arith.addi %26, %30 {handshake.name = "addi7"} : i32
    %32 = arith.shrui %25, %c3_i32_9 {handshake.name = "shrui2"} : i32
    %33 = arith.addi %31, %32 {handshake.name = "addi8"} : i32
    cf.br ^bb6(%25, %28, %27, %33 : i32, i32, i32, i32) {handshake.name = "br1"}
  ^bb6(%34: i32, %35: i32, %36: i32, %37: i32):  // 3 preds: ^bb0, ^bb4, ^bb5
    %c2_i32_10 = arith.constant {handshake.name = "constant24"} 2 : i32
    %c3_i32_11 = arith.constant {handshake.name = "constant25"} 3 : i32
    %c1_i32_12 = arith.constant {handshake.name = "constant26"} 1 : i32
    %38 = arith.shli %35, %c1_i32_12 {handshake.name = "shli0"} : i32
    %39 = arith.shli %34, %c2_i32_10 {handshake.name = "shli1"} : i32
    %40 = arith.xori %38, %39 {handshake.name = "xori3"} : i32
    %41 = arith.shli %37, %c3_i32_11 {handshake.name = "shli2"} : i32
    %42 = arith.xori %40, %41 {handshake.name = "xori4"} : i32
    %43 = arith.xori %42, %36 {handshake.name = "xori5"} : i32
    return {handshake.name = "return0"} %43 : i32
  }
}

