module {
  func.func @xbingcd(%arg0: i64 {handshake.arg_name = "a"}, %arg1: i64 {handshake.arg_name = "b"}) -> i32 {
    %c0_i64 = arith.constant {handshake.name = "constant0"} 0 : i64
    %c1_i64 = arith.constant {handshake.name = "constant1"} 1 : i64
    %0 = arith.cmpi eq, %arg0, %c0_i64 {handshake.name = "cmpi0"} : i64
    cf.cond_br %0, ^bb5(%c1_i64, %c0_i64 : i64, i64), ^bb1(%arg0, %c0_i64, %c1_i64 : i64, i64, i64) {handshake.name = "cond_br0"}
  ^bb1(%1: i64, %2: i64, %3: i64):  // 2 preds: ^bb0, ^bb4
    %c1_i64_0 = arith.constant {handshake.name = "constant3"} 1 : i64
    %c0_i64_1 = arith.constant {handshake.name = "constant4"} 0 : i64
    %4 = arith.andi %3, %c1_i64_0 {handshake.name = "andi0"} : i64
    %5 = arith.cmpi eq, %4, %c0_i64_1 {handshake.name = "cmpi1"} : i64
    cf.cond_br %5, ^bb2, ^bb3 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c1_i64_2 = arith.constant {handshake.name = "constant5"} 1 : i64
    %6 = arith.shrui %3, %c1_i64_2 {handshake.name = "shrui0"} : i64
    %7 = arith.shrui %2, %c1_i64_2 {handshake.name = "shrui1"} : i64
    cf.br ^bb4(%6, %7 : i64, i64) {handshake.name = "br0"}
  ^bb3:  // pred: ^bb1
    %c1_i64_3 = arith.constant {handshake.name = "constant6"} 1 : i64
    %8 = arith.xori %3, %arg1 {handshake.name = "xori0"} : i64
    %9 = arith.shrui %8, %c1_i64_3 {handshake.name = "shrui2"} : i64
    %10 = arith.andi %3, %arg1 {handshake.name = "andi1"} : i64
    %11 = arith.addi %9, %10 {handshake.name = "addi0"} : i64
    %12 = arith.shrui %2, %c1_i64_3 {handshake.name = "shrui3"} : i64
    %13 = arith.addi %12, %arg0 {handshake.name = "addi1"} : i64
    cf.br ^bb4(%11, %13 : i64, i64) {handshake.name = "br1"}
  ^bb4(%14: i64, %15: i64):  // 2 preds: ^bb2, ^bb3
    %c1_i64_4 = arith.constant {handshake.name = "constant7"} 1 : i64
    %c0_i64_5 = arith.constant {handshake.name = "constant8"} 0 : i64
    %16 = arith.shrui %1, %c1_i64_4 {handshake.name = "shrui4"} : i64
    %17 = arith.cmpi eq, %16, %c0_i64_5 {handshake.name = "cmpi2"} : i64
    cf.cond_br %17, ^bb5(%14, %15 : i64, i64), ^bb1(%16, %15, %14 : i64, i64, i64) {handshake.name = "cond_br2"}
  ^bb5(%18: i64, %19: i64):  // 2 preds: ^bb0, ^bb4
    %c32_i64 = arith.constant {handshake.name = "constant9"} 32 : i64
    %20 = arith.xori %18, %19 {handshake.name = "xori1"} : i64
    %21 = arith.shrui %20, %c32_i64 {handshake.name = "shrui5"} : i64
    %22 = arith.xori %19, %21 {handshake.name = "xori2"} : i64
    %23 = arith.xori %22, %18 {handshake.name = "xori3"} : i64
    %24 = arith.trunci %23 {handshake.name = "trunci0"} : i64 to i32
    return {handshake.name = "return0"} %24 : i32
  }
}

