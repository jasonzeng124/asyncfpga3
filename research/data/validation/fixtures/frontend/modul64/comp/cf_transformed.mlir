module {
  func.func @modul64(%arg0: i64 {handshake.arg_name = "x"}, %arg1: i64 {handshake.arg_name = "y"}, %arg2: i64 {handshake.arg_name = "z"}) -> i32 {
    %c1_i64 = arith.constant {handshake.name = "constant0"} 1 : i64
    cf.br ^bb1(%arg0, %arg1, %c1_i64 : i64, i64, i64) {handshake.name = "br0"}
  ^bb1(%0: i64, %1: i64, %2: i64):  // 2 preds: ^bb0, ^bb1
    %c65_i64 = arith.constant {handshake.name = "constant6"} 65 : i64
    %c63_i64 = arith.constant {handshake.name = "constant7"} 63 : i64
    %c1_i64_0 = arith.constant {handshake.name = "constant8"} 1 : i64
    %c64_i128 = arith.constant {handshake.name = "constant9"} 64 : i128
    %c1_i128 = arith.constant {handshake.name = "constant10"} 1 : i128
    %3 = arith.shrsi %0, %c63_i64 {handshake.name = "shrsi0"} : i64
    %4 = arith.extui %0 {handshake.name = "extui0"} : i64 to i128
    %5 = arith.extui %1 {handshake.name = "extui1"} : i64 to i128
    %6 = arith.shli %4, %c64_i128 {handshake.name = "shli0"} : i128
    %7 = arith.ori %6, %5 {handshake.name = "ori0"} : i128
    %8 = arith.shli %7, %c1_i128 {handshake.name = "shli1"} : i128
    %9 = arith.shrui %8, %c64_i128 {handshake.name = "shrui0"} : i128
    %10 = arith.trunci %9 {handshake.name = "trunci0"} : i128 to i64
    %11 = arith.shli %1, %c1_i64_0 {handshake.name = "shli2"} : i64
    %12 = arith.ori %10, %3 {handshake.name = "ori1"} : i64
    %13 = arith.cmpi ult, %12, %arg2 {handshake.name = "cmpi0"} : i64
    %14 = arith.subi %10, %arg2 {handshake.name = "subi0"} : i64
    %15 = arith.ori %11, %c1_i64_0 {handshake.name = "ori2"} : i64
    %16 = arith.select %13, %11, %15 {handshake.name = "select0"} : i64
    %17 = arith.select %13, %10, %14 {handshake.name = "select1"} : i64
    %18 = arith.addi %2, %c1_i64_0 {handshake.name = "addi0"} : i64
    %19 = arith.cmpi ult, %18, %c65_i64 {handshake.name = "cmpi1"} : i64
    cf.cond_br %19, ^bb1(%17, %16, %18 : i64, i64, i64), ^bb2(%17 : i64) {handshake.name = "cond_br0"}
  ^bb2(%20: i64):  // pred: ^bb1
    %c32_i64 = arith.constant {handshake.name = "constant11"} 32 : i64
    %21 = arith.shrui %20, %c32_i64 {handshake.name = "shrui1"} : i64
    %22 = arith.xori %20, %21 {handshake.name = "xori0"} : i64
    %23 = arith.trunci %22 {handshake.name = "trunci1"} : i64 to i32
    return {handshake.name = "return0"} %23 : i32
  }
}

