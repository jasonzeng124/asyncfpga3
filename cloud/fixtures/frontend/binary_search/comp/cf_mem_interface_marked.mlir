module {
  func.func @binary_search(%arg0: i32 {handshake.arg_name = "search"}, %arg1: memref<101xi32> {handshake.arg_name = "a"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32 : i32) {handshake.name = "br0"}
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb1
    %c101_i32 = arith.constant {handshake.name = "constant3"} 101 : i32
    %c2_i32 = arith.constant {handshake.name = "constant6"} 2 : i32
    %1 = arith.extui %0 {handshake.name = "extui0"} : i32 to i64
    %2 = arith.index_cast %1 {handshake.name = "index_cast0"} : i64 to index
    %3 = memref.load %arg1[%2] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<101xi32>
    %4 = arith.cmpi eq, %3, %arg0 {handshake.name = "cmpi0"} : i32
    %5 = arith.addi %0, %c2_i32 {handshake.name = "addi0"} : i32
    %6 = arith.cmpi ult, %5, %c101_i32 {handshake.name = "cmpi1"} : i32
    %7 = arith.cmpi ne, %3, %arg0 {handshake.name = "cmpi5"} : i32
    %8 = arith.andi %7, %6 {handshake.name = "andi0"} : i1
    cf.cond_br %8, ^bb1(%5 : i32), ^bb2 {handshake.name = "cond_br0"}
  ^bb2:  // pred: ^bb1
    %c1_i32 = arith.constant {handshake.name = "constant7"} 1 : i32
    %c-1_i32 = arith.constant {handshake.name = "constant8"} -1 : i32
    %9 = arith.select %4, %0, %c-1_i32 {handshake.name = "select1"} : i32
    cf.br ^bb3(%c1_i32 : i32) {handshake.name = "br1"}
  ^bb3(%10: i32):  // 2 preds: ^bb2, ^bb3
    %c101_i32_0 = arith.constant {handshake.name = "constant9"} 101 : i32
    %c2_i32_1 = arith.constant {handshake.name = "constant10"} 2 : i32
    %11 = arith.extui %10 {handshake.name = "extui1"} : i32 to i64
    %12 = arith.index_cast %11 {handshake.name = "index_cast1"} : i64 to index
    %13 = memref.load %arg1[%12] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : memref<101xi32>
    %14 = arith.cmpi eq, %13, %arg0 {handshake.name = "cmpi2"} : i32
    %15 = arith.addi %10, %c2_i32_1 {handshake.name = "addi1"} : i32
    %16 = arith.cmpi ult, %15, %c101_i32_0 {handshake.name = "cmpi3"} : i32
    %17 = arith.cmpi ne, %13, %arg0 {handshake.name = "cmpi6"} : i32
    %18 = arith.andi %17, %16 {handshake.name = "andi1"} : i1
    cf.cond_br %18, ^bb3(%15 : i32), ^bb4 {handshake.name = "cond_br1"}
  ^bb4:  // pred: ^bb3
    %c-1_i32_2 = arith.constant {handshake.name = "constant11"} -1 : i32
    %19 = arith.select %14, %10, %c-1_i32_2 {handshake.name = "select3"} : i32
    %20 = arith.cmpi eq, %9, %c-1_i32_2 {handshake.name = "cmpi4"} : i32
    %21 = arith.select %20, %19, %9 {handshake.name = "select5"} : i32
    return {handshake.name = "return0"} %21 : i32
  }
}

