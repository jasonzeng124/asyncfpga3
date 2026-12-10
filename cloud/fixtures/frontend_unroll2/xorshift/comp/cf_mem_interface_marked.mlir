module {
  func.func @xorshift(%arg0: i32 {handshake.arg_name = "seed"}, %arg1: i32 {handshake.arg_name = "rounds"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1, ^bb6(%arg0 : i32) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c1_i32 = arith.constant {handshake.name = "constant7"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant8"} -1 : i32
    %c0_i32_0 = arith.constant {handshake.name = "constant9"} 0 : i32
    %1 = arith.addi %arg1, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.andi %arg1, %c1_i32 {handshake.name = "andi0"} : i32
    %3 = arith.cmpi ult, %1, %c1_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %3, ^bb4(%c0_i32_0, %arg0 : i32, i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c0_i32_1 = arith.constant {handshake.name = "constant10"} 0 : i32
    %4 = arith.subi %arg1, %2 {handshake.name = "subi0"} : i32
    cf.br ^bb3(%c0_i32_1, %arg0 : i32, i32) {handshake.name = "br0"}
  ^bb3(%5: i32, %6: i32):  // 2 preds: ^bb2, ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant11"} 2 : i32
    %c5_i32 = arith.constant {handshake.name = "constant12"} 5 : i32
    %c17_i32 = arith.constant {handshake.name = "constant13"} 17 : i32
    %c13_i32 = arith.constant {handshake.name = "constant14"} 13 : i32
    %7 = arith.shli %6, %c13_i32 {handshake.name = "shli0"} : i32
    %8 = arith.xori %6, %7 {handshake.name = "xori0"} : i32
    %9 = arith.shrui %8, %c17_i32 {handshake.name = "shrui0"} : i32
    %10 = arith.xori %8, %9 {handshake.name = "xori1"} : i32
    %11 = arith.shli %10, %c5_i32 {handshake.name = "shli1"} : i32
    %12 = arith.xori %10, %11 {handshake.name = "xori2"} : i32
    %13 = arith.shli %12, %c13_i32 {handshake.name = "shli2"} : i32
    %14 = arith.xori %12, %13 {handshake.name = "xori3"} : i32
    %15 = arith.shrui %14, %c17_i32 {handshake.name = "shrui1"} : i32
    %16 = arith.xori %14, %15 {handshake.name = "xori4"} : i32
    %17 = arith.shli %16, %c5_i32 {handshake.name = "shli3"} : i32
    %18 = arith.xori %16, %17 {handshake.name = "xori5"} : i32
    %19 = arith.addi %5, %c2_i32 {handshake.name = "addi1"} : i32
    %20 = arith.cmpi ne, %19, %4 {handshake.name = "cmpi2"} : i32
    cf.cond_br %20, ^bb3(%19, %18 : i32, i32), ^bb4(%18, %18 : i32, i32) {handshake.name = "cond_br2"}
  ^bb4(%21: i32, %22: i32):  // 2 preds: ^bb1, ^bb3
    %c0_i32_2 = arith.constant {handshake.name = "constant15"} 0 : i32
    %23 = arith.cmpi ne, %2, %c0_i32_2 {handshake.name = "cmpi3"} : i32
    cf.cond_br %23, ^bb5, ^bb6(%21 : i32) {handshake.name = "cond_br3"}
  ^bb5:  // pred: ^bb4
    %c5_i32_3 = arith.constant {handshake.name = "constant16"} 5 : i32
    %c17_i32_4 = arith.constant {handshake.name = "constant17"} 17 : i32
    %c13_i32_5 = arith.constant {handshake.name = "constant18"} 13 : i32
    %24 = arith.shli %22, %c13_i32_5 {handshake.name = "shli4"} : i32
    %25 = arith.xori %22, %24 {handshake.name = "xori6"} : i32
    %26 = arith.shrui %25, %c17_i32_4 {handshake.name = "shrui2"} : i32
    %27 = arith.xori %25, %26 {handshake.name = "xori7"} : i32
    %28 = arith.shli %27, %c5_i32_3 {handshake.name = "shli5"} : i32
    %29 = arith.xori %27, %28 {handshake.name = "xori8"} : i32
    cf.br ^bb6(%29 : i32) {handshake.name = "br1"}
  ^bb6(%30: i32):  // 3 preds: ^bb0, ^bb4, ^bb5
    return {handshake.name = "return0"} %30 : i32
  }
}

