module {
  func.func @ns_search(%arg0: i32 {handshake.arg_name = "x"}, %arg1: memref<625xi32> {handshake.arg_name = "keys"}, %arg2: memref<625xi32> {handshake.arg_name = "answer"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32 : i32) {handshake.name = "br0"}
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb9
    %c0_i32_0 = arith.constant {handshake.name = "constant11"} 0 : i32
    %1 = arith.extui %0 {handshake.name = "extui0"} : i32 to i64
    cf.br ^bb2(%c0_i32_0 : i32) {handshake.name = "br1"}
  ^bb2(%2: i32):  // 2 preds: ^bb1, ^bb8
    %c0_i32_1 = arith.constant {handshake.name = "constant12"} 0 : i32
    %3 = arith.extui %2 {handshake.name = "extui1"} : i32 to i64
    cf.br ^bb3(%c0_i32_1 : i32) {handshake.name = "br2"}
  ^bb3(%4: i32):  // 2 preds: ^bb2, ^bb7
    %c0_i32_2 = arith.constant {handshake.name = "constant13"} 0 : i32
    %c5_i64 = arith.constant {handshake.name = "constant14"} 5 : i64
    %c6_i64 = arith.constant {handshake.name = "constant15"} 6 : i64
    %c4_i64 = arith.constant {handshake.name = "constant16"} 4 : i64
    %c3_i64 = arith.constant {handshake.name = "constant17"} 3 : i64
    %c2_i64 = arith.constant {handshake.name = "constant18"} 2 : i64
    %5 = arith.extui %4 {handshake.name = "extui2"} : i32 to i64
    %6 = arith.shli %1, %c2_i64 {handshake.name = "shli0"} : i64
    %7 = arith.shli %1, %c3_i64 {handshake.name = "shli1"} : i64
    %8 = arith.addi %6, %7 {handshake.name = "addi1"} : i64
    %9 = arith.addi %1, %8 {handshake.name = "addi14"} : i64
    %10 = arith.shli %1, %c4_i64 {handshake.name = "shli2"} : i64
    %11 = arith.shli %1, %c5_i64 {handshake.name = "shli3"} : i64
    %12 = arith.shli %1, %c6_i64 {handshake.name = "shli4"} : i64
    %13 = arith.addi %11, %12 {handshake.name = "addi15"} : i64
    %14 = arith.addi %10, %13 {handshake.name = "addi16"} : i64
    %15 = arith.addi %9, %14 {handshake.name = "addi17"} : i64
    %16 = arith.shli %3, %c3_i64 {handshake.name = "shli5"} : i64
    %17 = arith.shli %3, %c4_i64 {handshake.name = "shli6"} : i64
    %18 = arith.addi %16, %17 {handshake.name = "addi18"} : i64
    %19 = arith.addi %3, %18 {handshake.name = "addi19"} : i64
    %20 = arith.shli %5, %c2_i64 {handshake.name = "shli7"} : i64
    %21 = arith.addi %5, %20 {handshake.name = "addi20"} : i64
    %22 = arith.addi %15, %19 {handshake.name = "addi0"} : i64
    %23 = arith.addi %22, %21 {handshake.name = "addi2"} : i64
    %24 = arith.index_cast %23 {handshake.name = "index_cast0"} : i64 to index
    %25 = memref.load %arg1[%24] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<625xi32>
    cf.br ^bb4(%c0_i32_2, %25 : i32, i32) {handshake.name = "br3"}
  ^bb4(%26: i32, %27: i32):  // 2 preds: ^bb3, ^bb4
    %c5_i32 = arith.constant {handshake.name = "constant19"} 5 : i32
    %c1_i32 = arith.constant {handshake.name = "constant20"} 1 : i32
    %c5_i64_3 = arith.constant {handshake.name = "constant21"} 5 : i64
    %c6_i64_4 = arith.constant {handshake.name = "constant22"} 6 : i64
    %c4_i64_5 = arith.constant {handshake.name = "constant23"} 4 : i64
    %c3_i64_6 = arith.constant {handshake.name = "constant24"} 3 : i64
    %c2_i64_7 = arith.constant {handshake.name = "constant25"} 2 : i64
    %28 = arith.addi %26, %c1_i32 {handshake.name = "addi3"} : i32
    %29 = arith.cmpi ult, %28, %c5_i32 {handshake.name = "cmpi0"} : i32
    %30 = arith.select %29, %28, %26 {handshake.name = "select0"} : i32
    %31 = arith.extui %30 {handshake.name = "extui3"} : i32 to i64
    %32 = arith.shli %1, %c2_i64_7 {handshake.name = "shli8"} : i64
    %33 = arith.shli %1, %c3_i64_6 {handshake.name = "shli9"} : i64
    %34 = arith.addi %32, %33 {handshake.name = "addi21"} : i64
    %35 = arith.addi %1, %34 {handshake.name = "addi22"} : i64
    %36 = arith.shli %1, %c4_i64_5 {handshake.name = "shli10"} : i64
    %37 = arith.shli %1, %c5_i64_3 {handshake.name = "shli11"} : i64
    %38 = arith.shli %1, %c6_i64_4 {handshake.name = "shli12"} : i64
    %39 = arith.addi %37, %38 {handshake.name = "addi23"} : i64
    %40 = arith.addi %36, %39 {handshake.name = "addi24"} : i64
    %41 = arith.addi %35, %40 {handshake.name = "addi25"} : i64
    %42 = arith.shli %3, %c3_i64_6 {handshake.name = "shli13"} : i64
    %43 = arith.shli %3, %c4_i64_5 {handshake.name = "shli14"} : i64
    %44 = arith.addi %42, %43 {handshake.name = "addi26"} : i64
    %45 = arith.addi %3, %44 {handshake.name = "addi27"} : i64
    %46 = arith.shli %5, %c2_i64_7 {handshake.name = "shli15"} : i64
    %47 = arith.addi %5, %46 {handshake.name = "addi28"} : i64
    %48 = arith.addi %41, %45 {handshake.name = "addi4"} : i64
    %49 = arith.addi %47, %31 {handshake.name = "addi5"} : i64
    %50 = arith.addi %48, %49 {handshake.name = "addi6"} : i64
    %51 = arith.index_cast %50 {handshake.name = "index_cast1"} : i64 to index
    %52 = memref.load %arg1[%51] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : memref<625xi32>
    %53 = arith.cmpi eq, %27, %arg0 {handshake.name = "cmpi1"} : i32
    %54 = arith.cmpi ne, %27, %arg0 {handshake.name = "cmpi5"} : i32
    %55 = arith.andi %54, %29 {handshake.name = "andi0"} : i1
    cf.cond_br %55, ^bb4(%28, %52 : i32, i32), ^bb5 {handshake.name = "cond_br0"}
  ^bb5:  // pred: ^bb4
    cf.cond_br %53, ^bb6(%0, %2, %4, %26 : i32, i32, i32, i32), ^bb7 {handshake.name = "cond_br1"}
  ^bb6(%56: i32, %57: i32, %58: i32, %59: i32):  // pred: ^bb5
    %c5_i64_8 = arith.constant {handshake.name = "constant26"} 5 : i64
    %c6_i64_9 = arith.constant {handshake.name = "constant27"} 6 : i64
    %c4_i64_10 = arith.constant {handshake.name = "constant28"} 4 : i64
    %c3_i64_11 = arith.constant {handshake.name = "constant29"} 3 : i64
    %c2_i64_12 = arith.constant {handshake.name = "constant30"} 2 : i64
    %60 = arith.extui %56 {handshake.name = "extui4"} : i32 to i64
    %61 = arith.extui %57 {handshake.name = "extui5"} : i32 to i64
    %62 = arith.extui %58 {handshake.name = "extui6"} : i32 to i64
    %63 = arith.extui %59 {handshake.name = "extui7"} : i32 to i64
    %64 = arith.shli %60, %c2_i64_12 {handshake.name = "shli16"} : i64
    %65 = arith.shli %60, %c3_i64_11 {handshake.name = "shli17"} : i64
    %66 = arith.addi %64, %65 {handshake.name = "addi29"} : i64
    %67 = arith.addi %60, %66 {handshake.name = "addi30"} : i64
    %68 = arith.shli %60, %c4_i64_10 {handshake.name = "shli18"} : i64
    %69 = arith.shli %60, %c5_i64_8 {handshake.name = "shli19"} : i64
    %70 = arith.shli %60, %c6_i64_9 {handshake.name = "shli20"} : i64
    %71 = arith.addi %69, %70 {handshake.name = "addi31"} : i64
    %72 = arith.addi %68, %71 {handshake.name = "addi32"} : i64
    %73 = arith.addi %67, %72 {handshake.name = "addi33"} : i64
    %74 = arith.shli %61, %c3_i64_11 {handshake.name = "shli21"} : i64
    %75 = arith.shli %61, %c4_i64_10 {handshake.name = "shli22"} : i64
    %76 = arith.addi %74, %75 {handshake.name = "addi34"} : i64
    %77 = arith.addi %61, %76 {handshake.name = "addi35"} : i64
    %78 = arith.shli %62, %c2_i64_12 {handshake.name = "shli23"} : i64
    %79 = arith.addi %62, %78 {handshake.name = "addi36"} : i64
    %80 = arith.addi %73, %77 {handshake.name = "addi7"} : i64
    %81 = arith.addi %79, %63 {handshake.name = "addi8"} : i64
    %82 = arith.addi %80, %81 {handshake.name = "addi9"} : i64
    %83 = arith.index_cast %82 {handshake.name = "index_cast2"} : i64 to index
    %84 = memref.load %arg2[%83] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<625xi32>
    %85 = arith.addi %84, %27 {handshake.name = "addi10"} : i32
    cf.br ^bb10(%85 : i32) {handshake.name = "br4"}
  ^bb7:  // pred: ^bb5
    %c5_i32_13 = arith.constant {handshake.name = "constant31"} 5 : i32
    %c1_i32_14 = arith.constant {handshake.name = "constant32"} 1 : i32
    %86 = arith.addi %4, %c1_i32_14 {handshake.name = "addi11"} : i32
    %87 = arith.cmpi ult, %86, %c5_i32_13 {handshake.name = "cmpi2"} : i32
    cf.cond_br %87, ^bb3(%86 : i32), ^bb8 {handshake.name = "cond_br2"}
  ^bb8:  // pred: ^bb7
    %c5_i32_15 = arith.constant {handshake.name = "constant33"} 5 : i32
    %c1_i32_16 = arith.constant {handshake.name = "constant34"} 1 : i32
    %88 = arith.addi %2, %c1_i32_16 {handshake.name = "addi12"} : i32
    %89 = arith.cmpi ult, %88, %c5_i32_15 {handshake.name = "cmpi3"} : i32
    cf.cond_br %89, ^bb2(%88 : i32), ^bb9 {handshake.name = "cond_br3"}
  ^bb9:  // pred: ^bb8
    %c-1_i32 = arith.constant {handshake.name = "constant35"} -1 : i32
    %c5_i32_17 = arith.constant {handshake.name = "constant36"} 5 : i32
    %c1_i32_18 = arith.constant {handshake.name = "constant37"} 1 : i32
    %90 = arith.addi %0, %c1_i32_18 {handshake.name = "addi13"} : i32
    %91 = arith.cmpi ult, %90, %c5_i32_17 {handshake.name = "cmpi4"} : i32
    cf.cond_br %91, ^bb1(%90 : i32), ^bb10(%c-1_i32 : i32) {handshake.name = "cond_br4"}
  ^bb10(%92: i32):  // 2 preds: ^bb6, ^bb9
    return {handshake.name = "return0"} %92 : i32
  }
}

