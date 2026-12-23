func.func @t4(%c: i1, %d: i1, %x: i32) -> i32 {
  cf.cond_br %d, ^bx, ^by
^bx:
  cf.cond_br %c, ^e1, ^s(%x : i32)
^e1:
  %k = arith.constant 7 : i32
  %z = arith.addi %k, %k : i32
  cf.br ^s(%z : i32)
^by:
  cf.br ^s(%x : i32)
^s(%v: i32):
  return %v : i32
}
