func.func @t3(%c: i1, %d: i1, %x: i32, %y: i32) -> i32 {
  cf.cond_br %d, ^bx, ^by
^bx:
  cf.cond_br %c, ^e1, ^s(%x : i32)
^e1:
  %z = arith.addi %y, %x : i32
  cf.br ^s(%z : i32)
^by:
  cf.br ^s(%x : i32)
^s(%v: i32):
  return %v : i32
}
