module {
  func.func @k(%arg0: i32, %arg1: i32) -> i32 {
    "cf.cond_br"(%5, %a, %b) [^bb3, ^bb4] <{operandSegmentSizes = array<i32: 1, 1, 1>}> : (i1, i32, i32) -> ()
  }
}
