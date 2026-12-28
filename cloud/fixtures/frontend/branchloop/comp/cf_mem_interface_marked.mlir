module {
  func.func @branchloop(%arg0: i32 {handshake.arg_name = "n"}) -> i32 {
    %c1_i32 = arith.constant {handshake.name = "constant0"} 1 : i32
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %0 = arith.cmpi sgt, %arg0, %c1_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1(%arg0, %c0_i32 : i32, i32), ^bb7(%c0_i32 : i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i32, %2: i32):  // 2 preds: ^bb0, ^bb6
    %c0_i32_0 = arith.constant {handshake.name = "constant5"} 0 : i32
    %c1_i32_1 = arith.constant {handshake.name = "constant6"} 1 : i32
    %3 = arith.andi %1, %c1_i32_1 {handshake.name = "andi0"} : i32
    %4 = arith.cmpi eq, %3, %c0_i32_0 {handshake.name = "cmpi1"} : i32
    cf.cond_br %4, ^bb5, ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c3_i32 = arith.constant {handshake.name = "constant7"} 3 : i32
    %5 = arith.andi %1, %c3_i32 {handshake.name = "andi1"} : i32
    %6 = arith.cmpi eq, %5, %c3_i32 {handshake.name = "cmpi2"} : i32
    cf.cond_br %6, ^bb3(%1, %2 : i32, i32), ^bb4(%2, %1 : i32, i32) {handshake.name = "cond_br2"}
  ^bb3(%7: i32, %8: i32):  // 2 preds: ^bb2, ^bb3
    %c3_i32_2 = arith.constant {handshake.name = "constant8"} 3 : i32
    %c1_i32_3 = arith.constant {handshake.name = "constant9"} 1 : i32
    %c2_i32 = arith.constant {handshake.name = "constant10"} 2 : i32
    %c4_i32 = arith.constant {handshake.name = "constant11"} 4 : i32
    %9 = arith.shrsi %7, %c1_i32_3 {handshake.name = "shrsi0"} : i32
    %10 = arith.addi %8, %c1_i32_3 {handshake.name = "addi0"} : i32
    %11 = arith.andi %9, %c3_i32_2 {handshake.name = "andi2"} : i32
    %12 = arith.cmpi eq, %11, %c3_i32_2 {handshake.name = "cmpi3"} : i32
    %13 = arith.shrsi %9, %c1_i32_3 {handshake.name = "shrsi1"} : i32
    %14 = arith.addi %8, %c2_i32 {handshake.name = "addi1"} : i32
    %15 = arith.andi %13, %c3_i32_2 {handshake.name = "andi3"} : i32
    %16 = arith.cmpi eq, %15, %c3_i32_2 {handshake.name = "cmpi4"} : i32
    %17 = arith.select %12, %13, %9 {handshake.name = "select0"} : i32
    %18 = arith.select %12, %14, %10 {handshake.name = "select1"} : i32
    %19 = arith.andi %12, %16 {handshake.name = "andi6"} : i1
    %20 = arith.shrsi %13, %c1_i32_3 {handshake.name = "shrsi2"} : i32
    %21 = arith.addi %8, %c3_i32_2 {handshake.name = "addi2"} : i32
    %22 = arith.andi %20, %c3_i32_2 {handshake.name = "andi4"} : i32
    %23 = arith.cmpi eq, %22, %c3_i32_2 {handshake.name = "cmpi5"} : i32
    %24 = arith.select %19, %20, %17 {handshake.name = "select3"} : i32
    %25 = arith.select %19, %21, %18 {handshake.name = "select4"} : i32
    %26 = arith.andi %19, %23 {handshake.name = "andi7"} : i1
    %27 = arith.shrsi %20, %c1_i32_3 {handshake.name = "shrsi3"} : i32
    %28 = arith.addi %8, %c4_i32 {handshake.name = "addi3"} : i32
    %29 = arith.andi %27, %c3_i32_2 {handshake.name = "andi5"} : i32
    %30 = arith.cmpi eq, %29, %c3_i32_2 {handshake.name = "cmpi6"} : i32
    %31 = arith.select %26, %27, %24 {handshake.name = "select6"} : i32
    %32 = arith.select %26, %28, %25 {handshake.name = "select7"} : i32
    %33 = arith.andi %26, %30 {handshake.name = "andi8"} : i1
    cf.cond_br %33, ^bb3(%31, %32 : i32, i32), ^bb4(%32, %31 : i32, i32) {handshake.name = "cond_br3"}
  ^bb4(%34: i32, %35: i32):  // 2 preds: ^bb2, ^bb3
    %c1_i32_4 = arith.constant {handshake.name = "constant12"} 1 : i32
    %36 = arith.addi %35, %c1_i32_4 {handshake.name = "addi4"} : i32
    cf.br ^bb6(%34, %36 : i32, i32) {handshake.name = "br0"}
  ^bb5:  // pred: ^bb1
    %c1_i32_5 = arith.constant {handshake.name = "constant13"} 1 : i32
    %37 = arith.shrsi %1, %c1_i32_5 {handshake.name = "shrsi4"} : i32
    cf.br ^bb6(%2, %37 : i32, i32) {handshake.name = "br1"}
  ^bb6(%38: i32, %39: i32):  // 2 preds: ^bb4, ^bb5
    %c1_i32_6 = arith.constant {handshake.name = "constant14"} 1 : i32
    %40 = arith.addi %38, %c1_i32_6 {handshake.name = "addi5"} : i32
    %41 = arith.cmpi sgt, %39, %c1_i32_6 {handshake.name = "cmpi7"} : i32
    cf.cond_br %41, ^bb1(%39, %40 : i32, i32), ^bb7(%40 : i32) {handshake.name = "cond_br4"}
  ^bb7(%42: i32):  // 2 preds: ^bb0, ^bb6
    return {handshake.name = "return0"} %42 : i32
  }
}

