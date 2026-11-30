module {
  func.func @isprime(%arg0: i32 {handshake.arg_name = "n"}) -> i32 {
    %c2_i32 = arith.constant {handshake.name = "constant0"} 2 : i32
    %c0_i32 = arith.constant {handshake.name = "constant3"} 0 : i32
    %0 = arith.cmpi slt, %arg0, %c2_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb10(%c0_i32 : i32), ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c1_i32 = arith.constant {handshake.name = "constant4"} 1 : i32
    %c4_i32 = arith.constant {handshake.name = "constant5"} 4 : i32
    %c2_i32_0 = arith.constant {handshake.name = "constant6"} 2 : i32
    %1 = arith.cmpi slt, %arg0, %c4_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %1, ^bb10(%c1_i32 : i32), ^bb3(%c2_i32_0 : i32) {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb9
    %c1_i32_1 = arith.constant {handshake.name = "constant7"} 1 : i32
    %2 = arith.muli %27, %27 {handshake.name = "muli0"} : i32
    %3 = arith.cmpi sgt, %2, %arg0 {handshake.name = "cmpi2"} : i32
    cf.cond_br %3, ^bb10(%c1_i32_1 : i32), ^bb3(%27 : i32) {handshake.name = "cond_br2"}
  ^bb3(%4: i32):  // 2 preds: ^bb1, ^bb2
    %c1_i32_2 = arith.constant {handshake.name = "constant8"} 1 : i32
    %5 = arith.shrsi %arg0, %c1_i32_2 {handshake.name = "shrsi0"} : i32
    cf.br ^bb4(%4 : i32) {handshake.name = "br0"}
  ^bb4(%6: i32):  // 2 preds: ^bb3, ^bb5
    %c1_i32_3 = arith.constant {handshake.name = "constant9"} 1 : i32
    %7 = arith.cmpi sgt, %6, %5 {handshake.name = "cmpi3"} : i32
    %8 = arith.shli %6, %c1_i32_3 {handshake.name = "shli0"} : i32
    cf.cond_br %7, ^bb6(%6 : i32), ^bb5 {handshake.name = "cond_br3"}
  ^bb5:  // pred: ^bb4
    %c1_i32_4 = arith.constant {handshake.name = "constant10"} 1 : i32
    %9 = arith.cmpi sgt, %8, %5 {handshake.name = "cmpi4"} : i32
    %10 = arith.shli %8, %c1_i32_4 {handshake.name = "shli1"} : i32
    cf.cond_br %9, ^bb6(%8 : i32), ^bb4(%10 : i32) {handshake.name = "cond_br4"}
  ^bb6(%11: i32):  // 2 preds: ^bb4, ^bb5
    %12 = arith.cmpi slt, %11, %4 {handshake.name = "cmpi5"} : i32
    cf.cond_br %12, ^bb9(%arg0 : i32), ^bb7(%11, %arg0 : i32, i32) {handshake.name = "cond_br5"}
  ^bb7(%13: i32, %14: i32):  // 2 preds: ^bb6, ^bb8
    %c1_i32_5 = arith.constant {handshake.name = "constant11"} 1 : i32
    %15 = arith.cmpi slt, %14, %13 {handshake.name = "cmpi6"} : i32
    %16 = arith.subi %14, %13 {handshake.name = "subi0"} : i32
    %17 = arith.select %15, %14, %16 {handshake.name = "select0"} : i32
    %18 = arith.shrsi %13, %c1_i32_5 {handshake.name = "shrsi1"} : i32
    %19 = arith.cmpi slt, %18, %4 {handshake.name = "cmpi7"} : i32
    cf.cond_br %19, ^bb9(%17 : i32), ^bb8 {handshake.name = "cond_br6"}
  ^bb8:  // pred: ^bb7
    %c1_i32_6 = arith.constant {handshake.name = "constant12"} 1 : i32
    %20 = arith.cmpi slt, %17, %18 {handshake.name = "cmpi8"} : i32
    %21 = arith.subi %17, %18 {handshake.name = "subi1"} : i32
    %22 = arith.select %20, %17, %21 {handshake.name = "select1"} : i32
    %23 = arith.shrsi %18, %c1_i32_6 {handshake.name = "shrsi2"} : i32
    %24 = arith.cmpi slt, %23, %4 {handshake.name = "cmpi9"} : i32
    cf.cond_br %24, ^bb9(%22 : i32), ^bb7(%23, %22 : i32, i32) {handshake.name = "cond_br7"}
  ^bb9(%25: i32):  // 3 preds: ^bb6, ^bb7, ^bb8
    %c0_i32_7 = arith.constant {handshake.name = "constant13"} 0 : i32
    %c1_i32_8 = arith.constant {handshake.name = "constant14"} 1 : i32
    %26 = arith.cmpi eq, %25, %c0_i32_7 {handshake.name = "cmpi10"} : i32
    %27 = arith.addi %4, %c1_i32_8 {handshake.name = "addi0"} : i32
    cf.cond_br %26, ^bb10(%c0_i32_7 : i32), ^bb2 {handshake.name = "cond_br8"}
  ^bb10(%28: i32):  // 4 preds: ^bb0, ^bb1, ^bb2, ^bb9
    return {handshake.name = "return0"} %28 : i32
  }
}

