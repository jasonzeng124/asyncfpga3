module {
  func.func @k(%arg0: i32, %arg1: i32) -> i32 {
    cf.cond_br %5, ^bb1.a(%a : i32), ^bb1.b(%b : i32)
  }
}
