module {
  func.func @fir(%arg0: memref<1000xi32> {handshake.arg_name = "di"}, %arg1: memref<1000xi32> {handshake.arg_name = "idx"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32, %c0_i32 : i32, i32) {handshake.name = "br0"}
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb1
    %c1000_i32 = arith.constant {handshake.name = "constant6"} 1000 : i32
    %c2_i32 = arith.constant {handshake.name = "constant7"} 2 : i32
    %c1_i32 = arith.constant {handshake.name = "constant8"} 1 : i32
    %c999_i32 = arith.constant {handshake.name = "constant9"} 999 : i32
    %c998_i32 = arith.constant {handshake.name = "constant10"} 998 : i32
    %2 = arith.extui %0 {handshake.name = "extui0"} : i32 to i64
    %3 = arith.index_cast %2 {handshake.name = "index_cast0"} : i64 to index
    %4 = memref.load %arg1[%3] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<1000xi32>
    %5 = arith.subi %c999_i32, %0 {handshake.name = "subi0"} : i32
    %6 = arith.extui %5 {handshake.name = "extui1"} : i32 to i64
    %7 = arith.index_cast %6 {handshake.name = "index_cast1"} : i64 to index
    %8 = memref.load %arg0[%7] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : memref<1000xi32>
    %9 = arith.muli %4, %8 {handshake.name = "muli0"} : i32
    %10 = arith.addi %1, %9 {handshake.name = "addi0"} : i32
    %11 = arith.addi %0, %c1_i32 {handshake.name = "addi1"} : i32
    %12 = arith.extui %11 {handshake.name = "extui2"} : i32 to i64
    %13 = arith.index_cast %12 {handshake.name = "index_cast2"} : i64 to index
    %14 = memref.load %arg1[%13] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<1000xi32>
    %15 = arith.subi %c998_i32, %0 {handshake.name = "subi1"} : i32
    %16 = arith.extui %15 {handshake.name = "extui3"} : i32 to i64
    %17 = arith.index_cast %16 {handshake.name = "index_cast3"} : i64 to index
    %18 = memref.load %arg0[%17] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : memref<1000xi32>
    %19 = arith.muli %14, %18 {handshake.name = "muli1"} : i32
    %20 = arith.addi %10, %19 {handshake.name = "addi2"} : i32
    %21 = arith.addi %0, %c2_i32 {handshake.name = "addi3"} : i32
    %22 = arith.cmpi ult, %21, %c1000_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %22, ^bb1(%21, %20 : i32, i32), ^bb2(%20 : i32) {handshake.name = "cond_br0"}
  ^bb2(%23: i32):  // pred: ^bb1
    return {handshake.name = "return0"} %23 : i32
  }
}

