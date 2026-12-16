module {
  func.func @gcd(%arg0: i32 {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "b"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %0 = arith.cmpi eq, %arg0, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb16(%arg1 : i32), ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c0_i32_0 = arith.constant {handshake.name = "constant2"} 0 : i32
    %1 = arith.cmpi eq, %arg1, %c0_i32_0 {handshake.name = "cmpi1"} : i32
    cf.cond_br %1, ^bb16(%arg0 : i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c1_i32 = arith.constant {handshake.name = "constant5"} 1 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant6"} 0 : i32
    %2 = arith.ori %arg0, %arg1 {handshake.name = "ori0"} : i32
    %3 = arith.andi %2, %c1_i32 {handshake.name = "andi0"} : i32
    %4 = arith.cmpi eq, %3, %c0_i32_1 {handshake.name = "cmpi2"} : i32
    cf.cond_br %4, ^bb3(%arg0, %arg1, %c0_i32_1 : i32, i32, i32), ^bb4(%c0_i32_1, %arg1, %arg0 : i32, i32, i32) {handshake.name = "cond_br2"}
  ^bb3(%5: i32, %6: i32, %7: i32):  // 2 preds: ^bb2, ^bb3
    %c2_i32 = arith.constant {handshake.name = "constant7"} 2 : i32
    %c1_i32_2 = arith.constant {handshake.name = "constant8"} 1 : i32
    %c0_i32_3 = arith.constant {handshake.name = "constant9"} 0 : i32
    %8 = arith.shrsi %5, %c1_i32_2 {handshake.name = "shrsi0"} : i32
    %9 = arith.shrsi %6, %c1_i32_2 {handshake.name = "shrsi1"} : i32
    %10 = arith.addi %7, %c1_i32_2 {handshake.name = "addi0"} : i32
    %11 = arith.ori %8, %9 {handshake.name = "ori1"} : i32
    %12 = arith.andi %11, %c1_i32_2 {handshake.name = "andi1"} : i32
    %13 = arith.cmpi ne, %12, %c0_i32_3 {handshake.name = "cmpi3"} : i32
    %14 = arith.shrsi %8, %c1_i32_2 {handshake.name = "shrsi2"} : i32
    %15 = arith.shrsi %9, %c1_i32_2 {handshake.name = "shrsi3"} : i32
    %16 = arith.addi %7, %c2_i32 {handshake.name = "addi1"} : i32
    %17 = arith.ori %14, %15 {handshake.name = "ori2"} : i32
    %18 = arith.andi %17, %c1_i32_2 {handshake.name = "andi2"} : i32
    %19 = arith.cmpi ne, %18, %c0_i32_3 {handshake.name = "cmpi4"} : i32
    %20 = arith.ori %13, %19 {handshake.name = "ori3"} : i1
    %21 = arith.select %13, %10, %16 {handshake.name = "select0"} : i32
    %22 = arith.select %13, %9, %15 {handshake.name = "select1"} : i32
    %23 = arith.select %13, %8, %14 {handshake.name = "select2"} : i32
    cf.cond_br %20, ^bb4(%21, %22, %23 : i32, i32, i32), ^bb3(%14, %15, %16 : i32, i32, i32) {handshake.name = "cond_br3"}
  ^bb4(%24: i32, %25: i32, %26: i32):  // 2 preds: ^bb2, ^bb3
    cf.br ^bb5(%26 : i32) {handshake.name = "br0"}
  ^bb5(%27: i32):  // 2 preds: ^bb4, ^bb6
    %c1_i32_4 = arith.constant {handshake.name = "constant10"} 1 : i32
    %c0_i32_5 = arith.constant {handshake.name = "constant11"} 0 : i32
    %28 = arith.cmpi slt, %27, %c1_i32_4 {handshake.name = "cmpi5"} : i32
    %29 = arith.andi %27, %c1_i32_4 {handshake.name = "andi3"} : i32
    %30 = arith.cmpi ne, %29, %c0_i32_5 {handshake.name = "cmpi6"} : i32
    %31 = arith.ori %30, %28 {handshake.name = "ori4"} : i1
    %32 = arith.shrsi %27, %c1_i32_4 {handshake.name = "shrsi4"} : i32
    cf.cond_br %31, ^bb7(%27 : i32), ^bb6 {handshake.name = "cond_br4"}
  ^bb6:  // pred: ^bb5
    %c1_i32_6 = arith.constant {handshake.name = "constant12"} 1 : i32
    %c0_i32_7 = arith.constant {handshake.name = "constant13"} 0 : i32
    %33 = arith.cmpi slt, %32, %c1_i32_6 {handshake.name = "cmpi7"} : i32
    %34 = arith.andi %32, %c1_i32_6 {handshake.name = "andi4"} : i32
    %35 = arith.cmpi ne, %34, %c0_i32_7 {handshake.name = "cmpi8"} : i32
    %36 = arith.ori %35, %33 {handshake.name = "ori5"} : i1
    %37 = arith.shrsi %32, %c1_i32_6 {handshake.name = "shrsi5"} : i32
    cf.cond_br %36, ^bb7(%32 : i32), ^bb5(%37 : i32) {handshake.name = "cond_br5"}
  ^bb7(%38: i32):  // 2 preds: ^bb5, ^bb6
    cf.br ^bb8(%25 : i32) {handshake.name = "br1"}
  ^bb8(%39: i32):  // 2 preds: ^bb7, ^bb9
    %c1_i32_8 = arith.constant {handshake.name = "constant14"} 1 : i32
    %c0_i32_9 = arith.constant {handshake.name = "constant15"} 0 : i32
    %40 = arith.cmpi slt, %39, %c1_i32_8 {handshake.name = "cmpi9"} : i32
    %41 = arith.andi %39, %c1_i32_8 {handshake.name = "andi5"} : i32
    %42 = arith.cmpi ne, %41, %c0_i32_9 {handshake.name = "cmpi10"} : i32
    %43 = arith.ori %42, %40 {handshake.name = "ori6"} : i1
    %44 = arith.shrsi %39, %c1_i32_8 {handshake.name = "shrsi6"} : i32
    cf.cond_br %43, ^bb10(%39 : i32), ^bb9 {handshake.name = "cond_br6"}
  ^bb9:  // pred: ^bb8
    %c1_i32_10 = arith.constant {handshake.name = "constant16"} 1 : i32
    %c0_i32_11 = arith.constant {handshake.name = "constant17"} 0 : i32
    %45 = arith.cmpi slt, %44, %c1_i32_10 {handshake.name = "cmpi11"} : i32
    %46 = arith.andi %44, %c1_i32_10 {handshake.name = "andi6"} : i32
    %47 = arith.cmpi ne, %46, %c0_i32_11 {handshake.name = "cmpi12"} : i32
    %48 = arith.ori %47, %45 {handshake.name = "ori7"} : i1
    %49 = arith.shrsi %44, %c1_i32_10 {handshake.name = "shrsi7"} : i32
    cf.cond_br %48, ^bb10(%44 : i32), ^bb8(%49 : i32) {handshake.name = "cond_br7"}
  ^bb10(%50: i32):  // 2 preds: ^bb8, ^bb9
    %c0_i32_12 = arith.constant {handshake.name = "constant18"} 0 : i32
    %51 = arith.cmpi eq, %38, %c0_i32_12 {handshake.name = "cmpi13"} : i32
    cf.cond_br %51, ^bb15(%50 : i32), ^bb12(%38, %50 : i32, i32) {handshake.name = "cond_br8"}
  ^bb11(%52: i32):  // 2 preds: ^bb13, ^bb14
    %c0_i32_13 = arith.constant {handshake.name = "constant19"} 0 : i32
    %53 = arith.cmpi slt, %56, %57 {handshake.name = "cmpi14"} : i32
    %54 = arith.select %53, %56, %57 {handshake.name = "select3"} : i32
    %55 = arith.cmpi eq, %52, %c0_i32_13 {handshake.name = "cmpi15"} : i32
    cf.cond_br %55, ^bb15(%54 : i32), ^bb12(%52, %54 : i32, i32) {handshake.name = "cond_br9"}
  ^bb12(%56: i32, %57: i32):  // 2 preds: ^bb10, ^bb11
    %c-1_i32 = arith.constant {handshake.name = "constant20"} -1 : i32
    %c0_i32_14 = arith.constant {handshake.name = "constant21"} 0 : i32
    %58 = arith.subi %56, %57 {handshake.name = "subi0"} : i32
    %59 = arith.cmpi sgt, %58, %c-1_i32 {handshake.name = "cmpi16"} : i32
    %60 = arith.subi %c0_i32_14, %58 {handshake.name = "subi1"} : i32
    %61 = arith.select %59, %58, %60 {handshake.name = "select4"} : i32
    cf.br ^bb13(%61 : i32) {handshake.name = "br2"}
  ^bb13(%62: i32):  // 2 preds: ^bb12, ^bb14
    %c1_i32_15 = arith.constant {handshake.name = "constant22"} 1 : i32
    %c0_i32_16 = arith.constant {handshake.name = "constant23"} 0 : i32
    %63 = arith.cmpi slt, %62, %c1_i32_15 {handshake.name = "cmpi17"} : i32
    %64 = arith.andi %62, %c1_i32_15 {handshake.name = "andi7"} : i32
    %65 = arith.cmpi ne, %64, %c0_i32_16 {handshake.name = "cmpi18"} : i32
    %66 = arith.ori %65, %63 {handshake.name = "ori8"} : i1
    %67 = arith.shrsi %62, %c1_i32_15 {handshake.name = "shrsi8"} : i32
    cf.cond_br %66, ^bb11(%62 : i32), ^bb14 {handshake.name = "cond_br10"}
  ^bb14:  // pred: ^bb13
    %c1_i32_17 = arith.constant {handshake.name = "constant24"} 1 : i32
    %c0_i32_18 = arith.constant {handshake.name = "constant25"} 0 : i32
    %68 = arith.cmpi slt, %67, %c1_i32_17 {handshake.name = "cmpi19"} : i32
    %69 = arith.andi %67, %c1_i32_17 {handshake.name = "andi8"} : i32
    %70 = arith.cmpi ne, %69, %c0_i32_18 {handshake.name = "cmpi20"} : i32
    %71 = arith.ori %70, %68 {handshake.name = "ori9"} : i1
    %72 = arith.shrsi %67, %c1_i32_17 {handshake.name = "shrsi9"} : i32
    cf.cond_br %71, ^bb11(%67 : i32), ^bb13(%72 : i32) {handshake.name = "cond_br11"}
  ^bb15(%73: i32):  // 2 preds: ^bb10, ^bb11
    %74 = arith.shli %73, %24 {handshake.name = "shli0"} : i32
    cf.br ^bb16(%74 : i32) {handshake.name = "br3"}
  ^bb16(%75: i32):  // 3 preds: ^bb0, ^bb1, ^bb15
    return {handshake.name = "return0"} %75 : i32
  }
}

