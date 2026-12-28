module {
  func.func @brhash(%arg0: i32 {handshake.arg_name = "x"}, %arg1: i32 {handshake.arg_name = "n"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1, ^bb7(%arg0 : i32) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c1_i32 = arith.constant {handshake.name = "constant12"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant13"} -1 : i32
    %c0_i32_0 = arith.constant {handshake.name = "constant14"} 0 : i32
    %1 = arith.addi %arg1, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.andi %arg1, %c1_i32 {handshake.name = "andi0"} : i32
    %3 = arith.cmpi ult, %1, %c1_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %3, ^bb5(%c0_i32_0, %c0_i32_0, %arg0 : i32, i32, i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c-2_i32 = arith.constant {handshake.name = "constant15"} -2 : i32
    %c1_i32_1 = arith.constant {handshake.name = "constant16"} 1 : i32
    %c0_i32_2 = arith.constant {handshake.name = "constant17"} 0 : i32
    %4 = arith.subi %arg1, %2 {handshake.name = "subi0"} : i32
    %5 = arith.addi %4, %c-2_i32 {handshake.name = "addi1"} : i32
    %6 = arith.shrui %5, %c1_i32_1 {handshake.name = "shrui0"} : i32
    %7 = arith.shli %6, %c1_i32_1 {handshake.name = "shli0"} : i32
    cf.br ^bb3(%c0_i32_2, %arg0 : i32, i32) {handshake.name = "br0"}
  ^bb3(%8: i32, %9: i32):  // 2 preds: ^bb2, ^bb3
    %c13_i32 = arith.constant {handshake.name = "constant18"} 13 : i32
    %c-306674912_i32 = arith.constant {handshake.name = "constant19"} -306674912 : i32
    %c625341585_i32 = arith.constant {handshake.name = "constant20"} 625341585 : i32
    %c5_i32 = arith.constant {handshake.name = "constant21"} 5 : i32
    %c2_i32 = arith.constant {handshake.name = "constant22"} 2 : i32
    %c9_i32 = arith.constant {handshake.name = "constant23"} 9 : i32
    %c1_i32_3 = arith.constant {handshake.name = "constant24"} 1 : i32
    %c0_i32_4 = arith.constant {handshake.name = "constant25"} 0 : i32
    %c4_i32 = arith.constant {handshake.name = "constant26"} 4 : i32
    %10 = arith.andi %9, %c1_i32_3 {handshake.name = "andi1"} : i32
    %11 = arith.cmpi eq, %10, %c0_i32_4 {handshake.name = "cmpi2"} : i32
    %12 = arith.shli %9, %c9_i32 {handshake.name = "shli1"} : i32
    %13 = arith.xori %9, %12 {handshake.name = "xori0"} : i32
    %14 = arith.shrui %13, %c2_i32 {handshake.name = "shrui1"} : i32
    %15 = arith.shli %8, %c1_i32_3 {handshake.name = "shli2"} : i32
    %16 = arith.addi %14, %15 {handshake.name = "addi2"} : i32
    %17 = arith.shli %16, %c5_i32 {handshake.name = "shli3"} : i32
    %18 = arith.xori %16, %17 {handshake.name = "xori1"} : i32
    %19 = arith.xori %18, %c625341585_i32 {handshake.name = "xori2"} : i32
    %20 = arith.shrui %9, %c1_i32_3 {handshake.name = "shrui2"} : i32
    %21 = arith.xori %20, %c-306674912_i32 {handshake.name = "xori3"} : i32
    %22 = arith.shli %21, %c4_i32 {handshake.name = "shli10"} : i32
    %23 = arith.addi %21, %22 {handshake.name = "addi11"} : i32
    %24 = arith.addi %23, %8 {handshake.name = "addi3"} : i32
    %25 = arith.shrui %24, %c13_i32 {handshake.name = "shrui3"} : i32
    %26 = arith.xori %24, %25 {handshake.name = "xori4"} : i32
    %27 = arith.select %11, %19, %26 {handshake.name = "select0"} : i32
    %28 = arith.addi %8, %c1_i32_3 {handshake.name = "addi4"} : i32
    %29 = arith.andi %27, %c1_i32_3 {handshake.name = "andi2"} : i32
    %30 = arith.cmpi eq, %29, %c0_i32_4 {handshake.name = "cmpi3"} : i32
    %31 = arith.shli %27, %c9_i32 {handshake.name = "shli4"} : i32
    %32 = arith.xori %27, %31 {handshake.name = "xori5"} : i32
    %33 = arith.shrui %32, %c2_i32 {handshake.name = "shrui4"} : i32
    %34 = arith.shli %28, %c1_i32_3 {handshake.name = "shli5"} : i32
    %35 = arith.addi %33, %34 {handshake.name = "addi5"} : i32
    %36 = arith.shli %35, %c5_i32 {handshake.name = "shli6"} : i32
    %37 = arith.xori %35, %36 {handshake.name = "xori6"} : i32
    %38 = arith.xori %37, %c625341585_i32 {handshake.name = "xori7"} : i32
    %39 = arith.shrui %27, %c1_i32_3 {handshake.name = "shrui5"} : i32
    %40 = arith.xori %39, %c-306674912_i32 {handshake.name = "xori8"} : i32
    %41 = arith.shli %40, %c4_i32 {handshake.name = "shli11"} : i32
    %42 = arith.addi %40, %41 {handshake.name = "addi12"} : i32
    %43 = arith.addi %42, %28 {handshake.name = "addi6"} : i32
    %44 = arith.shrui %43, %c13_i32 {handshake.name = "shrui6"} : i32
    %45 = arith.xori %43, %44 {handshake.name = "xori9"} : i32
    %46 = arith.select %30, %38, %45 {handshake.name = "select1"} : i32
    %47 = arith.addi %8, %c2_i32 {handshake.name = "addi7"} : i32
    %48 = arith.cmpi ne, %47, %4 {handshake.name = "cmpi4"} : i32
    cf.cond_br %48, ^bb3(%47, %46 : i32, i32), ^bb4(%46 : i32) {handshake.name = "cond_br2"}
  ^bb4(%49: i32):  // pred: ^bb3
    %c2_i32_5 = arith.constant {handshake.name = "constant27"} 2 : i32
    %50 = arith.addi %7, %c2_i32_5 {handshake.name = "addi8"} : i32
    cf.br ^bb5(%49, %50, %49 : i32, i32, i32) {handshake.name = "br1"}
  ^bb5(%51: i32, %52: i32, %53: i32):  // 2 preds: ^bb1, ^bb4
    %c0_i32_6 = arith.constant {handshake.name = "constant28"} 0 : i32
    %54 = arith.cmpi ne, %2, %c0_i32_6 {handshake.name = "cmpi5"} : i32
    cf.cond_br %54, ^bb6, ^bb7(%51 : i32) {handshake.name = "cond_br3"}
  ^bb6:  // pred: ^bb5
    %c13_i32_7 = arith.constant {handshake.name = "constant29"} 13 : i32
    %c-306674912_i32_8 = arith.constant {handshake.name = "constant30"} -306674912 : i32
    %c625341585_i32_9 = arith.constant {handshake.name = "constant31"} 625341585 : i32
    %c5_i32_10 = arith.constant {handshake.name = "constant32"} 5 : i32
    %c2_i32_11 = arith.constant {handshake.name = "constant33"} 2 : i32
    %c9_i32_12 = arith.constant {handshake.name = "constant34"} 9 : i32
    %c1_i32_13 = arith.constant {handshake.name = "constant35"} 1 : i32
    %c0_i32_14 = arith.constant {handshake.name = "constant36"} 0 : i32
    %c4_i32_15 = arith.constant {handshake.name = "constant37"} 4 : i32
    %55 = arith.andi %53, %c1_i32_13 {handshake.name = "andi3"} : i32
    %56 = arith.cmpi eq, %55, %c0_i32_14 {handshake.name = "cmpi6"} : i32
    %57 = arith.shli %53, %c9_i32_12 {handshake.name = "shli7"} : i32
    %58 = arith.xori %53, %57 {handshake.name = "xori10"} : i32
    %59 = arith.shrui %58, %c2_i32_11 {handshake.name = "shrui7"} : i32
    %60 = arith.shli %52, %c1_i32_13 {handshake.name = "shli8"} : i32
    %61 = arith.addi %59, %60 {handshake.name = "addi9"} : i32
    %62 = arith.shli %61, %c5_i32_10 {handshake.name = "shli9"} : i32
    %63 = arith.xori %61, %62 {handshake.name = "xori11"} : i32
    %64 = arith.xori %63, %c625341585_i32_9 {handshake.name = "xori12"} : i32
    %65 = arith.shrui %53, %c1_i32_13 {handshake.name = "shrui8"} : i32
    %66 = arith.xori %65, %c-306674912_i32_8 {handshake.name = "xori13"} : i32
    %67 = arith.shli %66, %c4_i32_15 {handshake.name = "shli12"} : i32
    %68 = arith.addi %66, %67 {handshake.name = "addi13"} : i32
    %69 = arith.addi %68, %52 {handshake.name = "addi10"} : i32
    %70 = arith.shrui %69, %c13_i32_7 {handshake.name = "shrui9"} : i32
    %71 = arith.xori %69, %70 {handshake.name = "xori14"} : i32
    %72 = arith.select %56, %64, %71 {handshake.name = "select2"} : i32
    cf.br ^bb7(%72 : i32) {handshake.name = "br2"}
  ^bb7(%73: i32):  // 3 preds: ^bb0, ^bb5, ^bb6
    return {handshake.name = "return0"} %73 : i32
  }
}

