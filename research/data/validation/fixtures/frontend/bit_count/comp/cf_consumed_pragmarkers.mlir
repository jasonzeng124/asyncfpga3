module {
  func.func @bit_count(%arg0: i64 {handshake.arg_name = "x"}) -> i32 {
    %c0_i64 = arith.constant {handshake.name = "constant0"} 0 : i64
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %0 = arith.cmpi eq, %arg0, %c0_i64 {handshake.name = "cmpi0"} : i64
    cf.cond_br %0, ^bb2(%c0_i32 : i32), ^bb1(%c0_i32, %arg0 : i32, i64) {handshake.name = "cond_br0"}
  ^bb1(%1: i32, %2: i64):  // 2 preds: ^bb0, ^bb1
    %true = arith.constant {handshake.name = "constant8"} true
    %c-1_i64 = arith.constant {handshake.name = "constant9"} -1 : i64
    %c1_i32 = arith.constant {handshake.name = "constant10"} 1 : i32
    %c0_i64_0 = arith.constant {handshake.name = "constant11"} 0 : i64
    %c2_i32 = arith.constant {handshake.name = "constant12"} 2 : i32
    %c3_i32 = arith.constant {handshake.name = "constant13"} 3 : i32
    %c4_i32 = arith.constant {handshake.name = "constant14"} 4 : i32
    %3 = arith.addi %1, %c1_i32 {handshake.name = "addi0"} : i32
    %4 = arith.addi %2, %c-1_i64 {handshake.name = "addi1"} : i64
    %5 = arith.andi %2, %4 {handshake.name = "andi0"} : i64
    %6 = arith.cmpi eq, %5, %c0_i64_0 {handshake.name = "cmpi1"} : i64
    %7 = arith.addi %1, %c2_i32 {handshake.name = "addi2"} : i32
    %8 = arith.addi %5, %c-1_i64 {handshake.name = "addi3"} : i64
    %9 = arith.andi %5, %8 {handshake.name = "andi1"} : i64
    %10 = arith.cmpi eq, %9, %c0_i64_0 {handshake.name = "cmpi2"} : i64
    %11 = arith.select %6, %3, %7 {handshake.name = "select0"} : i32
    %12 = arith.select %6, %5, %9 {handshake.name = "select1"} : i64
    %13 = arith.cmpi ne, %5, %c0_i64_0 {handshake.name = "cmpi5"} : i64
    %14 = arith.andi %13, %10 {handshake.name = "andi4"} : i1
    %15 = arith.ori %6, %14 {handshake.name = "ori0"} : i1
    %16 = arith.addi %1, %c3_i32 {handshake.name = "addi4"} : i32
    %17 = arith.addi %9, %c-1_i64 {handshake.name = "addi5"} : i64
    %18 = arith.andi %9, %17 {handshake.name = "andi2"} : i64
    %19 = arith.cmpi eq, %18, %c0_i64_0 {handshake.name = "cmpi3"} : i64
    %20 = arith.select %15, %11, %16 {handshake.name = "select3"} : i32
    %21 = arith.select %15, %12, %18 {handshake.name = "select4"} : i64
    %22 = arith.xori %15, %true {handshake.name = "xori0"} : i1
    %23 = arith.andi %22, %19 {handshake.name = "andi5"} : i1
    %24 = arith.ori %15, %23 {handshake.name = "ori1"} : i1
    %25 = arith.addi %1, %c4_i32 {handshake.name = "addi6"} : i32
    %26 = arith.addi %18, %c-1_i64 {handshake.name = "addi7"} : i64
    %27 = arith.andi %18, %26 {handshake.name = "andi3"} : i64
    %28 = arith.cmpi eq, %27, %c0_i64_0 {handshake.name = "cmpi4"} : i64
    %29 = arith.select %24, %20, %25 {handshake.name = "select6"} : i32
    %30 = arith.select %24, %21, %27 {handshake.name = "select7"} : i64
    %31 = arith.xori %24, %true {handshake.name = "xori1"} : i1
    %32 = arith.andi %31, %28 {handshake.name = "andi6"} : i1
    %33 = arith.ori %24, %32 {handshake.name = "ori2"} : i1
    cf.cond_br %33, ^bb2(%29 : i32), ^bb1(%29, %30 : i32, i64) {handshake.name = "cond_br1"}
  ^bb2(%34: i32):  // 2 preds: ^bb0, ^bb1
    return {handshake.name = "return0"} %34 : i32
  }
}

