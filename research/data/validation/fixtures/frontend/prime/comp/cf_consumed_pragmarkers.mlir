module {
  func.func @prime(%arg0: i32 {handshake.arg_name = "n"}) -> i8 {
    %c1_i32 = arith.constant {handshake.name = "constant0"} 1 : i32
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %0 = arith.andi %arg0, %c1_i32 {handshake.name = "andi0"} : i32
    %1 = arith.cmpi eq, %0, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %1, ^bb2, ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c3_i32 = arith.constant {handshake.name = "constant6"} 3 : i32
    %c9_i32 = arith.constant {handshake.name = "constant7"} 9 : i32
    %2 = arith.cmpi ult, %arg0, %c9_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %2, ^bb5, ^bb4(%c3_i32 : i32) {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb0
    %c2_i32 = arith.constant {handshake.name = "constant8"} 2 : i32
    %3 = arith.cmpi eq, %arg0, %c2_i32 {handshake.name = "cmpi2"} : i32
    cf.br ^bb6(%3 : i1) {handshake.name = "br0"}
  ^bb3:  // pred: ^bb4
    %4 = arith.muli %11, %11 {handshake.name = "muli0"} : i32
    %5 = arith.cmpi ugt, %4, %arg0 {handshake.name = "cmpi3"} : i32
    cf.cond_br %5, ^bb5, ^bb4(%11 : i32) {handshake.name = "cond_br2"}
  ^bb4(%6: i32):  // 2 preds: ^bb1, ^bb3
    %false = arith.constant {handshake.name = "constant9"} false
    %c2_i32_0 = arith.constant {handshake.name = "constant10"} 2 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant11"} 0 : i32
    %7 = arith.divui %arg0, %6 {handshake.name = "divui0"} : i32
    %8 = arith.muli %7, %6 {handshake.name = "muli1"} : i32
    %9 = arith.subi %arg0, %8 {handshake.name = "subi0"} : i32
    %10 = arith.cmpi eq, %9, %c0_i32_1 {handshake.name = "cmpi4"} : i32
    %11 = arith.addi %6, %c2_i32_0 {handshake.name = "addi0"} : i32
    cf.cond_br %10, ^bb6(%false : i1), ^bb3 {handshake.name = "cond_br3"}
  ^bb5:  // 2 preds: ^bb1, ^bb3
    %c1_i32_2 = arith.constant {handshake.name = "constant12"} 1 : i32
    %12 = arith.cmpi ugt, %arg0, %c1_i32_2 {handshake.name = "cmpi5"} : i32
    cf.br ^bb6(%12 : i1) {handshake.name = "br1"}
  ^bb6(%13: i1):  // 3 preds: ^bb2, ^bb4, ^bb5
    %14 = arith.extui %13 {handshake.name = "extui0"} : i1 to i8
    return {handshake.name = "return0"} %14 : i8
  }
}

