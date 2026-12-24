module {
  func.func @edn_fir(%arg0: memref<100xi16> {handshake.arg_name = "array1"}, %arg1: memref<50xi16> {handshake.arg_name = "coeff"}, %arg2: memref<50xi32> {handshake.arg_name = "output"}) {
    %c0_i64 = arith.constant {handshake.name = "constant0"} 0 : i64
    cf.br ^bb1(%c0_i64 : i64) {handshake.name = "br0"}
  ^bb1(%0: i64):  // 2 preds: ^bb0, ^bb3
    %c0_i64_0 = arith.constant {handshake.name = "constant5"} 0 : i64
    cf.br ^bb2(%c0_i64_0, %c0_i64_0 : i64, i64) {handshake.name = "br1"}
  ^bb2(%1: i64, %2: i64):  // 2 preds: ^bb1, ^bb2
    %c50_i64 = arith.constant {handshake.name = "constant6"} 50 : i64
    %c2_i64 = arith.constant {handshake.name = "constant7"} 2 : i64
    %c1_i64 = arith.constant {handshake.name = "constant8"} 1 : i64
    %3 = arith.addi %0, %2 {handshake.name = "addi0"} : i64
    %4 = arith.index_cast %3 {handshake.name = "index_cast0"} : i64 to index
    %5 = memref.load %arg0[%4] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<100xi16>
    %6 = arith.extsi %5 {handshake.name = "extsi0"} : i16 to i32
    %7 = arith.index_cast %2 {handshake.name = "index_cast1"} : i64 to index
    %8 = memref.load %arg1[%7] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : memref<50xi16>
    %9 = arith.extsi %8 {handshake.name = "extsi1"} : i16 to i32
    %10 = arith.muli %6, %9 {handshake.name = "muli0"} : i32
    %11 = arith.extsi %10 {handshake.name = "extsi2"} : i32 to i64
    %12 = arith.addi %1, %11 {handshake.name = "addi1"} : i64
    %13 = arith.addi %2, %c1_i64 {handshake.name = "addi2"} : i64
    %14 = arith.addi %0, %13 {handshake.name = "addi3"} : i64
    %15 = arith.index_cast %14 {handshake.name = "index_cast2"} : i64 to index
    %16 = memref.load %arg0[%15] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<100xi16>
    %17 = arith.extsi %16 {handshake.name = "extsi3"} : i16 to i32
    %18 = arith.index_cast %13 {handshake.name = "index_cast3"} : i64 to index
    %19 = memref.load %arg1[%18] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : memref<50xi16>
    %20 = arith.extsi %19 {handshake.name = "extsi4"} : i16 to i32
    %21 = arith.muli %17, %20 {handshake.name = "muli1"} : i32
    %22 = arith.extsi %21 {handshake.name = "extsi5"} : i32 to i64
    %23 = arith.addi %12, %22 {handshake.name = "addi4"} : i64
    %24 = arith.addi %2, %c2_i64 {handshake.name = "addi5"} : i64
    %25 = arith.cmpi ult, %24, %c50_i64 {handshake.name = "cmpi0"} : i64
    cf.cond_br %25, ^bb2(%23, %24 : i64, i64), ^bb3(%23 : i64) {handshake.name = "cond_br0"}
  ^bb3(%26: i64):  // pred: ^bb2
    %c15_i64 = arith.constant {handshake.name = "constant9"} 15 : i64
    %c50_i64_1 = arith.constant {handshake.name = "constant10"} 50 : i64
    %c1_i64_2 = arith.constant {handshake.name = "constant11"} 1 : i64
    %27 = arith.shrui %26, %c15_i64 {handshake.name = "shrui0"} : i64
    %28 = arith.trunci %27 {handshake.name = "trunci0"} : i64 to i32
    %29 = arith.index_cast %0 {handshake.name = "index_cast4"} : i64 to index
    memref.store %28, %arg2[%29] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : memref<50xi32>
    %30 = arith.addi %0, %c1_i64_2 {handshake.name = "addi6"} : i64
    %31 = arith.cmpi ult, %30, %c50_i64_1 {handshake.name = "cmpi1"} : i64
    cf.cond_br %31, ^bb1(%30 : i64), ^bb4 {handshake.name = "cond_br1"}
  ^bb4:  // pred: ^bb3
    return {handshake.name = "return0"}
  }
}

