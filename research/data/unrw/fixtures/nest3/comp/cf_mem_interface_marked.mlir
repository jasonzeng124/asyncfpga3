module {
  func.func @nest3(%arg0: i32 {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "b"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant1"} -1 : i32
    %c74565_i32 = arith.constant {handshake.name = "constant2"} 74565 : i32
    %0 = arith.cmpi sgt, %arg0, %c0_i32 {handshake.name = "cmpi0"} : i32
    %1 = arith.addi %arg1, %c-1_i32 {handshake.name = "addi0"} : i32
    %2 = arith.addi %arg0, %c-1_i32 {handshake.name = "addi1"} : i32
    cf.cond_br %0, ^bb1(%c74565_i32, %c0_i32 : i32, i32), ^bb10(%c74565_i32 : i32) {handshake.name = "cond_br0"}
  ^bb1(%3: i32, %4: i32):  // 2 preds: ^bb0, ^bb9
    %c0_i32_0 = arith.constant {handshake.name = "constant9"} 0 : i32
    %5 = arith.cmpi sgt, %arg1, %c0_i32_0 {handshake.name = "cmpi1"} : i32
    cf.cond_br %5, ^bb2(%c0_i32_0, %3 : i32, i32), ^bb9(%3 : i32) {handshake.name = "cond_br1"}
  ^bb2(%6: i32, %7: i32):  // 2 preds: ^bb1, ^bb8
    %c3_i32 = arith.constant {handshake.name = "constant10"} 3 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant11"} 0 : i32
    %8 = arith.xori %4, %6 {handshake.name = "xori0"} : i32
    %9 = arith.andi %8, %c3_i32 {handshake.name = "andi0"} : i32
    %10 = arith.cmpi ugt, %9, %c0_i32_1 {handshake.name = "cmpi2"} : i32
    cf.cond_br %10, ^bb3, ^bb8(%7 : i32) {handshake.name = "cond_br2"}
  ^bb3:  // pred: ^bb2
    %c1_i32 = arith.constant {handshake.name = "constant12"} 1 : i32
    %c-1_i32_2 = arith.constant {handshake.name = "constant13"} -1 : i32
    %c0_i32_3 = arith.constant {handshake.name = "constant14"} 0 : i32
    %11 = arith.addi %9, %c-1_i32_2 {handshake.name = "addi2"} : i32
    %12 = arith.andi %9, %c1_i32 {handshake.name = "andi1"} : i32
    %13 = arith.cmpi ult, %11, %c1_i32 {handshake.name = "cmpi3"} : i32
    cf.cond_br %13, ^bb6(%c0_i32_3, %c0_i32_3, %7 : i32, i32, i32), ^bb4 {handshake.name = "cond_br3"}
  ^bb4:  // pred: ^bb3
    %c-2_i32 = arith.constant {handshake.name = "constant15"} -2 : i32
    %c0_i32_4 = arith.constant {handshake.name = "constant16"} 0 : i32
    %14 = arith.subi %9, %12 {handshake.name = "subi0"} : i32
    %15 = arith.addi %14, %c-2_i32 {handshake.name = "addi3"} : i32
    cf.br ^bb5(%c0_i32_4, %7 : i32, i32) {handshake.name = "br0"}
  ^bb5(%16: i32, %17: i32):  // 2 preds: ^bb4, ^bb5
    %c2_i32 = arith.constant {handshake.name = "constant17"} 2 : i32
    %c4_i32 = arith.constant {handshake.name = "constant18"} 4 : i32
    %c5_i32 = arith.constant {handshake.name = "constant19"} 5 : i32
    %c1_i32_5 = arith.constant {handshake.name = "constant20"} 1 : i32
    %18 = arith.shrui %17, %c5_i32 {handshake.name = "shrui0"} : i32
    %19 = arith.xori %17, %18 {handshake.name = "xori1"} : i32
    %20 = arith.shli %4, %c4_i32 {handshake.name = "shli0"} : i32
    %21 = arith.shli %6, %c2_i32 {handshake.name = "shli1"} : i32
    %22 = arith.xori %20, %21 {handshake.name = "xori2"} : i32
    %23 = arith.xori %22, %16 {handshake.name = "xori3"} : i32
    %24 = arith.addi %19, %23 {handshake.name = "addi4"} : i32
    %25 = arith.addi %24, %c1_i32_5 {handshake.name = "addi5"} : i32
    %26 = arith.addi %16, %c1_i32_5 {handshake.name = "addi6"} : i32
    %27 = arith.shrui %25, %c5_i32 {handshake.name = "shrui1"} : i32
    %28 = arith.xori %25, %27 {handshake.name = "xori4"} : i32
    %29 = arith.shli %4, %c4_i32 {handshake.name = "shli2"} : i32
    %30 = arith.shli %6, %c2_i32 {handshake.name = "shli3"} : i32
    %31 = arith.xori %29, %30 {handshake.name = "xori5"} : i32
    %32 = arith.xori %31, %26 {handshake.name = "xori6"} : i32
    %33 = arith.addi %28, %32 {handshake.name = "addi7"} : i32
    %34 = arith.addi %33, %c1_i32_5 {handshake.name = "addi8"} : i32
    %35 = arith.addi %16, %c2_i32 {handshake.name = "addi9"} : i32
    %36 = arith.cmpi ne, %16, %15 {handshake.name = "cmpi4"} : i32
    cf.cond_br %36, ^bb5(%35, %34 : i32, i32), ^bb6(%34, %35, %34 : i32, i32, i32) {handshake.name = "cond_br4"}
  ^bb6(%37: i32, %38: i32, %39: i32):  // 2 preds: ^bb3, ^bb5
    %c0_i32_6 = arith.constant {handshake.name = "constant21"} 0 : i32
    %40 = arith.cmpi ne, %12, %c0_i32_6 {handshake.name = "cmpi5"} : i32
    cf.cond_br %40, ^bb7, ^bb8(%37 : i32) {handshake.name = "cond_br5"}
  ^bb7:  // pred: ^bb6
    %c2_i32_7 = arith.constant {handshake.name = "constant22"} 2 : i32
    %c4_i32_8 = arith.constant {handshake.name = "constant23"} 4 : i32
    %c5_i32_9 = arith.constant {handshake.name = "constant24"} 5 : i32
    %c1_i32_10 = arith.constant {handshake.name = "constant25"} 1 : i32
    %41 = arith.shrui %39, %c5_i32_9 {handshake.name = "shrui2"} : i32
    %42 = arith.xori %39, %41 {handshake.name = "xori7"} : i32
    %43 = arith.shli %4, %c4_i32_8 {handshake.name = "shli4"} : i32
    %44 = arith.shli %6, %c2_i32_7 {handshake.name = "shli5"} : i32
    %45 = arith.xori %43, %44 {handshake.name = "xori8"} : i32
    %46 = arith.xori %45, %38 {handshake.name = "xori9"} : i32
    %47 = arith.addi %42, %46 {handshake.name = "addi10"} : i32
    %48 = arith.addi %47, %c1_i32_10 {handshake.name = "addi11"} : i32
    cf.br ^bb8(%48 : i32) {handshake.name = "br1"}
  ^bb8(%49: i32):  // 3 preds: ^bb2, ^bb6, ^bb7
    %c1_i32_11 = arith.constant {handshake.name = "constant26"} 1 : i32
    %50 = arith.addi %6, %c1_i32_11 {handshake.name = "addi12"} : i32
    %51 = arith.cmpi ne, %6, %1 {handshake.name = "cmpi6"} : i32
    cf.cond_br %51, ^bb2(%50, %49 : i32, i32), ^bb9(%49 : i32) {handshake.name = "cond_br6"}
  ^bb9(%52: i32):  // 2 preds: ^bb1, ^bb8
    %c1_i32_12 = arith.constant {handshake.name = "constant27"} 1 : i32
    %53 = arith.addi %4, %c1_i32_12 {handshake.name = "addi13"} : i32
    %54 = arith.cmpi ne, %4, %2 {handshake.name = "cmpi7"} : i32
    cf.cond_br %54, ^bb1(%52, %53 : i32, i32), ^bb10(%52 : i32) {handshake.name = "cond_br7"}
  ^bb10(%55: i32):  // 2 preds: ^bb0, ^bb9
    return {handshake.name = "return0"} %55 : i32
  }
}

