module {
  func.func @fold64(%arg0: i64 {handshake.arg_name = "v"}) -> i32 {
    %c255_i32 = arith.constant {handshake.name = "constant0"} 255 : i32
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %c81985529216486895_i64 = arith.constant {handshake.name = "constant5"} 81985529216486895 : i64
    %0 = arith.trunci %arg0 {handshake.name = "trunci0"} : i64 to i32
    %1 = arith.andi %0, %c255_i32 {handshake.name = "andi0"} : i32
    %2 = arith.cmpi ugt, %1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %2, ^bb1, ^bb6(%c81985529216486895_i64 : i64) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c0_i64 = arith.constant {handshake.name = "constant12"} 0 : i64
    %c81985529216486895_i64_0 = arith.constant {handshake.name = "constant13"} 81985529216486895 : i64
    %c1_i32 = arith.constant {handshake.name = "constant14"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant15"} -1 : i32
    %3 = arith.addi %1, %c-1_i32 {handshake.name = "addi0"} : i32
    %4 = arith.andi %1, %c1_i32 {handshake.name = "andi1"} : i32
    %5 = arith.cmpi ult, %3, %c1_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %5, ^bb4(%c0_i64, %arg0, %c81985529216486895_i64_0 : i64, i64, i64), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c81985529216486895_i64_1 = arith.constant {handshake.name = "constant16"} 81985529216486895 : i64
    %c-2_i32 = arith.constant {handshake.name = "constant17"} -2 : i32
    %c0_i32_2 = arith.constant {handshake.name = "constant18"} 0 : i32
    %6 = arith.subi %1, %4 {handshake.name = "subi0"} : i32
    %7 = arith.addi %6, %c-2_i32 {handshake.name = "addi1"} : i32
    cf.br ^bb3(%c0_i32_2, %arg0, %c81985529216486895_i64_1 : i32, i64, i64) {handshake.name = "br0"}
  ^bb3(%8: i32, %9: i64, %10: i64):  // 2 preds: ^bb2, ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant19"} 2 : i32
    %c11_i64 = arith.constant {handshake.name = "constant20"} 11 : i64
    %c3_i64 = arith.constant {handshake.name = "constant21"} 3 : i64
    %c7_i64 = arith.constant {handshake.name = "constant22"} 7 : i64
    %11 = arith.shli %10, %c7_i64 {handshake.name = "shli0"} : i64
    %12 = arith.xori %9, %11 {handshake.name = "xori0"} : i64
    %13 = arith.addi %10, %12 {handshake.name = "addi2"} : i64
    %14 = arith.cmpi ult, %13, %9 {handshake.name = "cmpi2"} : i64
    %15 = arith.shrui %9, %c3_i64 {handshake.name = "shrui0"} : i64
    %16 = arith.addi %13, %15 {handshake.name = "addi3"} : i64
    %17 = arith.select %14, %16, %13 {handshake.name = "select0"} : i64
    %18 = arith.shrui %9, %c11_i64 {handshake.name = "shrui1"} : i64
    %19 = arith.xori %9, %18 {handshake.name = "xori1"} : i64
    %20 = arith.shli %17, %c7_i64 {handshake.name = "shli1"} : i64
    %21 = arith.xori %19, %20 {handshake.name = "xori2"} : i64
    %22 = arith.addi %17, %21 {handshake.name = "addi4"} : i64
    %23 = arith.cmpi ult, %22, %19 {handshake.name = "cmpi3"} : i64
    %24 = arith.shrui %19, %c3_i64 {handshake.name = "shrui2"} : i64
    %25 = arith.addi %22, %24 {handshake.name = "addi5"} : i64
    %26 = arith.select %23, %25, %22 {handshake.name = "select1"} : i64
    %27 = arith.shrui %19, %c11_i64 {handshake.name = "shrui3"} : i64
    %28 = arith.xori %19, %27 {handshake.name = "xori3"} : i64
    %29 = arith.addi %8, %c2_i32 {handshake.name = "addi6"} : i32
    %30 = arith.cmpi ne, %8, %7 {handshake.name = "cmpi4"} : i32
    cf.cond_br %30, ^bb3(%29, %28, %26 : i32, i64, i64), ^bb4(%26, %28, %26 : i64, i64, i64) {handshake.name = "cond_br2"}
  ^bb4(%31: i64, %32: i64, %33: i64):  // 2 preds: ^bb1, ^bb3
    %c0_i32_3 = arith.constant {handshake.name = "constant23"} 0 : i32
    %34 = arith.cmpi ne, %4, %c0_i32_3 {handshake.name = "cmpi5"} : i32
    cf.cond_br %34, ^bb5, ^bb6(%31 : i64) {handshake.name = "cond_br3"}
  ^bb5:  // pred: ^bb4
    %c3_i64_4 = arith.constant {handshake.name = "constant24"} 3 : i64
    %c7_i64_5 = arith.constant {handshake.name = "constant25"} 7 : i64
    %35 = arith.shli %33, %c7_i64_5 {handshake.name = "shli2"} : i64
    %36 = arith.xori %32, %35 {handshake.name = "xori4"} : i64
    %37 = arith.addi %33, %36 {handshake.name = "addi7"} : i64
    %38 = arith.cmpi ult, %37, %32 {handshake.name = "cmpi6"} : i64
    %39 = arith.shrui %32, %c3_i64_4 {handshake.name = "shrui4"} : i64
    %40 = arith.addi %37, %39 {handshake.name = "addi8"} : i64
    %41 = arith.select %38, %40, %37 {handshake.name = "select2"} : i64
    cf.br ^bb6(%41 : i64) {handshake.name = "br1"}
  ^bb6(%42: i64):  // 3 preds: ^bb0, ^bb4, ^bb5
    %c32_i64 = arith.constant {handshake.name = "constant26"} 32 : i64
    %43 = arith.shrui %42, %c32_i64 {handshake.name = "shrui5"} : i64
    %44 = arith.xori %42, %43 {handshake.name = "xori5"} : i64
    %45 = arith.trunci %44 {handshake.name = "trunci1"} : i64 to i32
    return {handshake.name = "return0"} %45 : i32
  }
}

