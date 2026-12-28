module {
  func.func @usqrt(%arg0: i64 {handshake.arg_name = "x"}) -> i32 {
    %c0_i64 = arith.constant {handshake.name = "constant0"} 0 : i64
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    cf.br ^bb1(%arg0, %c0_i64, %c0_i64, %c0_i32 : i64, i64, i64, i32) {handshake.name = "br0"}
  ^bb1(%0: i64, %1: i64, %2: i64, %3: i32):  // 2 preds: ^bb0, ^bb1
    %c32_i32 = arith.constant {handshake.name = "constant9"} 32 : i32
    %c2_i32 = arith.constant {handshake.name = "constant10"} 2 : i32
    %c1_i64 = arith.constant {handshake.name = "constant11"} 1 : i64
    %c3_i64 = arith.constant {handshake.name = "constant12"} 3 : i64
    %c30_i64 = arith.constant {handshake.name = "constant13"} 30 : i64
    %c2_i64 = arith.constant {handshake.name = "constant14"} 2 : i64
    %4 = arith.shli %2, %c2_i64 {handshake.name = "shli0"} : i64
    %5 = arith.shrui %0, %c30_i64 {handshake.name = "shrui0"} : i64
    %6 = arith.andi %5, %c3_i64 {handshake.name = "andi0"} : i64
    %7 = arith.ori %4, %6 {handshake.name = "ori0"} : i64
    %8 = arith.shli %0, %c2_i64 {handshake.name = "shli1"} : i64
    %9 = arith.shli %1, %c1_i64 {handshake.name = "shli2"} : i64
    %10 = arith.shli %1, %c2_i64 {handshake.name = "shli3"} : i64
    %11 = arith.ori %10, %c1_i64 {handshake.name = "ori1"} : i64
    %12 = arith.cmpi ult, %7, %11 {handshake.name = "cmpi0"} : i64
    %13 = arith.subi %7, %11 {handshake.name = "subi0"} : i64
    %14 = arith.ori %9, %c1_i64 {handshake.name = "ori2"} : i64
    %15 = arith.select %12, %7, %13 {handshake.name = "select0"} : i64
    %16 = arith.select %12, %9, %14 {handshake.name = "select1"} : i64
    %17 = arith.shli %15, %c2_i64 {handshake.name = "shli4"} : i64
    %18 = arith.shrui %8, %c30_i64 {handshake.name = "shrui1"} : i64
    %19 = arith.andi %18, %c3_i64 {handshake.name = "andi1"} : i64
    %20 = arith.ori %17, %19 {handshake.name = "ori3"} : i64
    %21 = arith.shli %8, %c2_i64 {handshake.name = "shli5"} : i64
    %22 = arith.shli %16, %c1_i64 {handshake.name = "shli6"} : i64
    %23 = arith.shli %16, %c2_i64 {handshake.name = "shli7"} : i64
    %24 = arith.ori %23, %c1_i64 {handshake.name = "ori4"} : i64
    %25 = arith.cmpi ult, %20, %24 {handshake.name = "cmpi1"} : i64
    %26 = arith.subi %20, %24 {handshake.name = "subi1"} : i64
    %27 = arith.ori %22, %c1_i64 {handshake.name = "ori5"} : i64
    %28 = arith.select %25, %20, %26 {handshake.name = "select2"} : i64
    %29 = arith.select %25, %22, %27 {handshake.name = "select3"} : i64
    %30 = arith.addi %3, %c2_i32 {handshake.name = "addi0"} : i32
    %31 = arith.cmpi ult, %30, %c32_i32 {handshake.name = "cmpi2"} : i32
    cf.cond_br %31, ^bb1(%21, %29, %28, %30 : i64, i64, i64, i32), ^bb2(%29 : i64) {handshake.name = "cond_br0"}
  ^bb2(%32: i64):  // pred: ^bb1
    %c32_i64 = arith.constant {handshake.name = "constant15"} 32 : i64
    %33 = arith.shrui %32, %c32_i64 {handshake.name = "shrui2"} : i64
    %34 = arith.xori %32, %33 {handshake.name = "xori0"} : i64
    %35 = arith.trunci %34 {handshake.name = "trunci0"} : i64 to i32
    return {handshake.name = "return0"} %35 : i32
  }
}

