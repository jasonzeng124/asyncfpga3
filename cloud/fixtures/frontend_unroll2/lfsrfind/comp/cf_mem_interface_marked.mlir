module {
  func.func @lfsrfind(%arg0: i32 {handshake.arg_name = "seed"}, %arg1: i32 {handshake.arg_name = "key"}) -> i32 {
    %c65535_i32 = arith.constant {handshake.name = "constant0"} 65535 : i32
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %0 = arith.andi %arg0, %c65535_i32 {handshake.name = "andi0"} : i32
    %1 = arith.andi %arg1, %c65535_i32 {handshake.name = "andi1"} : i32
    cf.br ^bb1(%c0_i32, %0 : i32, i32) {handshake.name = "br0"}
  ^bb1(%2: i32, %3: i32):  // 2 preds: ^bb0, ^bb3
    %4 = arith.cmpi eq, %3, %1 {handshake.name = "cmpi0"} : i32
    cf.cond_br %4, ^bb4(%2 : i32), ^bb2 {handshake.name = "cond_br0"}
  ^bb2:  // pred: ^bb1
    %c46080_i32 = arith.constant {handshake.name = "constant6"} 46080 : i32
    %c1_i32 = arith.constant {handshake.name = "constant7"} 1 : i32
    %c0_i32_0 = arith.constant {handshake.name = "constant8"} 0 : i32
    %5 = arith.shrui %3, %c1_i32 {handshake.name = "shrui0"} : i32
    %6 = arith.andi %3, %c1_i32 {handshake.name = "andi2"} : i32
    %7 = arith.cmpi eq, %6, %c0_i32_0 {handshake.name = "cmpi1"} : i32
    %8 = arith.select %7, %c0_i32_0, %c46080_i32 {handshake.name = "select0"} : i32
    %9 = arith.xori %5, %8 {handshake.name = "xori0"} : i32
    %10 = arith.addi %2, %c1_i32 {handshake.name = "addi0"} : i32
    %11 = arith.cmpi eq, %9, %1 {handshake.name = "cmpi2"} : i32
    cf.cond_br %11, ^bb4(%10 : i32), ^bb3 {handshake.name = "cond_br1"}
  ^bb3:  // pred: ^bb2
    %c256_i32 = arith.constant {handshake.name = "constant9"} 256 : i32
    %c2_i32 = arith.constant {handshake.name = "constant10"} 2 : i32
    %c46080_i32_1 = arith.constant {handshake.name = "constant11"} 46080 : i32
    %c1_i32_2 = arith.constant {handshake.name = "constant12"} 1 : i32
    %c0_i32_3 = arith.constant {handshake.name = "constant13"} 0 : i32
    %12 = arith.shrui %9, %c1_i32_2 {handshake.name = "shrui1"} : i32
    %13 = arith.andi %9, %c1_i32_2 {handshake.name = "andi3"} : i32
    %14 = arith.cmpi eq, %13, %c0_i32_3 {handshake.name = "cmpi3"} : i32
    %15 = arith.select %14, %c0_i32_3, %c46080_i32_1 {handshake.name = "select1"} : i32
    %16 = arith.xori %12, %15 {handshake.name = "xori1"} : i32
    %17 = arith.addi %2, %c2_i32 {handshake.name = "addi1"} : i32
    %18 = arith.cmpi ult, %17, %c256_i32 {handshake.name = "cmpi4"} : i32
    cf.cond_br %18, ^bb1(%17, %16 : i32, i32), ^bb4(%c256_i32 : i32) {handshake.name = "cond_br2"}
  ^bb4(%19: i32):  // 3 preds: ^bb1, ^bb2, ^bb3
    return {handshake.name = "return0"} %19 : i32
  }
}

