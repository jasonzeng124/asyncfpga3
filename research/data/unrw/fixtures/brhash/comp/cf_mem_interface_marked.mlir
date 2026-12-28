module {
  func.func @brhash(%arg0: i32 {handshake.arg_name = "x"}, %arg1: i32 {handshake.arg_name = "n"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1, ^bb15(%arg0 : i32) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c1_i32 = arith.constant {handshake.name = "constant12"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant13"} -1 : i32
    %c0_i32_0 = arith.constant {handshake.name = "constant14"} 0 : i32
    %1 = arith.addi %arg1, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.andi %arg1, %c1_i32 {handshake.name = "andi0"} : i32
    %3 = arith.cmpi ult, %1, %c1_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %3, ^bb11(%c0_i32_0, %c0_i32_0, %arg0 : i32, i32, i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c-2_i32 = arith.constant {handshake.name = "constant15"} -2 : i32
    %c1_i32_1 = arith.constant {handshake.name = "constant16"} 1 : i32
    %c0_i32_2 = arith.constant {handshake.name = "constant17"} 0 : i32
    %4 = arith.subi %arg1, %2 {handshake.name = "subi0"} : i32
    %5 = arith.addi %4, %c-2_i32 {handshake.name = "addi1"} : i32
    %6 = arith.shrui %5, %c1_i32_1 {handshake.name = "shrui0"} : i32
    %7 = arith.shli %6, %c1_i32_1 {handshake.name = "shli0"} : i32
    %8 = arith.addi %4, %c-2_i32 {handshake.name = "addi2"} : i32
    cf.br ^bb3(%c0_i32_2, %arg0 : i32, i32) {handshake.name = "br0"}
  ^bb3(%9: i32, %10: i32):  // 2 preds: ^bb2, ^bb9
    %c1_i32_3 = arith.constant {handshake.name = "constant18"} 1 : i32
    %c0_i32_4 = arith.constant {handshake.name = "constant19"} 0 : i32
    %11 = arith.andi %10, %c1_i32_3 {handshake.name = "andi1"} : i32
    %12 = arith.cmpi eq, %11, %c0_i32_4 {handshake.name = "cmpi2"} : i32
    cf.cond_br %12, ^bb5, ^bb4 {handshake.name = "cond_br2"}
  ^bb4:  // pred: ^bb3
    %c13_i32 = arith.constant {handshake.name = "constant20"} 13 : i32
    %c-306674912_i32 = arith.constant {handshake.name = "constant21"} -306674912 : i32
    %c1_i32_5 = arith.constant {handshake.name = "constant22"} 1 : i32
    %c4_i32 = arith.constant {handshake.name = "constant23"} 4 : i32
    %13 = arith.shrui %10, %c1_i32_5 {handshake.name = "shrui1"} : i32
    %14 = arith.xori %13, %c-306674912_i32 {handshake.name = "xori0"} : i32
    %15 = arith.shli %14, %c4_i32 {handshake.name = "shli10"} : i32
    %16 = arith.addi %14, %15 {handshake.name = "addi12"} : i32
    %17 = arith.addi %16, %9 {handshake.name = "addi3"} : i32
    %18 = arith.shrui %17, %c13_i32 {handshake.name = "shrui2"} : i32
    %19 = arith.xori %17, %18 {handshake.name = "xori1"} : i32
    cf.br ^bb6(%19 : i32) {handshake.name = "br1"}
  ^bb5:  // pred: ^bb3
    %c625341585_i32 = arith.constant {handshake.name = "constant24"} 625341585 : i32
    %c5_i32 = arith.constant {handshake.name = "constant25"} 5 : i32
    %c2_i32 = arith.constant {handshake.name = "constant26"} 2 : i32
    %c9_i32 = arith.constant {handshake.name = "constant27"} 9 : i32
    %c1_i32_6 = arith.constant {handshake.name = "constant28"} 1 : i32
    %20 = arith.shli %10, %c9_i32 {handshake.name = "shli1"} : i32
    %21 = arith.xori %10, %20 {handshake.name = "xori2"} : i32
    %22 = arith.shrui %21, %c2_i32 {handshake.name = "shrui3"} : i32
    %23 = arith.shli %9, %c1_i32_6 {handshake.name = "shli2"} : i32
    %24 = arith.addi %22, %23 {handshake.name = "addi4"} : i32
    %25 = arith.shli %24, %c5_i32 {handshake.name = "shli3"} : i32
    %26 = arith.xori %24, %25 {handshake.name = "xori3"} : i32
    %27 = arith.xori %26, %c625341585_i32 {handshake.name = "xori4"} : i32
    cf.br ^bb6(%27 : i32) {handshake.name = "br2"}
  ^bb6(%28: i32):  // 2 preds: ^bb4, ^bb5
    %c1_i32_7 = arith.constant {handshake.name = "constant29"} 1 : i32
    %c0_i32_8 = arith.constant {handshake.name = "constant30"} 0 : i32
    %29 = arith.addi %9, %c1_i32_7 {handshake.name = "addi5"} : i32
    %30 = arith.andi %28, %c1_i32_7 {handshake.name = "andi2"} : i32
    %31 = arith.cmpi eq, %30, %c0_i32_8 {handshake.name = "cmpi3"} : i32
    cf.cond_br %31, ^bb8, ^bb7 {handshake.name = "cond_br3"}
  ^bb7:  // pred: ^bb6
    %c13_i32_9 = arith.constant {handshake.name = "constant31"} 13 : i32
    %c-306674912_i32_10 = arith.constant {handshake.name = "constant32"} -306674912 : i32
    %c1_i32_11 = arith.constant {handshake.name = "constant33"} 1 : i32
    %c4_i32_12 = arith.constant {handshake.name = "constant34"} 4 : i32
    %32 = arith.shrui %28, %c1_i32_11 {handshake.name = "shrui4"} : i32
    %33 = arith.xori %32, %c-306674912_i32_10 {handshake.name = "xori5"} : i32
    %34 = arith.shli %33, %c4_i32_12 {handshake.name = "shli11"} : i32
    %35 = arith.addi %33, %34 {handshake.name = "addi13"} : i32
    %36 = arith.addi %35, %29 {handshake.name = "addi6"} : i32
    %37 = arith.shrui %36, %c13_i32_9 {handshake.name = "shrui5"} : i32
    %38 = arith.xori %36, %37 {handshake.name = "xori6"} : i32
    cf.br ^bb9(%38 : i32) {handshake.name = "br3"}
  ^bb8:  // pred: ^bb6
    %c625341585_i32_13 = arith.constant {handshake.name = "constant35"} 625341585 : i32
    %c5_i32_14 = arith.constant {handshake.name = "constant36"} 5 : i32
    %c2_i32_15 = arith.constant {handshake.name = "constant37"} 2 : i32
    %c9_i32_16 = arith.constant {handshake.name = "constant38"} 9 : i32
    %c1_i32_17 = arith.constant {handshake.name = "constant39"} 1 : i32
    %39 = arith.shli %28, %c9_i32_16 {handshake.name = "shli4"} : i32
    %40 = arith.xori %28, %39 {handshake.name = "xori7"} : i32
    %41 = arith.shrui %40, %c2_i32_15 {handshake.name = "shrui6"} : i32
    %42 = arith.shli %29, %c1_i32_17 {handshake.name = "shli5"} : i32
    %43 = arith.addi %41, %42 {handshake.name = "addi7"} : i32
    %44 = arith.shli %43, %c5_i32_14 {handshake.name = "shli6"} : i32
    %45 = arith.xori %43, %44 {handshake.name = "xori8"} : i32
    %46 = arith.xori %45, %c625341585_i32_13 {handshake.name = "xori9"} : i32
    cf.br ^bb9(%46 : i32) {handshake.name = "br4"}
  ^bb9(%47: i32):  // 2 preds: ^bb7, ^bb8
    %c2_i32_18 = arith.constant {handshake.name = "constant40"} 2 : i32
    %48 = arith.addi %9, %c2_i32_18 {handshake.name = "addi8"} : i32
    %49 = arith.cmpi ne, %9, %8 {handshake.name = "cmpi4"} : i32
    cf.cond_br %49, ^bb3(%48, %47 : i32, i32), ^bb10(%47 : i32) {handshake.name = "cond_br4"}
  ^bb10(%50: i32):  // pred: ^bb9
    %c2_i32_19 = arith.constant {handshake.name = "constant41"} 2 : i32
    %51 = arith.addi %7, %c2_i32_19 {handshake.name = "addi9"} : i32
    cf.br ^bb11(%50, %51, %50 : i32, i32, i32) {handshake.name = "br5"}
  ^bb11(%52: i32, %53: i32, %54: i32):  // 2 preds: ^bb1, ^bb10
    %c0_i32_20 = arith.constant {handshake.name = "constant42"} 0 : i32
    %55 = arith.cmpi ne, %2, %c0_i32_20 {handshake.name = "cmpi5"} : i32
    cf.cond_br %55, ^bb12, ^bb15(%52 : i32) {handshake.name = "cond_br5"}
  ^bb12:  // pred: ^bb11
    %c1_i32_21 = arith.constant {handshake.name = "constant43"} 1 : i32
    %c0_i32_22 = arith.constant {handshake.name = "constant44"} 0 : i32
    %56 = arith.andi %54, %c1_i32_21 {handshake.name = "andi3"} : i32
    %57 = arith.cmpi eq, %56, %c0_i32_22 {handshake.name = "cmpi6"} : i32
    cf.cond_br %57, ^bb14, ^bb13 {handshake.name = "cond_br6"}
  ^bb13:  // pred: ^bb12
    %c13_i32_23 = arith.constant {handshake.name = "constant45"} 13 : i32
    %c-306674912_i32_24 = arith.constant {handshake.name = "constant46"} -306674912 : i32
    %c1_i32_25 = arith.constant {handshake.name = "constant47"} 1 : i32
    %c4_i32_26 = arith.constant {handshake.name = "constant48"} 4 : i32
    %58 = arith.shrui %54, %c1_i32_25 {handshake.name = "shrui7"} : i32
    %59 = arith.xori %58, %c-306674912_i32_24 {handshake.name = "xori10"} : i32
    %60 = arith.shli %59, %c4_i32_26 {handshake.name = "shli12"} : i32
    %61 = arith.addi %59, %60 {handshake.name = "addi14"} : i32
    %62 = arith.addi %61, %53 {handshake.name = "addi10"} : i32
    %63 = arith.shrui %62, %c13_i32_23 {handshake.name = "shrui8"} : i32
    %64 = arith.xori %62, %63 {handshake.name = "xori11"} : i32
    cf.br ^bb15(%64 : i32) {handshake.name = "br6"}
  ^bb14:  // pred: ^bb12
    %c625341585_i32_27 = arith.constant {handshake.name = "constant49"} 625341585 : i32
    %c5_i32_28 = arith.constant {handshake.name = "constant50"} 5 : i32
    %c2_i32_29 = arith.constant {handshake.name = "constant51"} 2 : i32
    %c9_i32_30 = arith.constant {handshake.name = "constant52"} 9 : i32
    %c1_i32_31 = arith.constant {handshake.name = "constant53"} 1 : i32
    %65 = arith.shli %54, %c9_i32_30 {handshake.name = "shli7"} : i32
    %66 = arith.xori %54, %65 {handshake.name = "xori12"} : i32
    %67 = arith.shrui %66, %c2_i32_29 {handshake.name = "shrui9"} : i32
    %68 = arith.shli %53, %c1_i32_31 {handshake.name = "shli8"} : i32
    %69 = arith.addi %67, %68 {handshake.name = "addi11"} : i32
    %70 = arith.shli %69, %c5_i32_28 {handshake.name = "shli9"} : i32
    %71 = arith.xori %69, %70 {handshake.name = "xori13"} : i32
    %72 = arith.xori %71, %c625341585_i32_27 {handshake.name = "xori14"} : i32
    cf.br ^bb15(%72 : i32) {handshake.name = "br7"}
  ^bb15(%73: i32):  // 4 preds: ^bb0, ^bb11, ^bb13, ^bb14
    return {handshake.name = "return0"} %73 : i32
  }
}

