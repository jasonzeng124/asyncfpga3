module {
  func.func @countloop(%arg0: i32 {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "n"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1, ^bb6(%c0_i32 : i32) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c1_i32 = arith.constant {handshake.name = "constant5"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant6"} -1 : i32
    %c0_i32_0 = arith.constant {handshake.name = "constant7"} 0 : i32
    %1 = arith.addi %arg1, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.andi %arg1, %c1_i32 {handshake.name = "andi0"} : i32
    %3 = arith.cmpi ult, %1, %c1_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %3, ^bb5(%c0_i32_0, %c0_i32_0, %c0_i32_0 : i32, i32, i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c-2_i32 = arith.constant {handshake.name = "constant8"} -2 : i32
    %c1_i32_1 = arith.constant {handshake.name = "constant9"} 1 : i32
    %c0_i32_2 = arith.constant {handshake.name = "constant10"} 0 : i32
    %4 = arith.subi %arg1, %2 {handshake.name = "subi0"} : i32
    %5 = arith.addi %4, %c-2_i32 {handshake.name = "addi1"} : i32
    %6 = arith.shrui %5, %c1_i32_1 {handshake.name = "shrui0"} : i32
    %7 = arith.shli %6, %c1_i32_1 {handshake.name = "shli0"} : i32
    %8 = arith.addi %4, %c-2_i32 {handshake.name = "addi2"} : i32
    cf.br ^bb3(%c0_i32_2, %c0_i32_2 : i32, i32) {handshake.name = "br0"}
  ^bb3(%9: i32, %10: i32):  // 2 preds: ^bb2, ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant11"} 2 : i32
    %c1_i32_3 = arith.constant {handshake.name = "constant12"} 1 : i32
    %11 = arith.addi %10, %9 {handshake.name = "addi3"} : i32
    %12 = arith.xori %11, %arg0 {handshake.name = "xori0"} : i32
    %13 = arith.addi %9, %c1_i32_3 {handshake.name = "addi4"} : i32
    %14 = arith.addi %12, %13 {handshake.name = "addi5"} : i32
    %15 = arith.xori %14, %arg0 {handshake.name = "xori1"} : i32
    %16 = arith.addi %9, %c2_i32 {handshake.name = "addi6"} : i32
    %17 = arith.cmpi ne, %9, %8 {handshake.name = "cmpi2"} : i32
    cf.cond_br %17, ^bb3(%16, %15 : i32, i32), ^bb4(%15 : i32) {handshake.name = "cond_br2"}
  ^bb4(%18: i32):  // pred: ^bb3
    %c2_i32_4 = arith.constant {handshake.name = "constant13"} 2 : i32
    %19 = arith.addi %7, %c2_i32_4 {handshake.name = "addi7"} : i32
    cf.br ^bb5(%18, %19, %18 : i32, i32, i32) {handshake.name = "br1"}
  ^bb5(%20: i32, %21: i32, %22: i32):  // 2 preds: ^bb1, ^bb4
    %c0_i32_5 = arith.constant {handshake.name = "constant14"} 0 : i32
    %23 = arith.cmpi ne, %2, %c0_i32_5 {handshake.name = "cmpi3"} : i32
    %24 = arith.addi %22, %21 {handshake.name = "addi8"} : i32
    %25 = arith.xori %24, %arg0 {handshake.name = "xori2"} : i32
    %26 = arith.select %23, %25, %20 {handshake.name = "select0"} : i32
    cf.br ^bb6(%26 : i32) {handshake.name = "br2"}
  ^bb6(%27: i32):  // 2 preds: ^bb0, ^bb5
    return {handshake.name = "return0"} %27 : i32
  }
}

