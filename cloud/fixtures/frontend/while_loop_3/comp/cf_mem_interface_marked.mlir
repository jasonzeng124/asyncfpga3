module {
  func.func @while_loop_3(%arg0: memref<100xi32> {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "bound"}) {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32 : i32) {handshake.name = "br0"}
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb1
    %c1_i32 = arith.constant {handshake.name = "constant6"} 1 : i32
    %c2_i32 = arith.constant {handshake.name = "constant7"} 2 : i32
    %c3_i32 = arith.constant {handshake.name = "constant8"} 3 : i32
    %c4_i32 = arith.constant {handshake.name = "constant9"} 4 : i32
    %1 = arith.muli %0, %0 {handshake.name = "muli0"} : i32
    %2 = arith.cmpi slt, %1, %arg1 {handshake.name = "cmpi0"} : i32
    %3 = arith.addi %0, %c1_i32 {handshake.name = "addi0"} : i32
    %4 = arith.muli %3, %3 {handshake.name = "muli1"} : i32
    %5 = arith.cmpi slt, %4, %arg1 {handshake.name = "cmpi1"} : i32
    %6 = arith.addi %0, %c2_i32 {handshake.name = "addi1"} : i32
    %7 = arith.select %2, %3, %0 {handshake.name = "select0"} : i32
    %8 = arith.select %2, %6, %3 {handshake.name = "select1"} : i32
    %9 = arith.andi %2, %5 {handshake.name = "andi0"} : i1
    %10 = arith.muli %6, %6 {handshake.name = "muli2"} : i32
    %11 = arith.cmpi slt, %10, %arg1 {handshake.name = "cmpi2"} : i32
    %12 = arith.addi %0, %c3_i32 {handshake.name = "addi2"} : i32
    %13 = arith.select %9, %6, %7 {handshake.name = "select3"} : i32
    %14 = arith.select %9, %12, %8 {handshake.name = "select4"} : i32
    %15 = arith.andi %9, %11 {handshake.name = "andi1"} : i1
    %16 = arith.muli %12, %12 {handshake.name = "muli3"} : i32
    %17 = arith.cmpi slt, %16, %arg1 {handshake.name = "cmpi3"} : i32
    %18 = arith.addi %0, %c4_i32 {handshake.name = "addi3"} : i32
    %19 = arith.select %15, %12, %13 {handshake.name = "select6"} : i32
    %20 = arith.select %15, %18, %14 {handshake.name = "select7"} : i32
    %21 = arith.andi %15, %17 {handshake.name = "andi2"} : i1
    cf.cond_br %21, ^bb1(%20 : i32), ^bb2(%19 : i32) {handshake.name = "cond_br0"}
  ^bb2(%22: i32):  // pred: ^bb1
    %c0 = arith.constant {handshake.name = "constant10"} 0 : index
    memref.store %22, %arg0[%c0] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : memref<100xi32>
    return {handshake.name = "return0"}
  }
}

