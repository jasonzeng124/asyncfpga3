module {
  func.func @k(%arg0: i32, %arg1: i32) -> i32 {
    %r = scf.execute_region -> i32 {
      cf.cond_br %5, ^bb1(%a : i32), ^bb1(%b : i32)
    ^bb1(%z: i32):
      scf.yield %z : i32
    }
  }
}
