module {
  func.func @iterative_sqrt(%arg0: i32 {handshake.arg_name = "n"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %0 = arith.cmpi slt, %arg0, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb5(%arg0 : i32), ^bb1(%arg0, %c0_i32 : i32, i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb4
    %c1_i32 = arith.constant {handshake.name = "constant3"} 1 : i32
    %3 = arith.addi %2, %1 {handshake.name = "addi0"} : i32
    %4 = arith.shrsi %3, %c1_i32 {handshake.name = "shrsi0"} : i32
    %5 = arith.muli %4, %4 {handshake.name = "muli0"} : i32
    %6 = arith.cmpi eq, %5, %arg0 {handshake.name = "cmpi1"} : i32
    cf.cond_br %6, ^bb5(%4 : i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c-1_i32 = arith.constant {handshake.name = "constant4"} -1 : i32
    %c1_i32_0 = arith.constant {handshake.name = "constant5"} 1 : i32
    %7 = arith.muli %4, %4 {handshake.name = "muli1"} : i32
    %8 = arith.cmpi slt, %7, %arg0 {handshake.name = "cmpi2"} : i32
    %9 = arith.addi %4, %c1_i32_0 {handshake.name = "addi1"} : i32
    %10 = arith.addi %4, %c-1_i32 {handshake.name = "addi2"} : i32
    %11 = arith.select %8, %9, %2 {handshake.name = "select0"} : i32
    %12 = arith.select %8, %1, %10 {handshake.name = "select1"} : i32
    %13 = arith.cmpi sgt, %11, %12 {handshake.name = "cmpi3"} : i32
    cf.cond_br %13, ^bb5(%12 : i32), ^bb3 {handshake.name = "cond_br2"}
  ^bb3:  // pred: ^bb2
    %c1_i32_1 = arith.constant {handshake.name = "constant6"} 1 : i32
    %14 = arith.addi %11, %12 {handshake.name = "addi3"} : i32
    %15 = arith.shrsi %14, %c1_i32_1 {handshake.name = "shrsi1"} : i32
    %16 = arith.muli %15, %15 {handshake.name = "muli2"} : i32
    %17 = arith.cmpi eq, %16, %arg0 {handshake.name = "cmpi4"} : i32
    cf.cond_br %17, ^bb5(%15 : i32), ^bb4 {handshake.name = "cond_br3"}
  ^bb4:  // pred: ^bb3
    %c-1_i32_2 = arith.constant {handshake.name = "constant7"} -1 : i32
    %c1_i32_3 = arith.constant {handshake.name = "constant8"} 1 : i32
    %18 = arith.muli %15, %15 {handshake.name = "muli3"} : i32
    %19 = arith.cmpi slt, %18, %arg0 {handshake.name = "cmpi5"} : i32
    %20 = arith.addi %15, %c1_i32_3 {handshake.name = "addi4"} : i32
    %21 = arith.addi %15, %c-1_i32_2 {handshake.name = "addi5"} : i32
    %22 = arith.select %19, %20, %11 {handshake.name = "select2"} : i32
    %23 = arith.select %19, %12, %21 {handshake.name = "select3"} : i32
    %24 = arith.cmpi sgt, %22, %23 {handshake.name = "cmpi6"} : i32
    cf.cond_br %24, ^bb5(%23 : i32), ^bb1(%23, %22 : i32, i32) {handshake.name = "cond_br4"}
  ^bb5(%25: i32):  // 5 preds: ^bb0, ^bb1, ^bb2, ^bb3, ^bb4
    return {handshake.name = "return0"} %25 : i32
  }
}

