module {
  func.func @k(%arg0: i32 {handshake.arg_name = "p"}, %arg1: i32 {handshake.arg_name = "q"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c7_i32 = arith.constant {handshake.name = "constant1"} 7 : i32
    cf.switch %arg1 : i32, [
      default: ^bb1(%arg0 : i32),
      1: ^bb1(%c7_i32 : i32),
      2: ^bb2
    ] {handshake.name = "switch0"}
  ^bb2:
    cf.br ^bb1(%c0_i32 : i32) {handshake.name = "br0"}
  ^bb1(%2: i32):
    %1 = arith.addi %2, %arg1 {handshake.name = "addi0"} : i32
    return {handshake.name = "return0"} %1 : i32
  }
}
