module {
  func.func @gx129(%arg0: i32 {handshake.arg_name = "p"}, %arg1: i32 {handshake.arg_name = "q"}) -> i32 {
    %c2147302921_i32 = arith.constant {handshake.name = "constant0"} 2147302921 : i32
    %c-46339_i32 = arith.constant {handshake.name = "constant1"} -46339 : i32
    %c0_i32 = arith.constant {handshake.name = "constant10"} 0 : i32
    %c-5_i32 = arith.constant {handshake.name = "constant11"} -5 : i32
    %0 = arith.cmpi slt, %arg0, %c2147302921_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb3(%c-46339_i32, %c0_i32, %c-5_i32 : i32, i32, i32), ^bb1(%c-46339_i32 : i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i32):  // 2 preds: ^bb0, ^bb1
    %c2_i32 = arith.constant {handshake.name = "constant9"} 2 : i32
    %c-41_i32 = arith.constant {handshake.name = "constant14"} -41 : i32
    %c46298_i32 = arith.constant {handshake.name = "constant15"} 46298 : i32
    %c28_i32 = arith.constant {handshake.name = "constant16"} 28 : i32
    %c-1640531535_i32 = arith.constant {handshake.name = "constant17"} -1640531535 : i32
    %2 = arith.muli %1, %c-1640531535_i32 {handshake.name = "muli0"} : i32
    %3 = arith.xori %2, %arg1 {handshake.name = "xori0"} : i32
    %4 = arith.shrsi %3, %c28_i32 {handshake.name = "shrsi0"} : i32
    %5 = arith.addi %1, %c46298_i32 {handshake.name = "addi0"} : i32
    %6 = arith.cmpi ult, %5, %c-41_i32 {handshake.name = "cmpi1"} : i32
    %7 = arith.addi %1, %c2_i32 {handshake.name = "addi1"} : i32
    %8 = arith.muli %7, %7 {handshake.name = "muli1"} : i32
    %9 = arith.cmpi sgt, %8, %arg0 {handshake.name = "cmpi2"} : i32
    %10 = arith.cmpi uge, %5, %c-41_i32 {handshake.name = "cmpi3"} : i32
    %11 = arith.andi %10, %9 {handshake.name = "andi0"} : i1
    %12 = arith.ori %6, %11 {handshake.name = "ori0"} : i1
    cf.cond_br %12, ^bb2, ^bb1(%7 : i32) {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c-5_i32_0 = arith.constant {handshake.name = "constant18"} -5 : i32
    %c-46297_i32 = arith.constant {handshake.name = "constant19"} -46297 : i32
    %c-231485_i32 = arith.constant {handshake.name = "constant20"} -231485 : i32
    cf.cond_br %6, ^bb3(%c-46297_i32, %4, %c-231485_i32 : i32, i32, i32), ^bb3(%7, %4, %c-5_i32_0 : i32, i32, i32) {handshake.name = "cond_br2"}
  ^bb3(%13: i32, %14: i32, %15: i32):  // 3 preds: ^bb0, ^bb2, ^bb2
    %c33_i32 = arith.constant {handshake.name = "constant21"} 33 : i32
    %c-1640531527_i32 = arith.constant {handshake.name = "constant22"} -1640531527 : i32
    %16 = arith.xori %arg0, %c-1640531527_i32 {handshake.name = "xori1"} : i32
    %17 = arith.addi %13, %c33_i32 {handshake.name = "addi2"} : i32
    %18 = arith.addi %17, %15 {handshake.name = "addi3"} : i32
    %19 = arith.addi %18, %16 {handshake.name = "addi4"} : i32
    %20 = arith.xori %19, %14 {handshake.name = "xori2"} : i32
    %21 = arith.xori %20, %16 {handshake.name = "xori3"} : i32
    return {handshake.name = "return0"} %21 : i32
  }
}

