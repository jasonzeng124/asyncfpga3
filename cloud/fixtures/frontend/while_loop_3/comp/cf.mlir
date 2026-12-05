module {
  func.func @while_loop_3(%arg0: memref<100xi32>, %arg1: i32) {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %false = arith.constant false
    cf.br ^bb1(%c0_i32 : i32)
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb1
    %1 = arith.muli %0, %0 : i32
    %2 = arith.cmpi slt, %1, %arg1 : i32
    %3 = arith.addi %0, %c1_i32 : i32
    %4 = arith.muli %3, %3 : i32
    %5 = arith.cmpi slt, %4, %arg1 : i32
    %6 = arith.addi %3, %c1_i32 : i32
    %7 = arith.select %2, %3, %0 : i32
    %8 = arith.select %2, %6, %3 : i32
    %9 = arith.select %2, %5, %false : i1
    %10 = arith.muli %6, %6 : i32
    %11 = arith.cmpi slt, %10, %arg1 : i32
    %12 = arith.addi %6, %c1_i32 : i32
    %13 = arith.select %9, %6, %7 : i32
    %14 = arith.select %9, %12, %8 : i32
    %15 = arith.select %9, %11, %false : i1
    %16 = arith.muli %12, %12 : i32
    %17 = arith.cmpi slt, %16, %arg1 : i32
    %18 = arith.addi %12, %c1_i32 : i32
    %19 = arith.select %15, %12, %13 : i32
    %20 = arith.select %15, %18, %14 : i32
    %21 = arith.select %15, %17, %false : i1
    cf.cond_br %21, ^bb1(%20 : i32), ^bb2(%19 : i32)
  ^bb2(%22: i32):  // pred: ^bb1
    %c0 = arith.constant 0 : index
    memref.store %22, %arg0[%c0] {handshake.name = "store0"} : memref<100xi32>
    return
  }
}
