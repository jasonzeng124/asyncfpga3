module {
  func.func @k(%arg0: i32, %arg1: i32) -> i32 {
    cf.cond_br %5 weights([1, 3]), ^bb3(%a : i32), ^bb3(%b : i32)
  }
}
