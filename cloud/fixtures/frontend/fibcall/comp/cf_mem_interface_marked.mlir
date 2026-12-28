module {
  func.func @fibcall(%arg0: i32 {handshake.arg_name = "n"}) -> i32 {
    %c2_i32 = arith.constant {handshake.name = "constant0"} 2 : i32
    %c1_i32 = arith.constant {handshake.name = "constant3"} 1 : i32
    %0 = arith.cmpi slt, %arg0, %c2_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb5(%c1_i32 : i32), ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c0_i32 = arith.constant {handshake.name = "constant5"} 0 : i32
    %c1_i32_0 = arith.constant {handshake.name = "constant6"} 1 : i32
    %c-2_i32 = arith.constant {handshake.name = "constant7"} -2 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant8"} -1 : i32
    %1 = arith.addi %arg0, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.addi %arg0, %c-2_i32 {handshake.name = "addi1"} : i32
    %3 = arith.andi %1, %c1_i32_0 {handshake.name = "andi0"} : i32
    %4 = arith.cmpi ult, %2, %c1_i32_0 {handshake.name = "cmpi1"} : i32
    cf.cond_br %4, ^bb4(%c0_i32, %c0_i32, %c1_i32_0 : i32, i32, i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c0_i32_1 = arith.constant {handshake.name = "constant9"} 0 : i32
    %c1_i32_2 = arith.constant {handshake.name = "constant10"} 1 : i32
    %5 = arith.subi %1, %3 {handshake.name = "subi0"} : i32
    cf.br ^bb3(%c0_i32_1, %c1_i32_2, %c0_i32_1 : i32, i32, i32) {handshake.name = "br0"}
  ^bb3(%6: i32, %7: i32, %8: i32):  // 2 preds: ^bb2, ^bb3
    %c2_i32_3 = arith.constant {handshake.name = "constant11"} 2 : i32
    %9 = arith.addi %7, %6 {handshake.name = "addi2"} : i32
    %10 = arith.addi %9, %7 {handshake.name = "addi3"} : i32
    %11 = arith.addi %8, %c2_i32_3 {handshake.name = "addi4"} : i32
    %12 = arith.cmpi eq, %11, %5 {handshake.name = "cmpi2"} : i32
    cf.cond_br %12, ^bb4(%10, %9, %10 : i32, i32, i32), ^bb3(%9, %10, %11 : i32, i32, i32) {handshake.name = "cond_br2"}
  ^bb4(%13: i32, %14: i32, %15: i32):  // 2 preds: ^bb1, ^bb3
    %c0_i32_4 = arith.constant {handshake.name = "constant12"} 0 : i32
    %16 = arith.cmpi ne, %3, %c0_i32_4 {handshake.name = "cmpi3"} : i32
    %17 = arith.addi %15, %14 {handshake.name = "addi5"} : i32
    %18 = arith.select %16, %17, %13 {handshake.name = "select0"} : i32
    cf.br ^bb5(%18 : i32) {handshake.name = "br1"}
  ^bb5(%19: i32):  // 2 preds: ^bb0, ^bb4
    return {handshake.name = "return0"} %19 : i32
  }
}

