module {
  func.func @stencil_2d(%arg0: memref<900xi32> {handshake.arg_name = "orig"}, %arg1: memref<10xi32> {handshake.arg_name = "filter"}, %arg2: memref<900xi32> {handshake.arg_name = "sol"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32 : i32) {handshake.name = "br0"}
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb6
    %c0_i32_0 = arith.constant {handshake.name = "constant7"} 0 : i32
    cf.br ^bb2(%c0_i32_0, %c0_i32_0 : i32, i32) {handshake.name = "br1"}
  ^bb2(%1: i32, %2: i32):  // 2 preds: ^bb1, ^bb5
    %c2_i32 = arith.constant {handshake.name = "constant8"} 2 : i32
    %c1_i32 = arith.constant {handshake.name = "constant9"} 1 : i32
    %c3_i32 = arith.constant {handshake.name = "constant10"} 3 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant11"} 0 : i32
    %c4_i32 = arith.constant {handshake.name = "constant12"} 4 : i32
    %3 = arith.shli %1, %c1_i32 {handshake.name = "shli0"} : i32
    %4 = arith.addi %1, %3 {handshake.name = "addi11"} : i32
    %5 = arith.shli %1, %c1_i32 {handshake.name = "shli1"} : i32
    %6 = arith.shli %1, %c2_i32 {handshake.name = "shli2"} : i32
    %7 = arith.addi %5, %6 {handshake.name = "addi12"} : i32
    %8 = arith.shli %1, %c3_i32 {handshake.name = "shli3"} : i32
    %9 = arith.shli %1, %c4_i32 {handshake.name = "shli4"} : i32
    %10 = arith.addi %8, %9 {handshake.name = "addi13"} : i32
    %11 = arith.addi %7, %10 {handshake.name = "addi14"} : i32
    %12 = arith.addi %11, %0 {handshake.name = "addi0"} : i32
    cf.br ^bb3(%c0_i32_1, %2 : i32, i32) {handshake.name = "br2"}
  ^bb3(%13: i32, %14: i32):  // 2 preds: ^bb2, ^bb4
    %c1_i32_2 = arith.constant {handshake.name = "constant13"} 1 : i32
    %c3_i32_3 = arith.constant {handshake.name = "constant14"} 3 : i32
    %15 = arith.addi %4, %13 {handshake.name = "addi1"} : i32
    %16 = arith.extui %15 {handshake.name = "extui0"} : i32 to i64
    %17 = arith.index_cast %16 {handshake.name = "index_cast0"} : i64 to index
    %18 = memref.load %arg1[%17] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<10xi32>
    %19 = arith.addi %12, %13 {handshake.name = "addi2"} : i32
    %20 = arith.extui %19 {handshake.name = "extui1"} : i32 to i64
    %21 = arith.index_cast %20 {handshake.name = "index_cast1"} : i64 to index
    %22 = memref.load %arg0[%21] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : memref<900xi32>
    %23 = arith.muli %18, %22 {handshake.name = "muli2"} : i32
    %24 = arith.addi %14, %23 {handshake.name = "addi3"} : i32
    %25 = arith.addi %13, %c1_i32_2 {handshake.name = "addi4"} : i32
    %26 = arith.cmpi ult, %25, %c3_i32_3 {handshake.name = "cmpi0"} : i32
    cf.cond_br %26, ^bb4, ^bb5(%24 : i32) {handshake.name = "cond_br0"}
  ^bb4:  // pred: ^bb3
    %c2_i32_4 = arith.constant {handshake.name = "constant15"} 2 : i32
    %27 = arith.addi %4, %25 {handshake.name = "addi5"} : i32
    %28 = arith.extui %27 {handshake.name = "extui2"} : i32 to i64
    %29 = arith.index_cast %28 {handshake.name = "index_cast2"} : i64 to index
    %30 = memref.load %arg1[%29] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<10xi32>
    %31 = arith.addi %12, %25 {handshake.name = "addi6"} : i32
    %32 = arith.extui %31 {handshake.name = "extui3"} : i32 to i64
    %33 = arith.index_cast %32 {handshake.name = "index_cast3"} : i64 to index
    %34 = memref.load %arg0[%33] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : memref<900xi32>
    %35 = arith.muli %30, %34 {handshake.name = "muli3"} : i32
    %36 = arith.addi %24, %35 {handshake.name = "addi7"} : i32
    %37 = arith.addi %13, %c2_i32_4 {handshake.name = "addi8"} : i32
    cf.br ^bb3(%37, %36 : i32, i32) {handshake.name = "br3"}
  ^bb5(%38: i32):  // pred: ^bb3
    %c1_i32_5 = arith.constant {handshake.name = "constant16"} 1 : i32
    %c3_i32_6 = arith.constant {handshake.name = "constant17"} 3 : i32
    %39 = arith.addi %1, %c1_i32_5 {handshake.name = "addi9"} : i32
    %40 = arith.cmpi ne, %39, %c3_i32_6 {handshake.name = "cmpi1"} : i32
    cf.cond_br %40, ^bb2(%39, %38 : i32, i32), ^bb6(%38 : i32) {handshake.name = "cond_br1"}
  ^bb6(%41: i32):  // pred: ^bb5
    %c28_i32 = arith.constant {handshake.name = "constant18"} 28 : i32
    %c1_i32_7 = arith.constant {handshake.name = "constant19"} 1 : i32
    %42 = arith.extui %0 {handshake.name = "extui4"} : i32 to i64
    %43 = arith.index_cast %42 {handshake.name = "index_cast4"} : i64 to index
    memref.store %41, %arg2[%43] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : memref<900xi32>
    %44 = arith.addi %0, %c1_i32_7 {handshake.name = "addi10"} : i32
    %45 = arith.cmpi ne, %44, %c28_i32 {handshake.name = "cmpi2"} : i32
    cf.cond_br %45, ^bb1(%44 : i32), ^bb7(%41 : i32) {handshake.name = "cond_br2"}
  ^bb7(%46: i32):  // pred: ^bb6
    return {handshake.name = "return0"} %46 : i32
  }
}

