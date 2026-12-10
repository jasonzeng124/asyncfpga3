module {
  func.func @iterative_division(%arg0: i32 {handshake.arg_name = "dividend"}, %arg1: i32 {handshake.arg_name = "divisor"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant1"} -1 : i32
    %0 = arith.cmpi eq, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb4(%c-1_i32 : i32), ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c-1_i32_0 = arith.constant {handshake.name = "constant7"} -1 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant8"} 0 : i32
    %1 = arith.cmpi sgt, %arg0, %c-1_i32_0 {handshake.name = "cmpi1"} : i32
    %2 = arith.subi %c0_i32_1, %arg0 {handshake.name = "subi0"} : i32
    %3 = arith.select %1, %arg0, %2 {handshake.name = "select0"} : i32
    %4 = arith.cmpi sgt, %arg1, %c-1_i32_0 {handshake.name = "cmpi2"} : i32
    %5 = arith.subi %c0_i32_1, %arg1 {handshake.name = "subi1"} : i32
    %6 = arith.select %4, %arg1, %5 {handshake.name = "select1"} : i32
    %7 = arith.cmpi slt, %3, %6 {handshake.name = "cmpi3"} : i32
    cf.cond_br %7, ^bb3(%c0_i32_1 : i32), ^bb2(%3, %c0_i32_1 : i32, i32) {handshake.name = "cond_br1"}
  ^bb2(%8: i32, %9: i32):  // 2 preds: ^bb1, ^bb2
    %true = arith.constant {handshake.name = "constant9"} true
    %c1_i32 = arith.constant {handshake.name = "constant10"} 1 : i32
    %c2_i32 = arith.constant {handshake.name = "constant11"} 2 : i32
    %c3_i32 = arith.constant {handshake.name = "constant12"} 3 : i32
    %c4_i32 = arith.constant {handshake.name = "constant13"} 4 : i32
    %10 = arith.subi %8, %6 {handshake.name = "subi2"} : i32
    %11 = arith.addi %9, %c1_i32 {handshake.name = "addi0"} : i32
    %12 = arith.cmpi slt, %10, %6 {handshake.name = "cmpi4"} : i32
    %13 = arith.subi %10, %6 {handshake.name = "subi3"} : i32
    %14 = arith.addi %9, %c2_i32 {handshake.name = "addi1"} : i32
    %15 = arith.cmpi slt, %13, %6 {handshake.name = "cmpi5"} : i32
    %16 = arith.select %12, %10, %13 {handshake.name = "select2"} : i32
    %17 = arith.select %12, %11, %14 {handshake.name = "select3"} : i32
    %18 = arith.cmpi sge, %10, %6 {handshake.name = "cmpi9"} : i32
    %19 = arith.andi %18, %15 {handshake.name = "andi0"} : i1
    %20 = arith.ori %12, %19 {handshake.name = "ori0"} : i1
    %21 = arith.subi %13, %6 {handshake.name = "subi4"} : i32
    %22 = arith.addi %9, %c3_i32 {handshake.name = "addi2"} : i32
    %23 = arith.cmpi slt, %21, %6 {handshake.name = "cmpi6"} : i32
    %24 = arith.select %20, %16, %21 {handshake.name = "select5"} : i32
    %25 = arith.select %20, %17, %22 {handshake.name = "select6"} : i32
    %26 = arith.xori %20, %true {handshake.name = "xori1"} : i1
    %27 = arith.andi %26, %23 {handshake.name = "andi1"} : i1
    %28 = arith.ori %20, %27 {handshake.name = "ori1"} : i1
    %29 = arith.subi %21, %6 {handshake.name = "subi5"} : i32
    %30 = arith.addi %9, %c4_i32 {handshake.name = "addi3"} : i32
    %31 = arith.cmpi slt, %29, %6 {handshake.name = "cmpi7"} : i32
    %32 = arith.select %28, %24, %29 {handshake.name = "select8"} : i32
    %33 = arith.select %28, %25, %30 {handshake.name = "select9"} : i32
    %34 = arith.xori %28, %true {handshake.name = "xori2"} : i1
    %35 = arith.andi %34, %31 {handshake.name = "andi2"} : i1
    %36 = arith.ori %28, %35 {handshake.name = "ori2"} : i1
    cf.cond_br %36, ^bb3(%33 : i32), ^bb2(%32, %33 : i32, i32) {handshake.name = "cond_br2"}
  ^bb3(%37: i32):  // 2 preds: ^bb1, ^bb2
    %c0_i32_2 = arith.constant {handshake.name = "constant14"} 0 : i32
    %38 = arith.xori %arg0, %arg1 {handshake.name = "xori0"} : i32
    %39 = arith.cmpi slt, %38, %c0_i32_2 {handshake.name = "cmpi8"} : i32
    %40 = arith.subi %c0_i32_2, %37 {handshake.name = "subi6"} : i32
    %41 = arith.select %39, %40, %37 {handshake.name = "select11"} : i32
    cf.br ^bb4(%41 : i32) {handshake.name = "br0"}
  ^bb4(%42: i32):  // 2 preds: ^bb0, ^bb3
    return {handshake.name = "return0"} %42 : i32
  }
}

