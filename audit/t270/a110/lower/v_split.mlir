module {
  func.func @gy7(%arg0: i32 {handshake.arg_name = "p"}, %arg1: i32 {handshake.arg_name = "q"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c-2147483648_i32 = arith.constant {handshake.name = "constant1"} -2147483648 : i32
    %c-5_i32 = arith.constant {handshake.name = "constant10"} -5 : i32
    %0 = arith.cmpi eq, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb3(%c-2147483648_i32, %c0_i32, %c-5_i32 : i32, i32, i32), ^bb1(%c-2147483648_i32 : i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i32):  // 2 preds: ^bb0, ^bb1
    %c254_i32 = arith.constant {handshake.name = "constant9"} 254 : i32
    %c2_i32 = arith.constant {handshake.name = "constant13"} 2 : i32
    %c-2147483608_i32 = arith.constant {handshake.name = "constant14"} -2147483608 : i32
    %c28_i32 = arith.constant {handshake.name = "constant15"} 28 : i32
    %c-1640531535_i32 = arith.constant {handshake.name = "constant16"} -1640531535 : i32
    %2 = arith.muli %1, %c-1640531535_i32 {handshake.name = "muli0"} : i32
    %3 = arith.xori %2, %arg1 {handshake.name = "xori0"} : i32
    %4 = arith.shrsi %3, %c28_i32 {handshake.name = "shrsi0"} : i32
    %5 = arith.cmpi sgt, %1, %c-2147483608_i32 {handshake.name = "cmpi1"} : i32
    %6 = arith.addi %1, %c2_i32 {handshake.name = "addi0"} : i32
    %7 = arith.andi %6, %c254_i32 {handshake.name = "andi0"} : i32
    %8 = arith.cmpi eq, %7, %arg1 {handshake.name = "cmpi2"} : i32
    %9 = arith.cmpi sle, %1, %c-2147483608_i32 {handshake.name = "cmpi3"} : i32
    %10 = arith.andi %9, %8 {handshake.name = "andi1"} : i1
    %11 = arith.ori %5, %10 {handshake.name = "ori0"} : i1
    cf.cond_br %11, ^bb2, ^bb1(%6 : i32) {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c-5_i32_0 = arith.constant {handshake.name = "constant17"} -5 : i32
    %c-2147483606_i32 = arith.constant {handshake.name = "constant18"} -2147483606 : i32
    %c-2147483438_i32 = arith.constant {handshake.name = "constant19"} -2147483438 : i32
    cf.cond_br %5, ^bb3(%c-2147483606_i32, %4, %c-2147483438_i32 : i32, i32, i32), ^bb4 {handshake.name = "cond_br2"}
  ^bb4:
    cf.br ^bb3(%6, %4, %c-5_i32_0 : i32, i32, i32) {handshake.name = "br9"}
  ^bb3(%12: i32, %13: i32, %14: i32):  // 3 preds: ^bb0, ^bb2, ^bb2
    %c33_i32 = arith.constant {handshake.name = "constant20"} 33 : i32
    %c-1640531527_i32 = arith.constant {handshake.name = "constant21"} -1640531527 : i32
    %15 = arith.xori %arg0, %c-1640531527_i32 {handshake.name = "xori1"} : i32
    %16 = arith.addi %12, %c33_i32 {handshake.name = "addi1"} : i32
    %17 = arith.addi %16, %14 {handshake.name = "addi2"} : i32
    %18 = arith.addi %17, %15 {handshake.name = "addi3"} : i32
    %19 = arith.xori %18, %13 {handshake.name = "xori2"} : i32
    %20 = arith.xori %19, %15 {handshake.name = "xori3"} : i32
    return {handshake.name = "return0"} %20 : i32
  }
}

