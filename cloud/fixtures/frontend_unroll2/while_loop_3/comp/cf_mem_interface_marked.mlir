module {
  func.func @while_loop_3(%arg0: memref<100xi32> {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "bound"}) {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32 : i32) {handshake.name = "br0"}
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb2
    %c1_i32 = arith.constant {handshake.name = "constant4"} 1 : i32
    %1 = arith.muli %0, %0 {handshake.name = "muli0"} : i32
    %2 = arith.cmpi slt, %1, %arg1 {handshake.name = "cmpi0"} : i32
    %3 = arith.addi %0, %c1_i32 {handshake.name = "addi0"} : i32
    cf.cond_br %2, ^bb2, ^bb3(%0 : i32) {handshake.name = "cond_br0"}
  ^bb2:  // pred: ^bb1
    %c2_i32 = arith.constant {handshake.name = "constant5"} 2 : i32
    %4 = arith.muli %3, %3 {handshake.name = "muli1"} : i32
    %5 = arith.cmpi slt, %4, %arg1 {handshake.name = "cmpi1"} : i32
    %6 = arith.addi %0, %c2_i32 {handshake.name = "addi1"} : i32
    cf.cond_br %5, ^bb1(%6 : i32), ^bb3(%3 : i32) {handshake.name = "cond_br1"}
  ^bb3(%7: i32):  // 2 preds: ^bb1, ^bb2
    %c0 = arith.constant {handshake.name = "constant6"} 0 : index
    memref.store %7, %arg0[%c0] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : memref<100xi32>
    return {handshake.name = "return0"}
  }
}

