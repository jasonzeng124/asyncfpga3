module {
  func.func @lfsrfind(%arg0: i32 {handshake.arg_name = "seed"}, %arg1: i32 {handshake.arg_name = "key"}) -> i32 {
    %c65535_i32 = arith.constant {handshake.name = "constant0"} 65535 : i32
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %0 = arith.andi %arg0, %c65535_i32 {handshake.name = "andi0"} : i32
    %1 = arith.andi %arg1, %c65535_i32 {handshake.name = "andi1"} : i32
    cf.br ^bb1(%c0_i32, %0 : i32, i32) {handshake.name = "br0"}
  ^bb1(%2: i32, %3: i32):  // 2 preds: ^bb0, ^bb1
    %c256_i32 = arith.constant {handshake.name = "constant6"} 256 : i32
    %c2_i32 = arith.constant {handshake.name = "constant7"} 2 : i32
    %c46080_i32 = arith.constant {handshake.name = "constant8"} 46080 : i32
    %c1_i32 = arith.constant {handshake.name = "constant9"} 1 : i32
    %c0_i32_0 = arith.constant {handshake.name = "constant10"} 0 : i32
    %4 = arith.cmpi eq, %3, %1 {handshake.name = "cmpi0"} : i32
    %5 = arith.shrui %3, %c1_i32 {handshake.name = "shrui0"} : i32
    %6 = arith.andi %3, %c1_i32 {handshake.name = "andi2"} : i32
    %7 = arith.cmpi eq, %6, %c0_i32_0 {handshake.name = "cmpi1"} : i32
    %8 = arith.select %7, %c0_i32_0, %c46080_i32 {handshake.name = "select0"} : i32
    %9 = arith.xori %5, %8 {handshake.name = "xori0"} : i32
    %10 = arith.addi %2, %c1_i32 {handshake.name = "addi0"} : i32
    %11 = arith.cmpi eq, %9, %1 {handshake.name = "cmpi2"} : i32
    %12 = arith.shrui %9, %c1_i32 {handshake.name = "shrui1"} : i32
    %13 = arith.andi %9, %c1_i32 {handshake.name = "andi3"} : i32
    %14 = arith.cmpi eq, %13, %c0_i32_0 {handshake.name = "cmpi3"} : i32
    %15 = arith.select %14, %c0_i32_0, %c46080_i32 {handshake.name = "select1"} : i32
    %16 = arith.xori %12, %15 {handshake.name = "xori1"} : i32
    %17 = arith.addi %2, %c2_i32 {handshake.name = "addi1"} : i32
    %18 = arith.cmpi uge, %17, %c256_i32 {handshake.name = "cmpi4"} : i32
    %19 = arith.ori %4, %11 {handshake.name = "ori0"} : i1
    %20 = arith.ori %19, %18 {handshake.name = "ori1"} : i1
    %21 = arith.select %11, %10, %c256_i32 {handshake.name = "select2"} : i32
    %22 = arith.select %4, %2, %21 {handshake.name = "select3"} : i32
    cf.cond_br %20, ^bb2(%22 : i32), ^bb1(%17, %16 : i32, i32) {handshake.name = "cond_br0"}
  ^bb2(%23: i32):  // pred: ^bb1
    return {handshake.name = "return0"} %23 : i32
  }
}

