module {
  func.func @collatz64(%arg0: i64 {handshake.arg_name = "n"}) -> i32 {
    %c1_i64 = arith.constant {handshake.name = "constant0"} 1 : i64
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %0 = arith.cmpi eq, %arg0, %c1_i64 {handshake.name = "cmpi0"} : i64
    cf.cond_br %0, ^bb3(%c0_i32 : i32), ^bb1(%arg0, %c0_i32 : i64, i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i64, %2: i32):  // 2 preds: ^bb0, ^bb2
    %c1_i32 = arith.constant {handshake.name = "constant6"} 1 : i32
    %c0_i64 = arith.constant {handshake.name = "constant7"} 0 : i64
    %c1_i64_0 = arith.constant {handshake.name = "constant8"} 1 : i64
    %3 = arith.andi %1, %c1_i64_0 {handshake.name = "andi0"} : i64
    %4 = arith.cmpi eq, %3, %c0_i64 {handshake.name = "cmpi1"} : i64
    %5 = arith.shrsi %1, %c1_i64_0 {handshake.name = "shrsi0"} : i64
    %6 = arith.shli %1, %c1_i64_0 {handshake.name = "shli0"} : i64
    %7 = arith.addi %1, %6 {handshake.name = "addi4"} : i64
    %8 = arith.addi %7, %c1_i64_0 {handshake.name = "addi0"} : i64
    %9 = arith.select %4, %5, %8 {handshake.name = "select0"} : i64
    %10 = arith.addi %2, %c1_i32 {handshake.name = "addi1"} : i32
    %11 = arith.cmpi eq, %9, %c1_i64_0 {handshake.name = "cmpi2"} : i64
    cf.cond_br %11, ^bb3(%10 : i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c2_i32 = arith.constant {handshake.name = "constant9"} 2 : i32
    %c0_i64_1 = arith.constant {handshake.name = "constant10"} 0 : i64
    %c1_i64_2 = arith.constant {handshake.name = "constant11"} 1 : i64
    %12 = arith.andi %9, %c1_i64_2 {handshake.name = "andi1"} : i64
    %13 = arith.cmpi eq, %12, %c0_i64_1 {handshake.name = "cmpi3"} : i64
    %14 = arith.shrsi %9, %c1_i64_2 {handshake.name = "shrsi1"} : i64
    %15 = arith.shli %9, %c1_i64_2 {handshake.name = "shli1"} : i64
    %16 = arith.addi %9, %15 {handshake.name = "addi5"} : i64
    %17 = arith.addi %16, %c1_i64_2 {handshake.name = "addi2"} : i64
    %18 = arith.select %13, %14, %17 {handshake.name = "select1"} : i64
    %19 = arith.addi %2, %c2_i32 {handshake.name = "addi3"} : i32
    %20 = arith.cmpi eq, %18, %c1_i64_2 {handshake.name = "cmpi4"} : i64
    cf.cond_br %20, ^bb3(%19 : i32), ^bb1(%18, %19 : i64, i32) {handshake.name = "cond_br2"}
  ^bb3(%21: i32):  // 3 preds: ^bb0, ^bb1, ^bb2
    return {handshake.name = "return0"} %21 : i32
  }
}

