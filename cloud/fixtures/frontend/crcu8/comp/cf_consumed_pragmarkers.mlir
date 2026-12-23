module {
  func.func @crcu8(%arg0: i8 {handshake.arg_name = "newval"}, %arg1: i16 {handshake.arg_name = "crc"}) -> i16 {
    %c0_i8 = arith.constant {handshake.name = "constant0"} 0 : i8
    cf.br ^bb1(%arg0, %arg1, %c0_i8 : i8, i16, i8) {handshake.name = "br0"}
  ^bb1(%0: i8, %1: i16, %2: i8):  // 2 preds: ^bb0, ^bb1
    %c8_i8 = arith.constant {handshake.name = "constant7"} 8 : i8
    %c2_i8 = arith.constant {handshake.name = "constant8"} 2 : i8
    %c-32768_i16 = arith.constant {handshake.name = "constant9"} -32768 : i16
    %c1_i16 = arith.constant {handshake.name = "constant10"} 1 : i16
    %c16386_i16 = arith.constant {handshake.name = "constant11"} 16386 : i16
    %c1_i8 = arith.constant {handshake.name = "constant12"} 1 : i8
    %c0_i8_0 = arith.constant {handshake.name = "constant13"} 0 : i8
    %3 = arith.trunci %1 {handshake.name = "trunci0"} : i16 to i8
    %4 = arith.xori %0, %3 {handshake.name = "xori0"} : i8
    %5 = arith.andi %4, %c1_i8 {handshake.name = "andi0"} : i8
    %6 = arith.shrui %0, %c1_i8 {handshake.name = "shrui0"} : i8
    %7 = arith.cmpi eq, %5, %c0_i8_0 {handshake.name = "cmpi0"} : i8
    %8 = arith.xori %1, %c16386_i16 {handshake.name = "xori1"} : i16
    %9 = arith.select %7, %1, %8 {handshake.name = "select0"} : i16
    %10 = arith.shrui %9, %c1_i16 {handshake.name = "shrui1"} : i16
    %11 = arith.ori %10, %c-32768_i16 {handshake.name = "ori0"} : i16
    %12 = arith.select %7, %10, %11 {handshake.name = "select1"} : i16
    %13 = arith.trunci %12 {handshake.name = "trunci1"} : i16 to i8
    %14 = arith.xori %6, %13 {handshake.name = "xori2"} : i8
    %15 = arith.andi %14, %c1_i8 {handshake.name = "andi1"} : i8
    %16 = arith.shrui %6, %c1_i8 {handshake.name = "shrui2"} : i8
    %17 = arith.cmpi eq, %15, %c0_i8_0 {handshake.name = "cmpi1"} : i8
    %18 = arith.xori %12, %c16386_i16 {handshake.name = "xori3"} : i16
    %19 = arith.select %17, %12, %18 {handshake.name = "select2"} : i16
    %20 = arith.shrui %19, %c1_i16 {handshake.name = "shrui3"} : i16
    %21 = arith.ori %20, %c-32768_i16 {handshake.name = "ori1"} : i16
    %22 = arith.select %17, %20, %21 {handshake.name = "select3"} : i16
    %23 = arith.addi %2, %c2_i8 {handshake.name = "addi0"} : i8
    %24 = arith.cmpi ult, %23, %c8_i8 {handshake.name = "cmpi2"} : i8
    cf.cond_br %24, ^bb1(%16, %22, %23 : i8, i16, i8), ^bb2(%22 : i16) {handshake.name = "cond_br0"}
  ^bb2(%25: i16):  // pred: ^bb1
    return {handshake.name = "return0"} %25 : i16
  }
}

