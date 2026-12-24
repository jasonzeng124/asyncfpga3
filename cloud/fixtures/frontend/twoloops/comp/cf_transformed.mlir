module {
  func.func @twoloops(%arg0: i32 {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "n"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1, ^bb6(%arg0 : i32) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c1_i32 = arith.constant {handshake.name = "constant9"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant10"} -1 : i32
    %c0_i32_0 = arith.constant {handshake.name = "constant11"} 0 : i32
    %1 = arith.addi %arg1, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.andi %arg1, %c1_i32 {handshake.name = "andi0"} : i32
    %3 = arith.cmpi ult, %1, %c1_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %3, ^bb5(%c0_i32_0, %arg0, %c0_i32_0 : i32, i32, i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c-2_i32 = arith.constant {handshake.name = "constant12"} -2 : i32
    %c1_i32_1 = arith.constant {handshake.name = "constant13"} 1 : i32
    %c0_i32_2 = arith.constant {handshake.name = "constant14"} 0 : i32
    %4 = arith.subi %arg1, %2 {handshake.name = "subi0"} : i32
    %5 = arith.addi %4, %c-2_i32 {handshake.name = "addi1"} : i32
    %6 = arith.shrui %5, %c1_i32_1 {handshake.name = "shrui0"} : i32
    %7 = arith.shli %6, %c1_i32_1 {handshake.name = "shli0"} : i32
    cf.br ^bb3(%arg0, %c0_i32_2 : i32, i32) {handshake.name = "br0"}
  ^bb3(%8: i32, %9: i32):  // 2 preds: ^bb2, ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant15"} 2 : i32
    %c7_i32 = arith.constant {handshake.name = "constant16"} 7 : i32
    %c1_i32_3 = arith.constant {handshake.name = "constant17"} 1 : i32
    %10 = arith.shli %8, %c7_i32 {handshake.name = "shli1"} : i32
    %11 = arith.xori %8, %10 {handshake.name = "xori0"} : i32
    %12 = arith.addi %11, %9 {handshake.name = "addi2"} : i32
    %13 = arith.addi %9, %c1_i32_3 {handshake.name = "addi3"} : i32
    %14 = arith.shli %12, %c7_i32 {handshake.name = "shli2"} : i32
    %15 = arith.xori %12, %14 {handshake.name = "xori1"} : i32
    %16 = arith.addi %15, %13 {handshake.name = "addi4"} : i32
    %17 = arith.addi %9, %c2_i32 {handshake.name = "addi5"} : i32
    %18 = arith.cmpi ne, %17, %4 {handshake.name = "cmpi2"} : i32
    cf.cond_br %18, ^bb3(%16, %17 : i32, i32), ^bb4(%16 : i32) {handshake.name = "cond_br2"}
  ^bb4(%19: i32):  // pred: ^bb3
    %c2_i32_4 = arith.constant {handshake.name = "constant18"} 2 : i32
    %20 = arith.addi %7, %c2_i32_4 {handshake.name = "addi6"} : i32
    cf.br ^bb5(%19, %19, %20 : i32, i32, i32) {handshake.name = "br1"}
  ^bb5(%21: i32, %22: i32, %23: i32):  // 2 preds: ^bb1, ^bb4
    %c7_i32_5 = arith.constant {handshake.name = "constant19"} 7 : i32
    %c0_i32_6 = arith.constant {handshake.name = "constant20"} 0 : i32
    %24 = arith.cmpi ne, %2, %c0_i32_6 {handshake.name = "cmpi3"} : i32
    %25 = arith.shli %22, %c7_i32_5 {handshake.name = "shli3"} : i32
    %26 = arith.xori %22, %25 {handshake.name = "xori2"} : i32
    %27 = arith.addi %26, %23 {handshake.name = "addi7"} : i32
    %28 = arith.select %24, %27, %21 {handshake.name = "select0"} : i32
    cf.br ^bb6(%28 : i32) {handshake.name = "br2"}
  ^bb6(%29: i32):  // 2 preds: ^bb0, ^bb5
    %c255_i32 = arith.constant {handshake.name = "constant21"} 255 : i32
    %c0_i32_7 = arith.constant {handshake.name = "constant22"} 0 : i32
    %30 = arith.andi %29, %c255_i32 {handshake.name = "andi1"} : i32
    %31 = arith.cmpi ugt, %30, %c0_i32_7 {handshake.name = "cmpi4"} : i32
    cf.cond_br %31, ^bb7, ^bb11(%29 : i32) {handshake.name = "cond_br3"}
  ^bb7:  // pred: ^bb6
    %c1_i32_8 = arith.constant {handshake.name = "constant23"} 1 : i32
    %c-1_i32_9 = arith.constant {handshake.name = "constant24"} -1 : i32
    %c0_i32_10 = arith.constant {handshake.name = "constant25"} 0 : i32
    %32 = arith.addi %30, %c-1_i32_9 {handshake.name = "addi8"} : i32
    %33 = arith.andi %30, %c1_i32_8 {handshake.name = "andi2"} : i32
    %34 = arith.cmpi ult, %32, %c1_i32_8 {handshake.name = "cmpi5"} : i32
    cf.cond_br %34, ^bb10(%c0_i32_10, %29 : i32, i32), ^bb8 {handshake.name = "cond_br4"}
  ^bb8:  // pred: ^bb7
    %c0_i32_11 = arith.constant {handshake.name = "constant26"} 0 : i32
    %35 = arith.subi %30, %33 {handshake.name = "subi1"} : i32
    cf.br ^bb9(%c0_i32_11, %29 : i32, i32) {handshake.name = "br3"}
  ^bb9(%36: i32, %37: i32):  // 2 preds: ^bb8, ^bb9
    %c40503_i32 = arith.constant {handshake.name = "constant27"} 40503 : i32
    %c3_i32 = arith.constant {handshake.name = "constant28"} 3 : i32
    %c2_i32_12 = arith.constant {handshake.name = "constant29"} 2 : i32
    %38 = arith.shrui %37, %c3_i32 {handshake.name = "shrui1"} : i32
    %39 = arith.xori %37, %38 {handshake.name = "xori3"} : i32
    %40 = arith.addi %39, %c40503_i32 {handshake.name = "addi9"} : i32
    %41 = arith.shrui %40, %c3_i32 {handshake.name = "shrui2"} : i32
    %42 = arith.xori %40, %41 {handshake.name = "xori4"} : i32
    %43 = arith.addi %42, %c40503_i32 {handshake.name = "addi10"} : i32
    %44 = arith.addi %36, %c2_i32_12 {handshake.name = "addi11"} : i32
    %45 = arith.cmpi ne, %44, %35 {handshake.name = "cmpi6"} : i32
    cf.cond_br %45, ^bb9(%44, %43 : i32, i32), ^bb10(%43, %43 : i32, i32) {handshake.name = "cond_br5"}
  ^bb10(%46: i32, %47: i32):  // 2 preds: ^bb7, ^bb9
    %c40503_i32_13 = arith.constant {handshake.name = "constant30"} 40503 : i32
    %c3_i32_14 = arith.constant {handshake.name = "constant31"} 3 : i32
    %c0_i32_15 = arith.constant {handshake.name = "constant32"} 0 : i32
    %48 = arith.cmpi ne, %33, %c0_i32_15 {handshake.name = "cmpi7"} : i32
    %49 = arith.shrui %47, %c3_i32_14 {handshake.name = "shrui3"} : i32
    %50 = arith.xori %47, %49 {handshake.name = "xori5"} : i32
    %51 = arith.addi %50, %c40503_i32_13 {handshake.name = "addi12"} : i32
    %52 = arith.select %48, %51, %46 {handshake.name = "select1"} : i32
    cf.br ^bb11(%52 : i32) {handshake.name = "br4"}
  ^bb11(%53: i32):  // 2 preds: ^bb6, ^bb10
    return {handshake.name = "return0"} %53 : i32
  }
}

