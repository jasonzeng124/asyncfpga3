module {
  func.func @ipow(%arg0: i32 {handshake.arg_name = "b"}, %arg1: i32 {handshake.arg_name = "e"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c1_i32 = arith.constant {handshake.name = "constant1"} 1 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1(%arg0, %arg1, %c1_i32 : i32, i32, i32), ^bb3(%c1_i32 : i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i32, %2: i32, %3: i32):  // 2 preds: ^bb0, ^bb2
    %c1_i32_0 = arith.constant {handshake.name = "constant2"} 1 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant3"} 0 : i32
    %4 = arith.andi %2, %c1_i32_0 {handshake.name = "andi0"} : i32
    %5 = arith.cmpi eq, %4, %c0_i32_1 {handshake.name = "cmpi1"} : i32
    %6 = arith.muli %3, %1 {handshake.name = "muli0"} : i32
    %7 = arith.select %5, %3, %6 {handshake.name = "select0"} : i32
    %8 = arith.muli %1, %1 {handshake.name = "muli1"} : i32
    %9 = arith.shrsi %2, %c1_i32_0 {handshake.name = "shrsi0"} : i32
    %10 = arith.cmpi sgt, %9, %c0_i32_1 {handshake.name = "cmpi2"} : i32
    cf.cond_br %10, ^bb2, ^bb3(%7 : i32) {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c1_i32_2 = arith.constant {handshake.name = "constant4"} 1 : i32
    %c0_i32_3 = arith.constant {handshake.name = "constant5"} 0 : i32
    %11 = arith.andi %9, %c1_i32_2 {handshake.name = "andi1"} : i32
    %12 = arith.cmpi eq, %11, %c0_i32_3 {handshake.name = "cmpi3"} : i32
    %13 = arith.muli %7, %8 {handshake.name = "muli2"} : i32
    %14 = arith.select %12, %7, %13 {handshake.name = "select1"} : i32
    %15 = arith.muli %8, %8 {handshake.name = "muli3"} : i32
    %16 = arith.shrsi %9, %c1_i32_2 {handshake.name = "shrsi1"} : i32
    %17 = arith.cmpi sgt, %16, %c0_i32_3 {handshake.name = "cmpi4"} : i32
    cf.cond_br %17, ^bb1(%15, %16, %14 : i32, i32, i32), ^bb3(%14 : i32) {handshake.name = "cond_br2"}
  ^bb3(%18: i32):  // 3 preds: ^bb0, ^bb1, ^bb2
    return {handshake.name = "return0"} %18 : i32
  }
}

