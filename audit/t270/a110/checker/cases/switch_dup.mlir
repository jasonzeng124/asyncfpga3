module {
  func.func @k(%arg0: i32, %arg1: i32) -> i32 {
    cf.switch %arg1 : i32, [
      default: ^bb1(%arg0 : i32),
      1: ^bb1(%c7 : i32)
    ]
  }
}
