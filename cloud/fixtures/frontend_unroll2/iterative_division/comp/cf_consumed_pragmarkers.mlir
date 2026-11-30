module {
  func.func @iterative_division(%arg0: i32 {handshake.arg_name = "dividend"}, %arg1: i32 {handshake.arg_name = "divisor"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant1"} -1 : i32
    %0 = arith.cmpi eq, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb5(%c-1_i32 : i32), ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c-1_i32_0 = arith.constant {handshake.name = "constant4"} -1 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant5"} 0 : i32
    %1 = arith.cmpi sgt, %arg0, %c-1_i32_0 {handshake.name = "cmpi1"} : i32
    %2 = arith.subi %c0_i32_1, %arg0 {handshake.name = "subi0"} : i32
    %3 = arith.select %1, %arg0, %2 {handshake.name = "select0"} : i32
    %4 = arith.cmpi sgt, %arg1, %c-1_i32_0 {handshake.name = "cmpi2"} : i32
    %5 = arith.subi %c0_i32_1, %arg1 {handshake.name = "subi1"} : i32
    %6 = arith.select %4, %arg1, %5 {handshake.name = "select1"} : i32
    %7 = arith.cmpi slt, %3, %6 {handshake.name = "cmpi3"} : i32
    cf.cond_br %7, ^bb4(%c0_i32_1 : i32), ^bb2(%3, %c0_i32_1 : i32, i32) {handshake.name = "cond_br1"}
  ^bb2(%8: i32, %9: i32):  // 2 preds: ^bb1, ^bb3
    %c1_i32 = arith.constant {handshake.name = "constant6"} 1 : i32
    %10 = arith.subi %8, %6 {handshake.name = "subi2"} : i32
    %11 = arith.addi %9, %c1_i32 {handshake.name = "addi0"} : i32
    %12 = arith.cmpi slt, %10, %6 {handshake.name = "cmpi4"} : i32
    cf.cond_br %12, ^bb4(%11 : i32), ^bb3 {handshake.name = "cond_br2"}
  ^bb3:  // pred: ^bb2
    %c2_i32 = arith.constant {handshake.name = "constant7"} 2 : i32
    %13 = arith.subi %10, %6 {handshake.name = "subi3"} : i32
    %14 = arith.addi %9, %c2_i32 {handshake.name = "addi1"} : i32
    %15 = arith.cmpi slt, %13, %6 {handshake.name = "cmpi5"} : i32
    cf.cond_br %15, ^bb4(%14 : i32), ^bb2(%13, %14 : i32, i32) {handshake.name = "cond_br3"}
  ^bb4(%16: i32):  // 3 preds: ^bb1, ^bb2, ^bb3
    %c0_i32_2 = arith.constant {handshake.name = "constant8"} 0 : i32
    %17 = arith.xori %arg0, %arg1 {handshake.name = "xori0"} : i32
    %18 = arith.cmpi slt, %17, %c0_i32_2 {handshake.name = "cmpi6"} : i32
    %19 = arith.subi %c0_i32_2, %16 {handshake.name = "subi4"} : i32
    %20 = arith.select %18, %19, %16 {handshake.name = "select2"} : i32
    cf.br ^bb5(%20 : i32) {handshake.name = "br0"}
  ^bb5(%21: i32):  // 2 preds: ^bb0, ^bb4
    return {handshake.name = "return0"} %21 : i32
  }
}

