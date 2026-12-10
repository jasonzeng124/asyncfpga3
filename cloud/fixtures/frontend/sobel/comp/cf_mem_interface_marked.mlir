module {
  func.func @sobel(%arg0: memref<256xi32> {handshake.arg_name = "in"}, %arg1: memref<9xi32> {handshake.arg_name = "gX"}, %arg2: memref<9xi32> {handshake.arg_name = "gY"}, %arg3: memref<256xi32> {handshake.arg_name = "out"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32, %c0_i32 : i32, i32) {handshake.name = "br0"}
  ^bb1(%0: i32, %1: i32):  // 2 preds: ^bb0, ^bb12
    %c0_i32_0 = arith.constant {handshake.name = "constant9"} 0 : i32
    cf.br ^bb2(%0, %c0_i32_0 : i32, i32) {handshake.name = "br1"}
  ^bb2(%2: i32, %3: i32):  // 2 preds: ^bb1, ^bb11
    %c5_i32 = arith.constant {handshake.name = "constant10"} 5 : i32
    %4 = arith.cmpi ult, %3, %c5_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %4, ^bb4, ^bb3 {handshake.name = "cond_br0"}
  ^bb3:  // pred: ^bb2
    %c5_i32_1 = arith.constant {handshake.name = "constant11"} 5 : i32
    %5 = arith.cmpi eq, %3, %c5_i32_1 {handshake.name = "cmpi1"} : i32
    cf.cond_br %5, ^bb11(%2 : i32), ^bb5 {handshake.name = "cond_br1"}
  ^bb4:  // pred: ^bb2
    %c0_i32_2 = arith.constant {handshake.name = "constant12"} 0 : i32
    %6 = arith.cmpi eq, %3, %c0_i32_2 {handshake.name = "cmpi2"} : i32
    cf.cond_br %6, ^bb11(%2 : i32), ^bb5 {handshake.name = "cond_br2"}
  ^bb5:  // 2 preds: ^bb3, ^bb4
    %c-1_i32 = arith.constant {handshake.name = "constant13"} -1 : i32
    %c0_i32_3 = arith.constant {handshake.name = "constant14"} 0 : i32
    %7 = arith.extui %3 {handshake.name = "extui0"} : i32 to i64
    %8 = arith.index_cast %7 {handshake.name = "index_cast0"} : i64 to index
    %9 = memref.load %arg0[%8] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<256xi32>
    %10 = arith.extui %3 {handshake.name = "extui1"} : i32 to i64
    %11 = arith.index_cast %10 {handshake.name = "index_cast1"} : i64 to index
    %12 = memref.load %arg0[%11] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : memref<256xi32>
    cf.br ^bb6(%c-1_i32, %c0_i32_3, %c0_i32_3 : i32, i32, i32) {handshake.name = "br2"}
  ^bb6(%13: i32, %14: i32, %15: i32):  // 2 preds: ^bb5, ^bb9
    %c1_i32 = arith.constant {handshake.name = "constant15"} 1 : i32
    %c-1_i32_4 = arith.constant {handshake.name = "constant16"} -1 : i32
    %16 = arith.shli %13, %c1_i32 {handshake.name = "shli0"} : i32
    %17 = arith.addi %13, %16 {handshake.name = "addi20"} : i32
    %18 = arith.shli %13, %c1_i32 {handshake.name = "shli1"} : i32
    %19 = arith.addi %13, %18 {handshake.name = "addi21"} : i32
    cf.br ^bb7(%c-1_i32_4, %14, %15 : i32, i32, i32) {handshake.name = "br3"}
  ^bb7(%20: i32, %21: i32, %22: i32):  // 2 preds: ^bb6, ^bb8
    %c2_i32 = arith.constant {handshake.name = "constant17"} 2 : i32
    %c1_i32_5 = arith.constant {handshake.name = "constant18"} 1 : i32
    %c4_i32 = arith.constant {handshake.name = "constant19"} 4 : i32
    %23 = arith.addi %17, %20 {handshake.name = "addi0"} : i32
    %24 = arith.addi %23, %c4_i32 {handshake.name = "addi1"} : i32
    %25 = arith.index_cast %24 {handshake.name = "index_cast2"} : i32 to index
    %26 = memref.load %arg2[%25] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<9xi32>
    %27 = arith.muli %9, %26 {handshake.name = "muli2"} : i32
    %28 = arith.addi %21, %27 {handshake.name = "addi2"} : i32
    %29 = arith.addi %19, %20 {handshake.name = "addi3"} : i32
    %30 = arith.addi %29, %c4_i32 {handshake.name = "addi4"} : i32
    %31 = arith.index_cast %30 {handshake.name = "index_cast3"} : i32 to index
    %32 = memref.load %arg1[%31] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : memref<9xi32>
    %33 = arith.muli %12, %32 {handshake.name = "muli3"} : i32
    %34 = arith.addi %22, %33 {handshake.name = "addi5"} : i32
    %35 = arith.addi %20, %c1_i32_5 {handshake.name = "addi6"} : i32
    %36 = arith.cmpi ult, %35, %c2_i32 {handshake.name = "cmpi3"} : i32
    cf.cond_br %36, ^bb8, ^bb9(%34, %28 : i32, i32) {handshake.name = "cond_br3"}
  ^bb8:  // pred: ^bb7
    %c2_i32_6 = arith.constant {handshake.name = "constant20"} 2 : i32
    %c4_i32_7 = arith.constant {handshake.name = "constant21"} 4 : i32
    %37 = arith.addi %17, %35 {handshake.name = "addi7"} : i32
    %38 = arith.addi %37, %c4_i32_7 {handshake.name = "addi8"} : i32
    %39 = arith.index_cast %38 {handshake.name = "index_cast4"} : i32 to index
    %40 = memref.load %arg2[%39] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : memref<9xi32>
    %41 = arith.muli %9, %40 {handshake.name = "muli4"} : i32
    %42 = arith.addi %28, %41 {handshake.name = "addi9"} : i32
    %43 = arith.addi %19, %35 {handshake.name = "addi10"} : i32
    %44 = arith.addi %43, %c4_i32_7 {handshake.name = "addi11"} : i32
    %45 = arith.index_cast %44 {handshake.name = "index_cast5"} : i32 to index
    %46 = memref.load %arg1[%45] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load5"} : memref<9xi32>
    %47 = arith.muli %12, %46 {handshake.name = "muli5"} : i32
    %48 = arith.addi %34, %47 {handshake.name = "addi12"} : i32
    %49 = arith.addi %20, %c2_i32_6 {handshake.name = "addi13"} : i32
    cf.br ^bb7(%49, %42, %48 : i32, i32, i32) {handshake.name = "br4"}
  ^bb9(%50: i32, %51: i32):  // pred: ^bb7
    %c2_i32_8 = arith.constant {handshake.name = "constant22"} 2 : i32
    %c1_i32_9 = arith.constant {handshake.name = "constant23"} 1 : i32
    %52 = arith.addi %13, %c1_i32_9 {handshake.name = "addi14"} : i32
    %53 = arith.cmpi ne, %52, %c2_i32_8 {handshake.name = "cmpi4"} : i32
    cf.cond_br %53, ^bb6(%52, %51, %50 : i32, i32, i32), ^bb10(%50, %51 : i32, i32) {handshake.name = "cond_br4"}
  ^bb10(%54: i32, %55: i32):  // pred: ^bb9
    %c255_i32 = arith.constant {handshake.name = "constant24"} 255 : i32
    %c0_i32_10 = arith.constant {handshake.name = "constant25"} 0 : i32
    %56 = arith.cmpi sgt, %54, %c255_i32 {handshake.name = "cmpi5"} : i32
    %57 = arith.select %56, %c255_i32, %54 {handshake.name = "select0"} : i32
    %58 = arith.cmpi slt, %57, %c0_i32_10 {handshake.name = "cmpi6"} : i32
    %59 = arith.select %58, %c0_i32_10, %57 {handshake.name = "select1"} : i32
    %60 = arith.cmpi sgt, %55, %c255_i32 {handshake.name = "cmpi7"} : i32
    %61 = arith.select %60, %c255_i32, %55 {handshake.name = "select2"} : i32
    %62 = arith.cmpi slt, %61, %c0_i32_10 {handshake.name = "cmpi8"} : i32
    %63 = arith.select %62, %c0_i32_10, %61 {handshake.name = "select3"} : i32
    %64 = arith.addi %59, %63 {handshake.name = "addi15"} : i32
    %65 = arith.addi %2, %64 {handshake.name = "addi16"} : i32
    cf.br ^bb11(%65 : i32) {handshake.name = "br5"}
  ^bb11(%66: i32):  // 3 preds: ^bb3, ^bb4, ^bb10
    %c15_i32 = arith.constant {handshake.name = "constant26"} 15 : i32
    %c255_i32_11 = arith.constant {handshake.name = "constant27"} 255 : i32
    %c1_i32_12 = arith.constant {handshake.name = "constant28"} 1 : i32
    %67 = arith.andi %66, %c255_i32_11 {handshake.name = "andi0"} : i32
    %68 = arith.xori %67, %c255_i32_11 {handshake.name = "xori0"} : i32
    %69 = arith.addi %3, %1 {handshake.name = "addi17"} : i32
    %70 = arith.extui %69 {handshake.name = "extui2"} : i32 to i64
    %71 = arith.index_cast %70 {handshake.name = "index_cast6"} : i64 to index
    memref.store %68, %arg3[%71] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : memref<256xi32>
    %72 = arith.addi %3, %c1_i32_12 {handshake.name = "addi18"} : i32
    %73 = arith.cmpi ne, %72, %c15_i32 {handshake.name = "cmpi9"} : i32
    cf.cond_br %73, ^bb2(%66, %72 : i32, i32), ^bb12(%66 : i32) {handshake.name = "cond_br5"}
  ^bb12(%74: i32):  // pred: ^bb11
    %c15_i32_13 = arith.constant {handshake.name = "constant29"} 15 : i32
    %c1_i32_14 = arith.constant {handshake.name = "constant30"} 1 : i32
    %75 = arith.addi %1, %c1_i32_14 {handshake.name = "addi19"} : i32
    %76 = arith.cmpi ne, %75, %c15_i32_13 {handshake.name = "cmpi10"} : i32
    cf.cond_br %76, ^bb1(%74, %75 : i32, i32), ^bb13(%74 : i32) {handshake.name = "cond_br6"}
  ^bb13(%77: i32):  // pred: ^bb12
    return {handshake.name = "return0"} %77 : i32
  }
}

