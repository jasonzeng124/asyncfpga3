module {
  func.func @fold64(%arg0: i64 {handshake.arg_name = "v"}) -> i32 {
    %c255_i32 = arith.constant {handshake.name = "constant0"} 255 : i32
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %c81985529216486895_i64 = arith.constant {handshake.name = "constant4"} 81985529216486895 : i64
    %0 = arith.trunci %arg0 {handshake.name = "trunci0"} : i64 to i32
    %1 = arith.andi %0, %c255_i32 {handshake.name = "andi0"} : i32
    %2 = arith.cmpi ugt, %1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %2, ^bb1, ^bb6(%c81985529216486895_i64 : i64) {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c0_i64 = arith.constant {handshake.name = "constant11"} 0 : i64
    %c81985529216486895_i64_0 = arith.constant {handshake.name = "constant12"} 81985529216486895 : i64
    %c1_i32 = arith.constant {handshake.name = "constant13"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant14"} -1 : i32
    %3 = arith.addi %1, %c-1_i32 {handshake.name = "addi0"} : i32
    %4 = arith.andi %1, %c1_i32 {handshake.name = "andi1"} : i32
    %5 = arith.cmpi ult, %3, %c1_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %5, ^bb4(%c0_i64, %arg0, %c81985529216486895_i64_0 : i64, i64, i64), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c81985529216486895_i64_1 = arith.constant {handshake.name = "constant15"} 81985529216486895 : i64
    %c0_i32_2 = arith.constant {handshake.name = "constant16"} 0 : i32
    %6 = arith.subi %1, %4 {handshake.name = "subi0"} : i32
    cf.br ^bb3(%c0_i32_2, %arg0, %c81985529216486895_i64_1 : i32, i64, i64) {handshake.name = "br0"}
  ^bb3(%7: i32, %8: i64, %9: i64):  // 2 preds: ^bb2, ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant17"} 2 : i32
    %c11_i64 = arith.constant {handshake.name = "constant18"} 11 : i64
    %c3_i64 = arith.constant {handshake.name = "constant19"} 3 : i64
    %c7_i64 = arith.constant {handshake.name = "constant20"} 7 : i64
    %10 = arith.shli %9, %c7_i64 {handshake.name = "shli0"} : i64
    %11 = arith.xori %8, %10 {handshake.name = "xori0"} : i64
    %12 = arith.addi %9, %11 {handshake.name = "addi1"} : i64
    %13 = arith.cmpi ult, %12, %8 {handshake.name = "cmpi2"} : i64
    %14 = arith.shrui %8, %c3_i64 {handshake.name = "shrui0"} : i64
    %15 = arith.addi %12, %14 {handshake.name = "addi2"} : i64
    %16 = arith.select %13, %15, %12 {handshake.name = "select0"} : i64
    %17 = arith.shrui %8, %c11_i64 {handshake.name = "shrui1"} : i64
    %18 = arith.xori %8, %17 {handshake.name = "xori1"} : i64
    %19 = arith.shli %16, %c7_i64 {handshake.name = "shli1"} : i64
    %20 = arith.xori %18, %19 {handshake.name = "xori2"} : i64
    %21 = arith.addi %16, %20 {handshake.name = "addi3"} : i64
    %22 = arith.cmpi ult, %21, %18 {handshake.name = "cmpi3"} : i64
    %23 = arith.shrui %18, %c3_i64 {handshake.name = "shrui2"} : i64
    %24 = arith.addi %21, %23 {handshake.name = "addi4"} : i64
    %25 = arith.select %22, %24, %21 {handshake.name = "select1"} : i64
    %26 = arith.shrui %18, %c11_i64 {handshake.name = "shrui3"} : i64
    %27 = arith.xori %18, %26 {handshake.name = "xori3"} : i64
    %28 = arith.addi %7, %c2_i32 {handshake.name = "addi5"} : i32
    %29 = arith.cmpi ne, %28, %6 {handshake.name = "cmpi4"} : i32
    cf.cond_br %29, ^bb3(%28, %27, %25 : i32, i64, i64), ^bb4(%25, %27, %25 : i64, i64, i64) {handshake.name = "cond_br2"}
  ^bb4(%30: i64, %31: i64, %32: i64):  // 2 preds: ^bb1, ^bb3
    %c0_i32_3 = arith.constant {handshake.name = "constant21"} 0 : i32
    %33 = arith.cmpi ne, %4, %c0_i32_3 {handshake.name = "cmpi5"} : i32
    cf.cond_br %33, ^bb5, ^bb6(%30 : i64) {handshake.name = "cond_br3"}
  ^bb5:  // pred: ^bb4
    %c3_i64_4 = arith.constant {handshake.name = "constant22"} 3 : i64
    %c7_i64_5 = arith.constant {handshake.name = "constant23"} 7 : i64
    %34 = arith.shli %32, %c7_i64_5 {handshake.name = "shli2"} : i64
    %35 = arith.xori %31, %34 {handshake.name = "xori4"} : i64
    %36 = arith.addi %32, %35 {handshake.name = "addi6"} : i64
    %37 = arith.cmpi ult, %36, %31 {handshake.name = "cmpi6"} : i64
    %38 = arith.shrui %31, %c3_i64_4 {handshake.name = "shrui4"} : i64
    %39 = arith.addi %36, %38 {handshake.name = "addi7"} : i64
    %40 = arith.select %37, %39, %36 {handshake.name = "select2"} : i64
    cf.br ^bb6(%40 : i64) {handshake.name = "br1"}
  ^bb6(%41: i64):  // 3 preds: ^bb0, ^bb4, ^bb5
    %c32_i64 = arith.constant {handshake.name = "constant24"} 32 : i64
    %42 = arith.shrui %41, %c32_i64 {handshake.name = "shrui5"} : i64
    %43 = arith.xori %41, %42 {handshake.name = "xori5"} : i64
    %44 = arith.trunci %43 {handshake.name = "trunci1"} : i64 to i32
    return {handshake.name = "return0"} %44 : i32
  }
}

