module {
  func.func @k(%arg0: i32, %arg1: i32) -> i32 {
    cf.cond_br %5, ^exit(%a : i32), ^exit(%b : i32)
  }
}
