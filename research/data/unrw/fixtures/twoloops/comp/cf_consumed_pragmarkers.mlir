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
    %8 = arith.addi %4, %c-2_i32 {handshake.name = "addi2"} : i32
    cf.br ^bb3(%arg0, %c0_i32_2 : i32, i32) {handshake.name = "br0"}
  ^bb3(%9: i32, %10: i32):  // 2 preds: ^bb2, ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant15"} 2 : i32
    %c7_i32 = arith.constant {handshake.name = "constant16"} 7 : i32
    %c1_i32_3 = arith.constant {handshake.name = "constant17"} 1 : i32
    %11 = arith.shli %9, %c7_i32 {handshake.name = "shli1"} : i32
    %12 = arith.xori %9, %11 {handshake.name = "xori0"} : i32
    %13 = arith.addi %12, %10 {handshake.name = "addi3"} : i32
    %14 = arith.addi %10, %c1_i32_3 {handshake.name = "addi4"} : i32
    %15 = arith.shli %13, %c7_i32 {handshake.name = "shli2"} : i32
    %16 = arith.xori %13, %15 {handshake.name = "xori1"} : i32
    %17 = arith.addi %16, %14 {handshake.name = "addi5"} : i32
    %18 = arith.addi %10, %c2_i32 {handshake.name = "addi6"} : i32
    %19 = arith.cmpi ne, %10, %8 {handshake.name = "cmpi2"} : i32
    cf.cond_br %19, ^bb3(%17, %18 : i32, i32), ^bb4(%17 : i32) {handshake.name = "cond_br2"}
  ^bb4(%20: i32):  // pred: ^bb3
    %c2_i32_4 = arith.constant {handshake.name = "constant18"} 2 : i32
    %21 = arith.addi %7, %c2_i32_4 {handshake.name = "addi7"} : i32
    cf.br ^bb5(%20, %20, %21 : i32, i32, i32) {handshake.name = "br1"}
  ^bb5(%22: i32, %23: i32, %24: i32):  // 2 preds: ^bb1, ^bb4
    %c7_i32_5 = arith.constant {handshake.name = "constant19"} 7 : i32
    %c0_i32_6 = arith.constant {handshake.name = "constant20"} 0 : i32
    %25 = arith.cmpi ne, %2, %c0_i32_6 {handshake.name = "cmpi3"} : i32
    %26 = arith.shli %23, %c7_i32_5 {handshake.name = "shli3"} : i32
    %27 = arith.xori %23, %26 {handshake.name = "xori2"} : i32
    %28 = arith.addi %27, %24 {handshake.name = "addi8"} : i32
    %29 = arith.select %25, %28, %22 {handshake.name = "select0"} : i32
    cf.br ^bb6(%29 : i32) {handshake.name = "br2"}
  ^bb6(%30: i32):  // 2 preds: ^bb0, ^bb5
    %c255_i32 = arith.constant {handshake.name = "constant21"} 255 : i32
    %c0_i32_7 = arith.constant {handshake.name = "constant22"} 0 : i32
    %31 = arith.andi %30, %c255_i32 {handshake.name = "andi1"} : i32
    %32 = arith.cmpi ugt, %31, %c0_i32_7 {handshake.name = "cmpi4"} : i32
    cf.cond_br %32, ^bb7, ^bb11(%30 : i32) {handshake.name = "cond_br3"}
  ^bb7:  // pred: ^bb6
    %c1_i32_8 = arith.constant {handshake.name = "constant23"} 1 : i32
    %c-1_i32_9 = arith.constant {handshake.name = "constant24"} -1 : i32
    %c0_i32_10 = arith.constant {handshake.name = "constant25"} 0 : i32
    %33 = arith.addi %31, %c-1_i32_9 {handshake.name = "addi9"} : i32
    %34 = arith.andi %31, %c1_i32_8 {handshake.name = "andi2"} : i32
    %35 = arith.cmpi ult, %33, %c1_i32_8 {handshake.name = "cmpi5"} : i32
    cf.cond_br %35, ^bb10(%c0_i32_10, %30 : i32, i32), ^bb8 {handshake.name = "cond_br4"}
  ^bb8:  // pred: ^bb7
    %c-2_i32_11 = arith.constant {handshake.name = "constant26"} -2 : i32
    %c0_i32_12 = arith.constant {handshake.name = "constant27"} 0 : i32
    %36 = arith.subi %31, %34 {handshake.name = "subi1"} : i32
    %37 = arith.addi %36, %c-2_i32_11 {handshake.name = "addi10"} : i32
    cf.br ^bb9(%c0_i32_12, %30 : i32, i32) {handshake.name = "br3"}
  ^bb9(%38: i32, %39: i32):  // 2 preds: ^bb8, ^bb9
    %c40503_i32 = arith.constant {handshake.name = "constant28"} 40503 : i32
    %c3_i32 = arith.constant {handshake.name = "constant29"} 3 : i32
    %c2_i32_13 = arith.constant {handshake.name = "constant30"} 2 : i32
    %40 = arith.shrui %39, %c3_i32 {handshake.name = "shrui1"} : i32
    %41 = arith.xori %39, %40 {handshake.name = "xori3"} : i32
    %42 = arith.addi %41, %c40503_i32 {handshake.name = "addi11"} : i32
    %43 = arith.shrui %42, %c3_i32 {handshake.name = "shrui2"} : i32
    %44 = arith.xori %42, %43 {handshake.name = "xori4"} : i32
    %45 = arith.addi %44, %c40503_i32 {handshake.name = "addi12"} : i32
    %46 = arith.addi %38, %c2_i32_13 {handshake.name = "addi13"} : i32
    %47 = arith.cmpi ne, %38, %37 {handshake.name = "cmpi6"} : i32
    cf.cond_br %47, ^bb9(%46, %45 : i32, i32), ^bb10(%45, %45 : i32, i32) {handshake.name = "cond_br5"}
  ^bb10(%48: i32, %49: i32):  // 2 preds: ^bb7, ^bb9
    %c40503_i32_14 = arith.constant {handshake.name = "constant31"} 40503 : i32
    %c3_i32_15 = arith.constant {handshake.name = "constant32"} 3 : i32
    %c0_i32_16 = arith.constant {handshake.name = "constant33"} 0 : i32
    %50 = arith.cmpi ne, %34, %c0_i32_16 {handshake.name = "cmpi7"} : i32
    %51 = arith.shrui %49, %c3_i32_15 {handshake.name = "shrui3"} : i32
    %52 = arith.xori %49, %51 {handshake.name = "xori5"} : i32
    %53 = arith.addi %52, %c40503_i32_14 {handshake.name = "addi14"} : i32
    %54 = arith.select %50, %53, %48 {handshake.name = "select1"} : i32
    cf.br ^bb11(%54 : i32) {handshake.name = "br4"}
  ^bb11(%55: i32):  // 2 preds: ^bb6, ^bb10
    return {handshake.name = "return0"} %55 : i32
  }
}

