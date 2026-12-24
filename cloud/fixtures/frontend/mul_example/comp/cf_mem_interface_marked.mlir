module {
  func.func @mul_example(%arg0: memref<100xi32> {handshake.arg_name = "a"}) {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32 : i32) {handshake.name = "br0"}
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb1
    %c100_i32 = arith.constant {handshake.name = "constant4"} 100 : i32
    %c2_i32 = arith.constant {handshake.name = "constant5"} 2 : i32
    %c1_i32 = arith.constant {handshake.name = "constant6"} 1 : i32
    %1 = arith.extui %0 {handshake.name = "extui0"} : i32 to i64
    %2 = arith.index_cast %1 {handshake.name = "index_cast0"} : i64 to index
    %3 = memref.load %arg0[%2] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<100xi32>
    %4 = arith.muli %3, %3 {handshake.name = "muli0"} : i32
    %5 = arith.muli %4, %3 {handshake.name = "muli1"} : i32
    %6 = arith.extui %0 {handshake.name = "extui1"} : i32 to i64
    %7 = arith.index_cast %6 {handshake.name = "index_cast1"} : i64 to index
    memref.store %5, %arg0[%7] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : memref<100xi32>
    %8 = arith.addi %0, %c1_i32 {handshake.name = "addi0"} : i32
    %9 = arith.extui %8 {handshake.name = "extui2"} : i32 to i64
    %10 = arith.index_cast %9 {handshake.name = "index_cast2"} : i64 to index
    %11 = memref.load %arg0[%10] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<100xi32>
    %12 = arith.muli %11, %11 {handshake.name = "muli2"} : i32
    %13 = arith.muli %12, %11 {handshake.name = "muli3"} : i32
    %14 = arith.extui %8 {handshake.name = "extui3"} : i32 to i64
    %15 = arith.index_cast %14 {handshake.name = "index_cast3"} : i64 to index
    memref.store %13, %arg0[%15] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : memref<100xi32>
    %16 = arith.addi %0, %c2_i32 {handshake.name = "addi1"} : i32
    %17 = arith.cmpi ult, %16, %c100_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %17, ^bb1(%16 : i32), ^bb2 {handshake.name = "cond_br0"}
  ^bb2:  // pred: ^bb1
    return {handshake.name = "return0"}
  }
}

