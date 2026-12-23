func.func @t1(%c: i1, %d: i1, %x: i32, %y: i32) -> i32 {
  cf.cond_br %d, ^bx, ^by
^bx:
  cf.cond_br %c, ^e1, ^s(%x : i32)
^e1:
  cf.br ^s(%y : i32)
^by:
  cf.br ^s(%x : i32)
^s(%v: i32):
  return %v : i32
}
