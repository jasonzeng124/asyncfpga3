module {
  func.func @k(%arg0: i32, %arg1: i32) -> i32 {
    cf.cond_br %5, ^bb3, ^bb4 ; cf.cond_br %6, ^bb5(%a : i32), ^bb5(%b : i32)
  }
}
