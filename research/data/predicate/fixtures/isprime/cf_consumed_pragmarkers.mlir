module {
  func.func @isprime(%arg0: i32 {handshake.arg_name = "n"}) -> i32 {
    %c2_i32 = arith.constant {handshake.name = "constant0"} 2 : i32
    %c0_i32 = arith.constant {handshake.name = "constant4"} 0 : i32
    %0 = arith.cmpi slt, %arg0, %c2_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb8(%c0_i32 : i32), ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c1_i32 = arith.constant {handshake.name = "constant5"} 1 : i32
    %c4_i32 = arith.constant {handshake.name = "constant6"} 4 : i32
    %c2_i32_0 = arith.constant {handshake.name = "constant7"} 2 : i32
    %1 = arith.cmpi slt, %arg0, %c4_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %1, ^bb8(%c1_i32 : i32), ^bb3(%c2_i32_0 : i32) {handshake.name = "cond_br1"}
  ^bb2(%2: i32):  // pred: ^bb7
    %c1_i32_1 = arith.constant {handshake.name = "constant8"} 1 : i32
    %3 = arith.muli %2, %2 {handshake.name = "muli0"} : i32
    %4 = arith.cmpi sgt, %3, %arg0 {handshake.name = "cmpi2"} : i32
    cf.cond_br %4, ^bb8(%c1_i32_1 : i32), ^bb3(%2 : i32) {handshake.name = "cond_br2"}
  ^bb3(%5: i32):  // 2 preds: ^bb1, ^bb2
    %c1_i32_2 = arith.constant {handshake.name = "constant9"} 1 : i32
    %6 = arith.shrsi %arg0, %c1_i32_2 {handshake.name = "shrsi0"} : i32
    cf.br ^bb4(%5 : i32) {handshake.name = "br0"}
  ^bb4(%7: i32):  // 2 preds: ^bb3, ^bb4
    %true = arith.constant {handshake.name = "constant10"} true
    %c1_i32_3 = arith.constant {handshake.name = "constant11"} 1 : i32
    %8 = arith.cmpi sgt, %7, %6 {handshake.name = "cmpi3"} : i32
    %9 = arith.shli %7, %c1_i32_3 {handshake.name = "shli0"} : i32
    %10 = arith.cmpi sgt, %9, %6 {handshake.name = "cmpi4"} : i32
    %11 = arith.shli %9, %c1_i32_3 {handshake.name = "shli1"} : i32
    %12 = arith.select %8, %7, %9 {handshake.name = "select0"} : i32
    %13 = arith.select %8, %9, %11 {handshake.name = "select1"} : i32
    %14 = arith.cmpi sle, %7, %6 {handshake.name = "cmpi17"} : i32
    %15 = arith.andi %14, %10 {handshake.name = "andi0"} : i1
    %16 = arith.ori %8, %15 {handshake.name = "ori0"} : i1
    %17 = arith.cmpi sgt, %11, %6 {handshake.name = "cmpi5"} : i32
    %18 = arith.shli %11, %c1_i32_3 {handshake.name = "shli2"} : i32
    %19 = arith.select %16, %12, %11 {handshake.name = "select3"} : i32
    %20 = arith.select %16, %13, %18 {handshake.name = "select4"} : i32
    %21 = arith.xori %16, %true {handshake.name = "xori0"} : i1
    %22 = arith.andi %21, %17 {handshake.name = "andi1"} : i1
    %23 = arith.ori %16, %22 {handshake.name = "ori1"} : i1
    %24 = arith.cmpi sgt, %18, %6 {handshake.name = "cmpi6"} : i32
    %25 = arith.shli %18, %c1_i32_3 {handshake.name = "shli3"} : i32
    %26 = arith.select %23, %19, %18 {handshake.name = "select6"} : i32
    %27 = arith.select %23, %20, %25 {handshake.name = "select7"} : i32
    %28 = arith.xori %23, %true {handshake.name = "xori1"} : i1
    %29 = arith.andi %28, %24 {handshake.name = "andi2"} : i1
    %30 = arith.ori %23, %29 {handshake.name = "ori2"} : i1
    cf.cond_br %30, ^bb5(%26 : i32), ^bb4(%27 : i32) {handshake.name = "cond_br3"}
  ^bb5(%31: i32):  // pred: ^bb4
    %32 = arith.cmpi slt, %31, %5 {handshake.name = "cmpi7"} : i32
    cf.cond_br %32, ^bb7(%arg0 : i32), ^bb6(%31, %arg0 : i32, i32) {handshake.name = "cond_br4"}
  ^bb6(%33: i32, %34: i32):  // 2 preds: ^bb5, ^bb6
    %true_4 = arith.constant {handshake.name = "constant12"} true
    %c1_i32_5 = arith.constant {handshake.name = "constant13"} 1 : i32
    %35 = arith.cmpi slt, %34, %33 {handshake.name = "cmpi8"} : i32
    %36 = arith.subi %34, %33 {handshake.name = "subi0"} : i32
    %37 = arith.select %35, %34, %36 {handshake.name = "select9"} : i32
    %38 = arith.shrsi %33, %c1_i32_5 {handshake.name = "shrsi1"} : i32
    %39 = arith.cmpi slt, %38, %5 {handshake.name = "cmpi9"} : i32
    %40 = arith.cmpi slt, %37, %38 {handshake.name = "cmpi10"} : i32
    %41 = arith.subi %37, %38 {handshake.name = "subi1"} : i32
    %42 = arith.select %40, %37, %41 {handshake.name = "select10"} : i32
    %43 = arith.shrsi %38, %c1_i32_5 {handshake.name = "shrsi2"} : i32
    %44 = arith.cmpi slt, %43, %5 {handshake.name = "cmpi11"} : i32
    %45 = arith.select %39, %37, %42 {handshake.name = "select11"} : i32
    %46 = arith.select %39, %38, %43 {handshake.name = "select12"} : i32
    %47 = arith.cmpi sge, %38, %5 {handshake.name = "cmpi18"} : i32
    %48 = arith.andi %47, %44 {handshake.name = "andi3"} : i1
    %49 = arith.ori %39, %48 {handshake.name = "ori3"} : i1
    %50 = arith.cmpi slt, %42, %43 {handshake.name = "cmpi12"} : i32
    %51 = arith.subi %42, %43 {handshake.name = "subi2"} : i32
    %52 = arith.select %50, %42, %51 {handshake.name = "select14"} : i32
    %53 = arith.shrsi %43, %c1_i32_5 {handshake.name = "shrsi3"} : i32
    %54 = arith.cmpi slt, %53, %5 {handshake.name = "cmpi13"} : i32
    %55 = arith.select %49, %45, %52 {handshake.name = "select15"} : i32
    %56 = arith.select %49, %46, %53 {handshake.name = "select16"} : i32
    %57 = arith.xori %49, %true_4 {handshake.name = "xori2"} : i1
    %58 = arith.andi %57, %54 {handshake.name = "andi4"} : i1
    %59 = arith.ori %49, %58 {handshake.name = "ori4"} : i1
    %60 = arith.cmpi slt, %52, %53 {handshake.name = "cmpi14"} : i32
    %61 = arith.subi %52, %53 {handshake.name = "subi3"} : i32
    %62 = arith.select %60, %52, %61 {handshake.name = "select18"} : i32
    %63 = arith.shrsi %53, %c1_i32_5 {handshake.name = "shrsi4"} : i32
    %64 = arith.cmpi slt, %63, %5 {handshake.name = "cmpi15"} : i32
    %65 = arith.select %59, %55, %62 {handshake.name = "select19"} : i32
    %66 = arith.select %59, %56, %63 {handshake.name = "select20"} : i32
    %67 = arith.xori %59, %true_4 {handshake.name = "xori3"} : i1
    %68 = arith.andi %67, %64 {handshake.name = "andi5"} : i1
    %69 = arith.ori %59, %68 {handshake.name = "ori5"} : i1
    cf.cond_br %69, ^bb7(%65 : i32), ^bb6(%66, %65 : i32, i32) {handshake.name = "cond_br5"}
  ^bb7(%70: i32):  // 2 preds: ^bb5, ^bb6
    %c0_i32_6 = arith.constant {handshake.name = "constant14"} 0 : i32
    %c1_i32_7 = arith.constant {handshake.name = "constant15"} 1 : i32
    %71 = arith.cmpi eq, %70, %c0_i32_6 {handshake.name = "cmpi16"} : i32
    %72 = arith.addi %5, %c1_i32_7 {handshake.name = "addi0"} : i32
    cf.cond_br %71, ^bb8(%c0_i32_6 : i32), ^bb2(%72 : i32) {handshake.name = "cond_br6"}
  ^bb8(%73: i32):  // 4 preds: ^bb0, ^bb1, ^bb2, ^bb7
    return {handshake.name = "return0"} %73 : i32
  }
}

