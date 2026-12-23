module {
  func.func @gv1(%arg0: i32 {handshake.arg_name = "p"}, %arg1: i32 {handshake.arg_name = "q"}) -> i32 {
    %c-2147483648_i32 = arith.constant {handshake.name = "constant0"} -2147483648 : i32
    %c0_i32 = arith.constant {handshake.name = "constant8"} 0 : i32
    %c-5_i32 = arith.constant {handshake.name = "constant9"} -5 : i32
    %0 = arith.cmpi sgt, %arg1, %c-2147483648_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1(%c-2147483648_i32 : i32), ^bb3(%c-2147483648_i32, %c0_i32, %c-5_i32 : i32, i32, i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i32):  // 2 preds: ^bb0, ^bb1
    %c2_i32 = arith.constant {handshake.name = "constant7"} 2 : i32
    %c-2147483608_i32 = arith.constant {handshake.name = "constant12"} -2147483608 : i32
    %c28_i32 = arith.constant {handshake.name = "constant13"} 28 : i32
    %c-1640531535_i32 = arith.constant {handshake.name = "constant14"} -1640531535 : i32
    %2 = arith.muli %1, %c-1640531535_i32 {handshake.name = "muli0"} : i32
    %3 = arith.xori %2, %arg1 {handshake.name = "xori0"} : i32
    %4 = arith.shrsi %3, %c28_i32 {handshake.name = "shrsi0"} : i32
    %5 = arith.cmpi sgt, %1, %c-2147483608_i32 {handshake.name = "cmpi1"} : i32
    %6 = arith.addi %1, %c2_i32 {handshake.name = "addi0"} : i32
    %7 = arith.cmpi slt, %6, %arg1 {handshake.name = "cmpi2"} : i32
    %8 = arith.cmpi sle, %1, %c-2147483608_i32 {handshake.name = "cmpi3"} : i32
    %9 = arith.andi %8, %7 {handshake.name = "andi0"} : i1
    cf.cond_br %9, ^bb1(%6 : i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c-5_i32_0 = arith.constant {handshake.name = "constant15"} -5 : i32
    %c-2147483606_i32 = arith.constant {handshake.name = "constant16"} -2147483606 : i32
    %c-2147483438_i32 = arith.constant {handshake.name = "constant17"} -2147483438 : i32
    cf.cond_br %5, ^bb3(%c-2147483606_i32, %4, %c-2147483438_i32 : i32, i32, i32), ^bb3(%6, %4, %c-5_i32_0 : i32, i32, i32) {handshake.name = "cond_br2"}
  ^bb3(%10: i32, %11: i32, %12: i32):  // 3 preds: ^bb0, ^bb2, ^bb2
    %c33_i32 = arith.constant {handshake.name = "constant18"} 33 : i32
    %c-1640531527_i32 = arith.constant {handshake.name = "constant19"} -1640531527 : i32
    %13 = arith.xori %arg0, %c-1640531527_i32 {handshake.name = "xori1"} : i32
    %14 = arith.addi %10, %c33_i32 {handshake.name = "addi1"} : i32
    %15 = arith.addi %14, %12 {handshake.name = "addi2"} : i32
    %16 = arith.addi %15, %13 {handshake.name = "addi3"} : i32
    %17 = arith.xori %16, %11 {handshake.name = "xori2"} : i32
    %18 = arith.xori %17, %13 {handshake.name = "xori3"} : i32
    return {handshake.name = "return0"} %18 : i32
  }
}

