module {
  func.func @gcd(%arg0: i32 {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "b"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %0 = arith.cmpi eq, %arg0, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb17(%arg1 : i32), ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c0_i32_0 = arith.constant {handshake.name = "constant4"} 0 : i32
    %1 = arith.cmpi eq, %arg1, %c0_i32_0 {handshake.name = "cmpi1"} : i32
    cf.cond_br %1, ^bb17(%arg0 : i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c1_i32 = arith.constant {handshake.name = "constant5"} 1 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant6"} 0 : i32
    %2 = arith.ori %arg0, %arg1 {handshake.name = "ori0"} : i32
    %3 = arith.andi %2, %c1_i32 {handshake.name = "andi0"} : i32
    %4 = arith.cmpi eq, %3, %c0_i32_1 {handshake.name = "cmpi2"} : i32
    cf.cond_br %4, ^bb3(%arg0, %arg1, %c0_i32_1 : i32, i32, i32), ^bb5(%c0_i32_1, %arg1, %arg0 : i32, i32, i32) {handshake.name = "cond_br2"}
  ^bb3(%5: i32, %6: i32, %7: i32):  // 2 preds: ^bb2, ^bb4
    %c1_i32_2 = arith.constant {handshake.name = "constant7"} 1 : i32
    %c0_i32_3 = arith.constant {handshake.name = "constant8"} 0 : i32
    %8 = arith.shrsi %5, %c1_i32_2 {handshake.name = "shrsi0"} : i32
    %9 = arith.shrsi %6, %c1_i32_2 {handshake.name = "shrsi1"} : i32
    %10 = arith.addi %7, %c1_i32_2 {handshake.name = "addi0"} : i32
    %11 = arith.ori %8, %9 {handshake.name = "ori1"} : i32
    %12 = arith.andi %11, %c1_i32_2 {handshake.name = "andi1"} : i32
    %13 = arith.cmpi eq, %12, %c0_i32_3 {handshake.name = "cmpi3"} : i32
    cf.cond_br %13, ^bb4, ^bb5(%10, %9, %8 : i32, i32, i32) {handshake.name = "cond_br3"}
  ^bb4:  // pred: ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant9"} 2 : i32
    %c1_i32_4 = arith.constant {handshake.name = "constant10"} 1 : i32
    %c0_i32_5 = arith.constant {handshake.name = "constant11"} 0 : i32
    %14 = arith.shrsi %8, %c1_i32_4 {handshake.name = "shrsi2"} : i32
    %15 = arith.shrsi %9, %c1_i32_4 {handshake.name = "shrsi3"} : i32
    %16 = arith.addi %7, %c2_i32 {handshake.name = "addi1"} : i32
    %17 = arith.ori %14, %15 {handshake.name = "ori2"} : i32
    %18 = arith.andi %17, %c1_i32_4 {handshake.name = "andi2"} : i32
    %19 = arith.cmpi eq, %18, %c0_i32_5 {handshake.name = "cmpi4"} : i32
    cf.cond_br %19, ^bb3(%14, %15, %16 : i32, i32, i32), ^bb5(%16, %15, %14 : i32, i32, i32) {handshake.name = "cond_br4"}
  ^bb5(%20: i32, %21: i32, %22: i32):  // 3 preds: ^bb2, ^bb3, ^bb4
    cf.br ^bb6(%22 : i32) {handshake.name = "br0"}
  ^bb6(%23: i32):  // 2 preds: ^bb5, ^bb7
    %c1_i32_6 = arith.constant {handshake.name = "constant12"} 1 : i32
    %c0_i32_7 = arith.constant {handshake.name = "constant13"} 0 : i32
    %24 = arith.cmpi slt, %23, %c1_i32_6 {handshake.name = "cmpi5"} : i32
    %25 = arith.andi %23, %c1_i32_6 {handshake.name = "andi3"} : i32
    %26 = arith.cmpi ne, %25, %c0_i32_7 {handshake.name = "cmpi6"} : i32
    %27 = arith.ori %26, %24 {handshake.name = "ori3"} : i1
    %28 = arith.shrsi %23, %c1_i32_6 {handshake.name = "shrsi4"} : i32
    cf.cond_br %27, ^bb8(%23 : i32), ^bb7 {handshake.name = "cond_br5"}
  ^bb7:  // pred: ^bb6
    %c1_i32_8 = arith.constant {handshake.name = "constant14"} 1 : i32
    %c0_i32_9 = arith.constant {handshake.name = "constant15"} 0 : i32
    %29 = arith.cmpi slt, %28, %c1_i32_8 {handshake.name = "cmpi7"} : i32
    %30 = arith.andi %28, %c1_i32_8 {handshake.name = "andi4"} : i32
    %31 = arith.cmpi ne, %30, %c0_i32_9 {handshake.name = "cmpi8"} : i32
    %32 = arith.ori %31, %29 {handshake.name = "ori4"} : i1
    %33 = arith.shrsi %28, %c1_i32_8 {handshake.name = "shrsi5"} : i32
    cf.cond_br %32, ^bb8(%28 : i32), ^bb6(%33 : i32) {handshake.name = "cond_br6"}
  ^bb8(%34: i32):  // 2 preds: ^bb6, ^bb7
    cf.br ^bb9(%21 : i32) {handshake.name = "br1"}
  ^bb9(%35: i32):  // 2 preds: ^bb8, ^bb10
    %c1_i32_10 = arith.constant {handshake.name = "constant16"} 1 : i32
    %c0_i32_11 = arith.constant {handshake.name = "constant17"} 0 : i32
    %36 = arith.cmpi slt, %35, %c1_i32_10 {handshake.name = "cmpi9"} : i32
    %37 = arith.andi %35, %c1_i32_10 {handshake.name = "andi5"} : i32
    %38 = arith.cmpi ne, %37, %c0_i32_11 {handshake.name = "cmpi10"} : i32
    %39 = arith.ori %38, %36 {handshake.name = "ori5"} : i1
    %40 = arith.shrsi %35, %c1_i32_10 {handshake.name = "shrsi6"} : i32
    cf.cond_br %39, ^bb11(%35 : i32), ^bb10 {handshake.name = "cond_br7"}
  ^bb10:  // pred: ^bb9
    %c1_i32_12 = arith.constant {handshake.name = "constant18"} 1 : i32
    %c0_i32_13 = arith.constant {handshake.name = "constant19"} 0 : i32
    %41 = arith.cmpi slt, %40, %c1_i32_12 {handshake.name = "cmpi11"} : i32
    %42 = arith.andi %40, %c1_i32_12 {handshake.name = "andi6"} : i32
    %43 = arith.cmpi ne, %42, %c0_i32_13 {handshake.name = "cmpi12"} : i32
    %44 = arith.ori %43, %41 {handshake.name = "ori6"} : i1
    %45 = arith.shrsi %40, %c1_i32_12 {handshake.name = "shrsi7"} : i32
    cf.cond_br %44, ^bb11(%40 : i32), ^bb9(%45 : i32) {handshake.name = "cond_br8"}
  ^bb11(%46: i32):  // 2 preds: ^bb9, ^bb10
    %c0_i32_14 = arith.constant {handshake.name = "constant20"} 0 : i32
    %47 = arith.cmpi eq, %34, %c0_i32_14 {handshake.name = "cmpi13"} : i32
    cf.cond_br %47, ^bb16(%46 : i32), ^bb13(%34, %46 : i32, i32) {handshake.name = "cond_br9"}
  ^bb12(%48: i32):  // 2 preds: ^bb14, ^bb15
    %c0_i32_15 = arith.constant {handshake.name = "constant21"} 0 : i32
    %49 = arith.cmpi slt, %52, %53 {handshake.name = "cmpi14"} : i32
    %50 = arith.select %49, %52, %53 {handshake.name = "select0"} : i32
    %51 = arith.cmpi eq, %48, %c0_i32_15 {handshake.name = "cmpi15"} : i32
    cf.cond_br %51, ^bb16(%50 : i32), ^bb13(%48, %50 : i32, i32) {handshake.name = "cond_br10"}
  ^bb13(%52: i32, %53: i32):  // 2 preds: ^bb11, ^bb12
    %c-1_i32 = arith.constant {handshake.name = "constant22"} -1 : i32
    %c0_i32_16 = arith.constant {handshake.name = "constant23"} 0 : i32
    %54 = arith.subi %52, %53 {handshake.name = "subi0"} : i32
    %55 = arith.cmpi sgt, %54, %c-1_i32 {handshake.name = "cmpi16"} : i32
    %56 = arith.subi %c0_i32_16, %54 {handshake.name = "subi1"} : i32
    %57 = arith.select %55, %54, %56 {handshake.name = "select1"} : i32
    cf.br ^bb14(%57 : i32) {handshake.name = "br2"}
  ^bb14(%58: i32):  // 2 preds: ^bb13, ^bb15
    %c1_i32_17 = arith.constant {handshake.name = "constant24"} 1 : i32
    %c0_i32_18 = arith.constant {handshake.name = "constant25"} 0 : i32
    %59 = arith.cmpi slt, %58, %c1_i32_17 {handshake.name = "cmpi17"} : i32
    %60 = arith.andi %58, %c1_i32_17 {handshake.name = "andi7"} : i32
    %61 = arith.cmpi ne, %60, %c0_i32_18 {handshake.name = "cmpi18"} : i32
    %62 = arith.ori %61, %59 {handshake.name = "ori7"} : i1
    %63 = arith.shrsi %58, %c1_i32_17 {handshake.name = "shrsi8"} : i32
    cf.cond_br %62, ^bb12(%58 : i32), ^bb15 {handshake.name = "cond_br11"}
  ^bb15:  // pred: ^bb14
    %c1_i32_19 = arith.constant {handshake.name = "constant26"} 1 : i32
    %c0_i32_20 = arith.constant {handshake.name = "constant27"} 0 : i32
    %64 = arith.cmpi slt, %63, %c1_i32_19 {handshake.name = "cmpi19"} : i32
    %65 = arith.andi %63, %c1_i32_19 {handshake.name = "andi8"} : i32
    %66 = arith.cmpi ne, %65, %c0_i32_20 {handshake.name = "cmpi20"} : i32
    %67 = arith.ori %66, %64 {handshake.name = "ori8"} : i1
    %68 = arith.shrsi %63, %c1_i32_19 {handshake.name = "shrsi9"} : i32
    cf.cond_br %67, ^bb12(%63 : i32), ^bb14(%68 : i32) {handshake.name = "cond_br12"}
  ^bb16(%69: i32):  // 2 preds: ^bb11, ^bb12
    %70 = arith.shli %69, %20 {handshake.name = "shli0"} : i32
    cf.br ^bb17(%70 : i32) {handshake.name = "br3"}
  ^bb17(%71: i32):  // 3 preds: ^bb0, ^bb1, ^bb16
    return {handshake.name = "return0"} %71 : i32
  }
}

