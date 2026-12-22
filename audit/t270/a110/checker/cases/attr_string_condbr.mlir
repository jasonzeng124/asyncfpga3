module {
  func.func @k(%arg0: i32, %arg1: i32) -> i32 {
    %x = arith.addi %a, %b {note = "cf.cond_br"} : i32
  }
}
