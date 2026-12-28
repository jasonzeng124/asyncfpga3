module {
  func.func @isprime(%arg0: i32 {handshake.arg_name = "n"}) -> i32 {
    %c2_i32 = arith.constant {handshake.name = "constant0"} 2 : i32
    %c0_i32 = arith.constant {handshake.name = "constant3"} 0 : i32
    %0 = arith.cmpi slt, %arg0, %c2_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb9(%c0_i32 : i32), ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c1_i32 = arith.constant {handshake.name = "constant4"} 1 : i32
    %c4_i32 = arith.constant {handshake.name = "constant5"} 4 : i32
    %c2_i32_0 = arith.constant {handshake.name = "constant6"} 2 : i32
    %1 = arith.cmpi slt, %arg0, %c4_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %1, ^bb9(%c1_i32 : i32), ^bb3(%c2_i32_0 : i32) {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb8
    %c1_i32_1 = arith.constant {handshake.name = "constant7"} 1 : i32
    %2 = arith.muli %29, %29 {handshake.name = "muli0"} : i32
    %3 = arith.cmpi sgt, %2, %arg0 {handshake.name = "cmpi2"} : i32
    cf.cond_br %3, ^bb9(%c1_i32_1 : i32), ^bb3(%29 : i32) {handshake.name = "cond_br2"}
  ^bb3(%4: i32):  // 2 preds: ^bb1, ^bb2
    %c1_i32_2 = arith.constant {handshake.name = "constant8"} 1 : i32
    %5 = arith.shrsi %arg0, %c1_i32_2 {handshake.name = "shrsi0"} : i32
    cf.br ^bb4(%4 : i32) {handshake.name = "br0"}
  ^bb4(%6: i32):  // 2 preds: ^bb3, ^bb4
    %c1_i32_3 = arith.constant {handshake.name = "constant9"} 1 : i32
    %7 = arith.cmpi sgt, %6, %5 {handshake.name = "cmpi3"} : i32
    %8 = arith.shli %6, %c1_i32_3 {handshake.name = "shli0"} : i32
    %9 = arith.cmpi sgt, %8, %5 {handshake.name = "cmpi4"} : i32
    %10 = arith.shli %8, %c1_i32_3 {handshake.name = "shli1"} : i32
    %11 = arith.ori %7, %9 {handshake.name = "ori0"} : i1
    %12 = arith.select %7, %6, %8 {handshake.name = "select0"} : i32
    cf.cond_br %11, ^bb5(%12 : i32), ^bb4(%10 : i32) {handshake.name = "cond_br3"}
  ^bb5(%13: i32):  // pred: ^bb4
    %14 = arith.cmpi slt, %13, %4 {handshake.name = "cmpi5"} : i32
    cf.cond_br %14, ^bb8(%arg0 : i32), ^bb6(%13, %arg0 : i32, i32) {handshake.name = "cond_br4"}
  ^bb6(%15: i32, %16: i32):  // 2 preds: ^bb5, ^bb7
    %c1_i32_4 = arith.constant {handshake.name = "constant10"} 1 : i32
    %17 = arith.cmpi slt, %16, %15 {handshake.name = "cmpi6"} : i32
    %18 = arith.subi %16, %15 {handshake.name = "subi0"} : i32
    %19 = arith.select %17, %16, %18 {handshake.name = "select1"} : i32
    %20 = arith.shrsi %15, %c1_i32_4 {handshake.name = "shrsi1"} : i32
    %21 = arith.cmpi slt, %20, %4 {handshake.name = "cmpi7"} : i32
    cf.cond_br %21, ^bb8(%19 : i32), ^bb7 {handshake.name = "cond_br5"}
  ^bb7:  // pred: ^bb6
    %c1_i32_5 = arith.constant {handshake.name = "constant11"} 1 : i32
    %22 = arith.cmpi slt, %19, %20 {handshake.name = "cmpi8"} : i32
    %23 = arith.subi %19, %20 {handshake.name = "subi1"} : i32
    %24 = arith.select %22, %19, %23 {handshake.name = "select2"} : i32
    %25 = arith.shrsi %20, %c1_i32_5 {handshake.name = "shrsi2"} : i32
    %26 = arith.cmpi slt, %25, %4 {handshake.name = "cmpi9"} : i32
    cf.cond_br %26, ^bb8(%24 : i32), ^bb6(%25, %24 : i32, i32) {handshake.name = "cond_br6"}
  ^bb8(%27: i32):  // 3 preds: ^bb5, ^bb6, ^bb7
    %c0_i32_6 = arith.constant {handshake.name = "constant12"} 0 : i32
    %c1_i32_7 = arith.constant {handshake.name = "constant13"} 1 : i32
    %28 = arith.cmpi eq, %27, %c0_i32_6 {handshake.name = "cmpi10"} : i32
    %29 = arith.addi %4, %c1_i32_7 {handshake.name = "addi0"} : i32
    cf.cond_br %28, ^bb9(%c0_i32_6 : i32), ^bb2 {handshake.name = "cond_br7"}
  ^bb9(%30: i32):  // 4 preds: ^bb0, ^bb1, ^bb2, ^bb8
    return {handshake.name = "return0"} %30 : i32
  }
}

