module {
  func.func @while_loop_3(%arg0: memref<100xi32> {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "bound"}) {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32 : i32) {handshake.name = "br0"}
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb1
    %c2_i32 = arith.constant {handshake.name = "constant2"} 2 : i32
    %c1_i32 = arith.constant {handshake.name = "constant5"} 1 : i32
    %1 = arith.muli %0, %0 {handshake.name = "muli0"} : i32
    %2 = arith.addi %0, %c1_i32 {handshake.name = "addi0"} : i32
    %3 = arith.cmpi sge, %1, %arg1 {handshake.name = "cmpi0"} : i32
    %4 = arith.muli %2, %2 {handshake.name = "muli1"} : i32
    %5 = arith.addi %0, %c2_i32 {handshake.name = "addi1"} : i32
    %6 = arith.cmpi sge, %4, %arg1 {handshake.name = "cmpi1"} : i32
    %7 = arith.ori %3, %6 {handshake.name = "ori0"} : i1
    %8 = arith.select %3, %0, %2 {handshake.name = "select0"} : i32
    cf.cond_br %7, ^bb2(%8 : i32), ^bb1(%5 : i32) {handshake.name = "cond_br0"}
  ^bb2(%9: i32):  // pred: ^bb1
    %c0 = arith.constant {handshake.name = "constant6"} 0 : index
    memref.store %9, %arg0[%c0] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : memref<100xi32>
    return {handshake.name = "return0"}
  }
}

