module {
  func.func @while_loop_3(%arg0: memref<100xi32>, %arg1: i32) {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %true = arith.constant true
    %c2_i32 = arith.constant 2 : i32
    cf.br ^bb1(%c0_i32 : i32)
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb1
    %1 = arith.muli %0, %0 : i32
    %2 = arith.cmpi slt, %1, %arg1 : i32
    %3 = arith.addi %0, %c1_i32 : i32
    %4 = arith.xori %2, %true : i1
    %5 = arith.muli %3, %3 : i32
    %6 = arith.cmpi slt, %5, %arg1 : i32
    %7 = arith.addi %0, %c2_i32 : i32
    %8 = arith.xori %6, %true : i1
    %9 = arith.ori %4, %8 : i1
    %10 = arith.select %4, %0, %3 : i32
    cf.cond_br %9, ^bb2(%10 : i32), ^bb1(%7 : i32)
  ^bb2(%11: i32):  // pred: ^bb1
    %c0 = arith.constant 0 : index
    memref.store %11, %arg0[%c0] {handshake.name = "store0"} : memref<100xi32>
    return
  }
}
