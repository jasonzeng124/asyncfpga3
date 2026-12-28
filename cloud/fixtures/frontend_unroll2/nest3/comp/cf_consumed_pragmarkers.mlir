module {
  func.func @nest3(%arg0: i32 {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "b"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c74565_i32 = arith.constant {handshake.name = "constant1"} 74565 : i32
    %0 = arith.cmpi sgt, %arg0, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1(%c74565_i32, %c0_i32 : i32, i32), ^bb10(%c74565_i32 : i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb9
    %c0_i32_0 = arith.constant {handshake.name = "constant8"} 0 : i32
    %3 = arith.cmpi sgt, %arg1, %c0_i32_0 {handshake.name = "cmpi1"} : i32
    cf.cond_br %3, ^bb2(%c0_i32_0, %1 : i32, i32), ^bb9(%1 : i32) {handshake.name = "cond_br1"}
  ^bb2(%4: i32, %5: i32):  // 2 preds: ^bb1, ^bb8
    %c3_i32 = arith.constant {handshake.name = "constant9"} 3 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant10"} 0 : i32
    %6 = arith.xori %2, %4 {handshake.name = "xori0"} : i32
    %7 = arith.andi %6, %c3_i32 {handshake.name = "andi0"} : i32
    %8 = arith.cmpi ugt, %7, %c0_i32_1 {handshake.name = "cmpi2"} : i32
    cf.cond_br %8, ^bb3, ^bb8(%5 : i32) {handshake.name = "cond_br2"}
  ^bb3:  // pred: ^bb2
    %c1_i32 = arith.constant {handshake.name = "constant11"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant12"} -1 : i32
    %c0_i32_2 = arith.constant {handshake.name = "constant13"} 0 : i32
    %9 = arith.addi %7, %c-1_i32 {handshake.name = "addi0"} : i32
    %10 = arith.andi %7, %c1_i32 {handshake.name = "andi1"} : i32
    %11 = arith.cmpi ult, %9, %c1_i32 {handshake.name = "cmpi3"} : i32
    cf.cond_br %11, ^bb6(%c0_i32_2, %c0_i32_2, %5 : i32, i32, i32), ^bb4 {handshake.name = "cond_br3"}
  ^bb4:  // pred: ^bb3
    %c0_i32_3 = arith.constant {handshake.name = "constant14"} 0 : i32
    %12 = arith.subi %7, %10 {handshake.name = "subi0"} : i32
    cf.br ^bb5(%c0_i32_3, %5 : i32, i32) {handshake.name = "br0"}
  ^bb5(%13: i32, %14: i32):  // 2 preds: ^bb4, ^bb5
    %c2_i32 = arith.constant {handshake.name = "constant15"} 2 : i32
    %c4_i32 = arith.constant {handshake.name = "constant16"} 4 : i32
    %c5_i32 = arith.constant {handshake.name = "constant17"} 5 : i32
    %c1_i32_4 = arith.constant {handshake.name = "constant18"} 1 : i32
    %15 = arith.shrui %14, %c5_i32 {handshake.name = "shrui0"} : i32
    %16 = arith.xori %14, %15 {handshake.name = "xori1"} : i32
    %17 = arith.shli %2, %c4_i32 {handshake.name = "shli0"} : i32
    %18 = arith.shli %4, %c2_i32 {handshake.name = "shli1"} : i32
    %19 = arith.xori %17, %18 {handshake.name = "xori2"} : i32
    %20 = arith.xori %19, %13 {handshake.name = "xori3"} : i32
    %21 = arith.addi %16, %20 {handshake.name = "addi1"} : i32
    %22 = arith.addi %21, %c1_i32_4 {handshake.name = "addi2"} : i32
    %23 = arith.addi %13, %c1_i32_4 {handshake.name = "addi3"} : i32
    %24 = arith.shrui %22, %c5_i32 {handshake.name = "shrui1"} : i32
    %25 = arith.xori %22, %24 {handshake.name = "xori4"} : i32
    %26 = arith.shli %2, %c4_i32 {handshake.name = "shli2"} : i32
    %27 = arith.shli %4, %c2_i32 {handshake.name = "shli3"} : i32
    %28 = arith.xori %26, %27 {handshake.name = "xori5"} : i32
    %29 = arith.xori %28, %23 {handshake.name = "xori6"} : i32
    %30 = arith.addi %25, %29 {handshake.name = "addi4"} : i32
    %31 = arith.addi %30, %c1_i32_4 {handshake.name = "addi5"} : i32
    %32 = arith.addi %13, %c2_i32 {handshake.name = "addi6"} : i32
    %33 = arith.cmpi ne, %32, %12 {handshake.name = "cmpi4"} : i32
    cf.cond_br %33, ^bb5(%32, %31 : i32, i32), ^bb6(%31, %32, %31 : i32, i32, i32) {handshake.name = "cond_br4"}
  ^bb6(%34: i32, %35: i32, %36: i32):  // 2 preds: ^bb3, ^bb5
    %c0_i32_5 = arith.constant {handshake.name = "constant19"} 0 : i32
    %37 = arith.cmpi ne, %10, %c0_i32_5 {handshake.name = "cmpi5"} : i32
    cf.cond_br %37, ^bb7, ^bb8(%34 : i32) {handshake.name = "cond_br5"}
  ^bb7:  // pred: ^bb6
    %c2_i32_6 = arith.constant {handshake.name = "constant20"} 2 : i32
    %c4_i32_7 = arith.constant {handshake.name = "constant21"} 4 : i32
    %c5_i32_8 = arith.constant {handshake.name = "constant22"} 5 : i32
    %c1_i32_9 = arith.constant {handshake.name = "constant23"} 1 : i32
    %38 = arith.shrui %36, %c5_i32_8 {handshake.name = "shrui2"} : i32
    %39 = arith.xori %36, %38 {handshake.name = "xori7"} : i32
    %40 = arith.shli %2, %c4_i32_7 {handshake.name = "shli4"} : i32
    %41 = arith.shli %4, %c2_i32_6 {handshake.name = "shli5"} : i32
    %42 = arith.xori %40, %41 {handshake.name = "xori8"} : i32
    %43 = arith.xori %42, %35 {handshake.name = "xori9"} : i32
    %44 = arith.addi %39, %43 {handshake.name = "addi7"} : i32
    %45 = arith.addi %44, %c1_i32_9 {handshake.name = "addi8"} : i32
    cf.br ^bb8(%45 : i32) {handshake.name = "br1"}
  ^bb8(%46: i32):  // 3 preds: ^bb2, ^bb6, ^bb7
    %c1_i32_10 = arith.constant {handshake.name = "constant24"} 1 : i32
    %47 = arith.addi %4, %c1_i32_10 {handshake.name = "addi9"} : i32
    %48 = arith.cmpi ne, %47, %arg1 {handshake.name = "cmpi6"} : i32
    cf.cond_br %48, ^bb2(%47, %46 : i32, i32), ^bb9(%46 : i32) {handshake.name = "cond_br6"}
  ^bb9(%49: i32):  // 2 preds: ^bb1, ^bb8
    %c1_i32_11 = arith.constant {handshake.name = "constant25"} 1 : i32
    %50 = arith.addi %2, %c1_i32_11 {handshake.name = "addi10"} : i32
    %51 = arith.cmpi ne, %50, %arg0 {handshake.name = "cmpi7"} : i32
    cf.cond_br %51, ^bb1(%49, %50 : i32, i32), ^bb10(%49 : i32) {handshake.name = "cond_br7"}
  ^bb10(%52: i32):  // 2 preds: ^bb0, ^bb9
    return {handshake.name = "return0"} %52 : i32
  }
}

