module {
  func.func @varshift(%arg0: i32 {handshake.arg_name = "x"}, %arg1: i32 {handshake.arg_name = "n"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c1540483477_i32 = arith.constant {handshake.name = "constant4"} 1540483477 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1, ^bb7(%c1540483477_i32 : i32) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c1540483477_i32_0 = arith.constant {handshake.name = "constant9"} 1540483477 : i32
    %c1_i32 = arith.constant {handshake.name = "constant10"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant11"} -1 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant12"} 0 : i32
    %1 = arith.addi %arg1, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.andi %arg1, %c1_i32 {handshake.name = "andi0"} : i32
    %3 = arith.cmpi ult, %1, %c1_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %3, ^bb5(%c0_i32_1, %c0_i32_1, %c1540483477_i32_0 : i32, i32, i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c1540483477_i32_2 = arith.constant {handshake.name = "constant13"} 1540483477 : i32
    %c-2_i32 = arith.constant {handshake.name = "constant14"} -2 : i32
    %c1_i32_3 = arith.constant {handshake.name = "constant15"} 1 : i32
    %c0_i32_4 = arith.constant {handshake.name = "constant16"} 0 : i32
    %4 = arith.subi %arg1, %2 {handshake.name = "subi0"} : i32
    %5 = arith.addi %4, %c-2_i32 {handshake.name = "addi1"} : i32
    %6 = arith.shrui %5, %c1_i32_3 {handshake.name = "shrui0"} : i32
    %7 = arith.shli %6, %c1_i32_3 {handshake.name = "shli0"} : i32
    %8 = arith.addi %4, %c-2_i32 {handshake.name = "addi2"} : i32
    cf.br ^bb3(%c0_i32_4, %c1540483477_i32_2 : i32, i32) {handshake.name = "br0"}
  ^bb3(%9: i32, %10: i32):  // 2 preds: ^bb2, ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant17"} 2 : i32
    %c31_i32 = arith.constant {handshake.name = "constant18"} 31 : i32
    %c7_i32 = arith.constant {handshake.name = "constant19"} 7 : i32
    %c27_i32 = arith.constant {handshake.name = "constant20"} 27 : i32
    %c1_i32_5 = arith.constant {handshake.name = "constant21"} 1 : i32
    %11 = arith.shrui %10, %c27_i32 {handshake.name = "shrui1"} : i32
    %12 = arith.andi %11, %c7_i32 {handshake.name = "andi1"} : i32
    %13 = arith.shli %10, %12 {handshake.name = "shli1"} : i32
    %14 = arith.shrui %arg0, %11 {handshake.name = "shrui2"} : i32
    %15 = arith.xori %13, %14 {handshake.name = "xori0"} : i32
    %16 = arith.xori %11, %c31_i32 {handshake.name = "xori1"} : i32
    %17 = arith.shrsi %10, %16 {handshake.name = "shrsi0"} : i32
    %18 = arith.xori %15, %17 {handshake.name = "xori2"} : i32
    %19 = arith.xori %18, %9 {handshake.name = "xori3"} : i32
    %20 = arith.addi %9, %c1_i32_5 {handshake.name = "addi3"} : i32
    %21 = arith.shrui %19, %c27_i32 {handshake.name = "shrui3"} : i32
    %22 = arith.andi %21, %c7_i32 {handshake.name = "andi2"} : i32
    %23 = arith.shli %19, %22 {handshake.name = "shli2"} : i32
    %24 = arith.shrui %arg0, %21 {handshake.name = "shrui4"} : i32
    %25 = arith.xori %23, %24 {handshake.name = "xori4"} : i32
    %26 = arith.xori %21, %c31_i32 {handshake.name = "xori5"} : i32
    %27 = arith.shrsi %19, %26 {handshake.name = "shrsi1"} : i32
    %28 = arith.xori %25, %27 {handshake.name = "xori6"} : i32
    %29 = arith.xori %28, %20 {handshake.name = "xori7"} : i32
    %30 = arith.addi %9, %c2_i32 {handshake.name = "addi4"} : i32
    %31 = arith.cmpi ne, %9, %8 {handshake.name = "cmpi2"} : i32
    cf.cond_br %31, ^bb3(%30, %29 : i32, i32), ^bb4(%29 : i32) {handshake.name = "cond_br2"}
  ^bb4(%32: i32):  // pred: ^bb3
    %c2_i32_6 = arith.constant {handshake.name = "constant22"} 2 : i32
    %33 = arith.addi %7, %c2_i32_6 {handshake.name = "addi5"} : i32
    cf.br ^bb5(%32, %33, %32 : i32, i32, i32) {handshake.name = "br1"}
  ^bb5(%34: i32, %35: i32, %36: i32):  // 2 preds: ^bb1, ^bb4
    %c0_i32_7 = arith.constant {handshake.name = "constant23"} 0 : i32
    %37 = arith.cmpi ne, %2, %c0_i32_7 {handshake.name = "cmpi3"} : i32
    cf.cond_br %37, ^bb6, ^bb7(%34 : i32) {handshake.name = "cond_br3"}
  ^bb6:  // pred: ^bb5
    %c31_i32_8 = arith.constant {handshake.name = "constant24"} 31 : i32
    %c7_i32_9 = arith.constant {handshake.name = "constant25"} 7 : i32
    %c27_i32_10 = arith.constant {handshake.name = "constant26"} 27 : i32
    %38 = arith.shrui %36, %c27_i32_10 {handshake.name = "shrui5"} : i32
    %39 = arith.andi %38, %c7_i32_9 {handshake.name = "andi3"} : i32
    %40 = arith.shli %36, %39 {handshake.name = "shli3"} : i32
    %41 = arith.shrui %arg0, %38 {handshake.name = "shrui6"} : i32
    %42 = arith.xori %40, %41 {handshake.name = "xori8"} : i32
    %43 = arith.xori %38, %c31_i32_8 {handshake.name = "xori9"} : i32
    %44 = arith.shrsi %36, %43 {handshake.name = "shrsi2"} : i32
    %45 = arith.xori %42, %44 {handshake.name = "xori10"} : i32
    %46 = arith.xori %45, %35 {handshake.name = "xori11"} : i32
    cf.br ^bb7(%46 : i32) {handshake.name = "br2"}
  ^bb7(%47: i32):  // 3 preds: ^bb0, ^bb5, ^bb6
    return {handshake.name = "return0"} %47 : i32
  }
}

