module {
  func.func @crc32buf(%arg0: memref<256xi8> {handshake.arg_name = "buf"}, %arg1: i64 {handshake.arg_name = "len"}, %arg2: memref<256xi32> {handshake.arg_name = "crc_32_tab"}) -> i32 {
    %c0_i64 = arith.constant {handshake.name = "constant0"} 0 : i64
    %c4294967295_i64 = arith.constant {handshake.name = "constant1"} 4294967295 : i64
    %0 = arith.cmpi eq, %arg1, %c0_i64 {handshake.name = "cmpi0"} : i64
    cf.cond_br %0, ^bb2(%c4294967295_i64 : i64), ^bb1(%c0_i64, %arg1, %c4294967295_i64 : i64, i64, i64) {handshake.name = "cond_br0"}
  ^bb1(%1: i64, %2: i64, %3: i64):  // 2 preds: ^bb0, ^bb1
    %c1_i64 = arith.constant {handshake.name = "constant7"} 1 : i64
    %c-1_i64 = arith.constant {handshake.name = "constant8"} -1 : i64
    %c8_i64 = arith.constant {handshake.name = "constant9"} 8 : i64
    %c0_i64_0 = arith.constant {handshake.name = "constant10"} 0 : i64
    %4 = arith.index_cast %1 {handshake.name = "index_cast0"} : i64 to index
    %5 = memref.load %arg0[%4] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<256xi8>
    %6 = arith.trunci %3 {handshake.name = "trunci0"} : i64 to i8
    %7 = arith.xori %5, %6 {handshake.name = "xori0"} : i8
    %8 = arith.extui %7 {handshake.name = "extui0"} : i8 to i64
    %9 = arith.index_cast %8 {handshake.name = "index_cast1"} : i64 to index
    %10 = memref.load %arg2[%9] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : memref<256xi32>
    %11 = arith.extui %10 {handshake.name = "extui1"} : i32 to i64
    %12 = arith.shrui %3, %c8_i64 {handshake.name = "shrui0"} : i64
    %13 = arith.xori %12, %11 {handshake.name = "xori1"} : i64
    %14 = arith.addi %2, %c-1_i64 {handshake.name = "addi0"} : i64
    %15 = arith.addi %1, %c1_i64 {handshake.name = "addi1"} : i64
    %16 = arith.cmpi eq, %14, %c0_i64_0 {handshake.name = "cmpi1"} : i64
    cf.cond_br %16, ^bb2(%13 : i64), ^bb1(%15, %14, %13 : i64, i64, i64) {handshake.name = "cond_br1"}
  ^bb2(%17: i64):  // 2 preds: ^bb0, ^bb1
    %c-1_i32 = arith.constant {handshake.name = "constant11"} -1 : i32
    %c32_i64 = arith.constant {handshake.name = "constant12"} 32 : i64
    %c-1_i64_1 = arith.constant {handshake.name = "constant13"} -1 : i64
    %18 = arith.xori %17, %c-1_i64_1 {handshake.name = "xori2"} : i64
    %19 = arith.shrui %18, %c32_i64 {handshake.name = "shrui1"} : i64
    %20 = arith.xori %17, %19 {handshake.name = "xori3"} : i64
    %21 = arith.trunci %20 {handshake.name = "trunci1"} : i64 to i32
    %22 = arith.xori %21, %c-1_i32 {handshake.name = "xori4"} : i32
    return {handshake.name = "return0"} %22 : i32
  }
}

