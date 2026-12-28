module {
  func.func @collatz(%arg0: i32 {handshake.arg_name = "n"}) -> i32 {
    %c1_i32 = arith.constant {handshake.name = "constant0"} 1 : i32
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %0 = arith.cmpi eq, %arg0, %c1_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb5(%c0_i32 : i32), ^bb1(%arg0, %c0_i32 : i32, i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb4
    %c0_i32_0 = arith.constant {handshake.name = "constant3"} 0 : i32
    %c1_i32_1 = arith.constant {handshake.name = "constant4"} 1 : i32
    %3 = arith.andi %1, %c1_i32_1 {handshake.name = "andi0"} : i32
    %4 = arith.cmpi eq, %3, %c0_i32_0 {handshake.name = "cmpi1"} : i32
    cf.cond_br %4, ^bb2, ^bb3 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c1_i32_2 = arith.constant {handshake.name = "constant5"} 1 : i32
    %5 = arith.shrsi %1, %c1_i32_2 {handshake.name = "shrsi0"} : i32
    cf.br ^bb4(%5 : i32) {handshake.name = "br0"}
  ^bb3:  // pred: ^bb1
    %c1_i32_3 = arith.constant {handshake.name = "constant6"} 1 : i32
    %6 = arith.shli %1, %c1_i32_3 {handshake.name = "shli0"} : i32
    %7 = arith.addi %1, %6 {handshake.name = "addi2"} : i32
    %8 = arith.addi %7, %c1_i32_3 {handshake.name = "addi0"} : i32
    cf.br ^bb4(%8 : i32) {handshake.name = "br1"}
  ^bb4(%9: i32):  // 2 preds: ^bb2, ^bb3
    %c1_i32_4 = arith.constant {handshake.name = "constant7"} 1 : i32
    %10 = arith.addi %2, %c1_i32_4 {handshake.name = "addi1"} : i32
    %11 = arith.cmpi eq, %9, %c1_i32_4 {handshake.name = "cmpi2"} : i32
    cf.cond_br %11, ^bb5(%10 : i32), ^bb1(%9, %10 : i32, i32) {handshake.name = "cond_br2"}
  ^bb5(%12: i32):  // 2 preds: ^bb0, ^bb4
    return {handshake.name = "return0"} %12 : i32
  }
}

