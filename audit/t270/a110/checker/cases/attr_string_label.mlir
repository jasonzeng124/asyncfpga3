module {
  func.func @k(%arg0: i32, %arg1: i32) -> i32 {
    cf.cond_br %5, ^bb3(%a : i32), ^bb4(%b : i32) {note = "to ^bb3"}
  }
}
