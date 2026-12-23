func.func @t2(%c: i1, %x: i32, %y: i32) -> i32 {
  cf.cond_br %c, ^e1, ^s(%x : i32)
^e1:
  cf.br ^s(%y : i32)
^s(%v: i32):
  return %v : i32
}
