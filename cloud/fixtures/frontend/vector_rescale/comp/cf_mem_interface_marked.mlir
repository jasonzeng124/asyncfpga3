module {
  func.func @vector_rescale(%arg0: memref<1000xi32> {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "c"}) {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32 : i32) {handshake.name = "br0"}
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb1
    %c1000_i32 = arith.constant {handshake.name = "constant4"} 1000 : i32
    %c2_i32 = arith.constant {handshake.name = "constant5"} 2 : i32
    %c1_i32 = arith.constant {handshake.name = "constant6"} 1 : i32
    %1 = arith.extui %0 {handshake.name = "extui0"} : i32 to i64
    %2 = arith.index_cast %1 {handshake.name = "index_cast0"} : i64 to index
    %3 = memref.load %arg0[%2] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<1000xi32>
    %4 = arith.muli %3, %arg1 {handshake.name = "muli0"} : i32
    %5 = arith.extui %0 {handshake.name = "extui1"} : i32 to i64
    %6 = arith.index_cast %5 {handshake.name = "index_cast1"} : i64 to index
    memref.store %4, %arg0[%6] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : memref<1000xi32>
    %7 = arith.addi %0, %c1_i32 {handshake.name = "addi0"} : i32
    %8 = arith.extui %7 {handshake.name = "extui2"} : i32 to i64
    %9 = arith.index_cast %8 {handshake.name = "index_cast2"} : i64 to index
    %10 = memref.load %arg0[%9] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<1000xi32>
    %11 = arith.muli %10, %arg1 {handshake.name = "muli1"} : i32
    %12 = arith.extui %7 {handshake.name = "extui3"} : i32 to i64
    %13 = arith.index_cast %12 {handshake.name = "index_cast3"} : i64 to index
    memref.store %11, %arg0[%13] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : memref<1000xi32>
    %14 = arith.addi %0, %c2_i32 {handshake.name = "addi1"} : i32
    %15 = arith.cmpi ult, %14, %c1000_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %15, ^bb1(%14 : i32), ^bb2 {handshake.name = "cond_br0"}
  ^bb2:  // pred: ^bb1
    return {handshake.name = "return0"}
  }
}

