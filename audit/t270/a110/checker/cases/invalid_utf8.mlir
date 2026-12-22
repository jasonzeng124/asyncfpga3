module {
  func.func @k() {
    %s = "x"() {n = "éÿ"} : () -> i32
    cf.cond_br %5, ^bb3, ^bb4
  }
}
