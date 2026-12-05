module {
  func.func @while_loop_3(%arg0: memref<100xi32>, %arg1: i32) {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %c2_i32 = arith.constant 2 : i32
    cf.br ^bb1(%c0_i32 : i32)
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb2
    %1 = arith.muli %0, %0 : i32
    %2 = arith.cmpi slt, %1, %arg1 : i32
    %3 = arith.addi %0, %c1_i32 : i32
    cf.cond_br %2, ^bb2, ^bb3(%0 : i32)
  ^bb2:  // pred: ^bb1
    %4 = arith.muli %3, %3 : i32
    %5 = arith.cmpi slt, %4, %arg1 : i32
    %6 = arith.addi %0, %c2_i32 : i32
    cf.cond_br %5, ^bb1(%6 : i32), ^bb3(%3 : i32)
  ^bb3(%7: i32):  // 2 preds: ^bb1, ^bb2
    %c0 = arith.constant 0 : index
    memref.store %7, %arg0[%c0] {handshake.name = "store0"} : memref<100xi32>
    return
  }
}
