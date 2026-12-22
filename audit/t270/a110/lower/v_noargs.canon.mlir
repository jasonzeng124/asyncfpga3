module {
  func.func @k(%arg0: i32 {handshake.arg_name = "p"}, %arg1: i32 {handshake.arg_name = "q"}) -> i32 {
    %0 = arith.addi %arg0, %arg1 {handshake.name = "addi0"} : i32
    return {handshake.name = "return0"} %0 : i32
  }
}

