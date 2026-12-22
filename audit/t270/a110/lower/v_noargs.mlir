module {
  func.func @k(%arg0: i32 {handshake.arg_name = "p"}, %arg1: i32 {handshake.arg_name = "q"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %0 = arith.cmpi eq, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1, ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // 2 preds: ^bb0, ^bb0
    %1 = arith.addi %arg0, %arg1 {handshake.name = "addi0"} : i32
    return {handshake.name = "return0"} %1 : i32
  }
}
