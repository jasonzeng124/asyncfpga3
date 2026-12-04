module {
  func.func @sqrtsub(%arg0: i32 {handshake.arg_name = "n"}) -> i32 {
    %c1_i32 = arith.constant {handshake.name = "constant0"} 1 : i32
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %0 = arith.cmpi slt, %arg0, %c1_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb2(%c0_i32 : i32), ^bb1(%arg0, %c0_i32, %c1_i32 : i32, i32, i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i32, %2: i32, %3: i32):  // 2 preds: ^bb0, ^bb1
    %true = arith.constant {handshake.name = "constant8"} true
    %c2_i32 = arith.constant {handshake.name = "constant9"} 2 : i32
    %c1_i32_0 = arith.constant {handshake.name = "constant10"} 1 : i32
    %c4_i32 = arith.constant {handshake.name = "constant11"} 4 : i32
    %c6_i32 = arith.constant {handshake.name = "constant12"} 6 : i32
    %c3_i32 = arith.constant {handshake.name = "constant13"} 3 : i32
    %c8_i32 = arith.constant {handshake.name = "constant14"} 8 : i32
    %4 = arith.subi %1, %3 {handshake.name = "subi0"} : i32
    %5 = arith.addi %3, %c2_i32 {handshake.name = "addi0"} : i32
    %6 = arith.addi %2, %c1_i32_0 {handshake.name = "addi1"} : i32
    %7 = arith.cmpi slt, %4, %5 {handshake.name = "cmpi1"} : i32
    %8 = arith.subi %4, %5 {handshake.name = "subi1"} : i32
    %9 = arith.addi %3, %c4_i32 {handshake.name = "addi2"} : i32
    %10 = arith.addi %2, %c2_i32 {handshake.name = "addi3"} : i32
    %11 = arith.cmpi slt, %8, %9 {handshake.name = "cmpi2"} : i32
    %12 = arith.select %7, %4, %8 {handshake.name = "select0"} : i32
    %13 = arith.select %7, %5, %9 {handshake.name = "select1"} : i32
    %14 = arith.select %7, %6, %10 {handshake.name = "select2"} : i32
    %15 = arith.cmpi sge, %4, %5 {handshake.name = "cmpi5"} : i32
    %16 = arith.andi %15, %11 {handshake.name = "andi0"} : i1
    %17 = arith.ori %7, %16 {handshake.name = "ori0"} : i1
    %18 = arith.subi %8, %9 {handshake.name = "subi2"} : i32
    %19 = arith.addi %3, %c6_i32 {handshake.name = "addi4"} : i32
    %20 = arith.addi %2, %c3_i32 {handshake.name = "addi5"} : i32
    %21 = arith.cmpi slt, %18, %19 {handshake.name = "cmpi3"} : i32
    %22 = arith.select %17, %12, %18 {handshake.name = "select4"} : i32
    %23 = arith.select %17, %13, %19 {handshake.name = "select5"} : i32
    %24 = arith.select %17, %14, %20 {handshake.name = "select6"} : i32
    %25 = arith.xori %17, %true {handshake.name = "xori0"} : i1
    %26 = arith.andi %25, %21 {handshake.name = "andi1"} : i1
    %27 = arith.ori %17, %26 {handshake.name = "ori1"} : i1
    %28 = arith.subi %18, %19 {handshake.name = "subi3"} : i32
    %29 = arith.addi %3, %c8_i32 {handshake.name = "addi6"} : i32
    %30 = arith.addi %2, %c4_i32 {handshake.name = "addi7"} : i32
    %31 = arith.cmpi slt, %28, %29 {handshake.name = "cmpi4"} : i32
    %32 = arith.select %27, %22, %28 {handshake.name = "select8"} : i32
    %33 = arith.select %27, %23, %29 {handshake.name = "select9"} : i32
    %34 = arith.select %27, %24, %30 {handshake.name = "select10"} : i32
    %35 = arith.xori %27, %true {handshake.name = "xori1"} : i1
    %36 = arith.andi %35, %31 {handshake.name = "andi2"} : i1
    %37 = arith.ori %27, %36 {handshake.name = "ori2"} : i1
    cf.cond_br %37, ^bb2(%34 : i32), ^bb1(%32, %34, %33 : i32, i32, i32) {handshake.name = "cond_br1"}
  ^bb2(%38: i32):  // 2 preds: ^bb0, ^bb1
    return {handshake.name = "return0"} %38 : i32
  }
}

