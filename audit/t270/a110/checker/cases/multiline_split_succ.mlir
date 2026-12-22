module {
  func.func @k(%arg0: i32, %arg1: i32) -> i32 {
    cf.cond_br %5, ^bb3(%a : i32),
        ^bb3(%b : i32) {handshake.name = "cond_br2"}
  }
}
