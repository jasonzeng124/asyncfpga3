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
    %5 = arith.extui %4 {handshake.name = "extui2"} : i32 to i64
    cf.br ^bb4(%c0_i32_2 : i32) {handshake.name = "br3"}
  ^bb4(%6: i32):  // 2 preds: ^bb3, ^bb6
    %c5_i64 = arith.constant {handshake.name = "constant14"} 5 : i64
    %c6_i64 = arith.constant {handshake.name = "constant15"} 6 : i64
    %c4_i64 = arith.constant {handshake.name = "constant16"} 4 : i64
    %c3_i64 = arith.constant {handshake.name = "constant17"} 3 : i64
    %c2_i64 = arith.constant {handshake.name = "constant18"} 2 : i64
    %7 = arith.extui %6 {handshake.name = "extui3"} : i32 to i64
    %8 = arith.shli %1, %c2_i64 {handshake.name = "shli0"} : i64
    %9 = arith.shli %1, %c3_i64 {handshake.name = "shli1"} : i64
    %10 = arith.addi %8, %9 {handshake.name = "addi14"} : i64
    %11 = arith.addi %1, %10 {handshake.name = "addi15"} : i64
    %12 = arith.shli %1, %c4_i64 {handshake.name = "shli2"} : i64
    %13 = arith.shli %1, %c5_i64 {handshake.name = "shli3"} : i64
    %14 = arith.shli %1, %c6_i64 {handshake.name = "shli4"} : i64
    %15 = arith.addi %13, %14 {handshake.name = "addi16"} : i64
    %16 = arith.addi %12, %15 {handshake.name = "addi17"} : i64
    %17 = arith.addi %11, %16 {handshake.name = "addi18"} : i64
    %18 = arith.shli %3, %c3_i64 {handshake.name = "shli5"} : i64
    %19 = arith.shli %3, %c4_i64 {handshake.name = "shli6"} : i64
    %20 = arith.addi %18, %19 {handshake.name = "addi19"} : i64
    %21 = arith.addi %3, %20 {handshake.name = "addi20"} : i64
    %22 = arith.shli %5, %c2_i64 {handshake.name = "shli7"} : i64
    %23 = arith.addi %5, %22 {handshake.name = "addi21"} : i64
    %24 = arith.addi %17, %21 {handshake.name = "addi0"} : i64
    %25 = arith.addi %23, %7 {handshake.name = "addi1"} : i64
    %26 = arith.addi %24, %25 {handshake.name = "addi2"} : i64
    %27 = arith.index_cast %26 {handshake.name = "index_cast0"} : i64 to index
    %28 = memref.load %arg1[%27] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<625xi32>
    %29 = arith.cmpi eq, %28, %arg0 {handshake.name = "cmpi0"} : i32
    cf.cond_br %29, ^bb5(%0, %2, %4, %6 : i32, i32, i32, i32), ^bb6 {handshake.name = "cond_br0"}
  ^bb5(%30: i32, %31: i32, %32: i32, %33: i32):  // pred: ^bb4
    %c5_i64_3 = arith.constant {handshake.name = "constant19"} 5 : i64
    %c6_i64_4 = arith.constant {handshake.name = "constant20"} 6 : i64
    %c4_i64_5 = arith.constant {handshake.name = "constant21"} 4 : i64
    %c3_i64_6 = arith.constant {handshake.name = "constant22"} 3 : i64
    %c2_i64_7 = arith.constant {handshake.name = "constant23"} 2 : i64
    %34 = arith.extui %30 {handshake.name = "extui4"} : i32 to i64
    %35 = arith.extui %31 {handshake.name = "extui5"} : i32 to i64
    %36 = arith.extui %32 {handshake.name = "extui6"} : i32 to i64
    %37 = arith.extui %33 {handshake.name = "extui7"} : i32 to i64
    %38 = arith.shli %34, %c2_i64_7 {handshake.name = "shli8"} : i64
    %39 = arith.shli %34, %c3_i64_6 {handshake.name = "shli9"} : i64
    %40 = arith.addi %38, %39 {handshake.name = "addi22"} : i64
    %41 = arith.addi %34, %40 {handshake.name = "addi23"} : i64
    %42 = arith.shli %34, %c4_i64_5 {handshake.name = "shli10"} : i64
    %43 = arith.shli %34, %c5_i64_3 {handshake.name = "shli11"} : i64
    %44 = arith.shli %34, %c6_i64_4 {handshake.name = "shli12"} : i64
    %45 = arith.addi %43, %44 {handshake.name = "addi24"} : i64
    %46 = arith.addi %42, %45 {handshake.name = "addi25"} : i64
    %47 = arith.addi %41, %46 {handshake.name = "addi26"} : i64
    %48 = arith.shli %35, %c3_i64_6 {handshake.name = "shli13"} : i64
    %49 = arith.shli %35, %c4_i64_5 {handshake.name = "shli14"} : i64
    %50 = arith.addi %48, %49 {handshake.name = "addi27"} : i64
    %51 = arith.addi %35, %50 {handshake.name = "addi28"} : i64
    %52 = arith.shli %36, %c2_i64_7 {handshake.name = "shli15"} : i64
    %53 = arith.addi %36, %52 {handshake.name = "addi29"} : i64
    %54 = arith.addi %47, %51 {handshake.name = "addi3"} : i64
    %55 = arith.addi %53, %37 {handshake.name = "addi4"} : i64
    %56 = arith.addi %54, %55 {handshake.name = "addi5"} : i64
    %57 = arith.index_cast %56 {handshake.name = "index_cast1"} : i64 to index
    %58 = memref.load %arg2[%57] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : memref<625xi32>
    %59 = arith.extui %30 {handshake.name = "extui8"} : i32 to i64
    %60 = arith.extui %31 {handshake.name = "extui9"} : i32 to i64
    %61 = arith.extui %32 {handshake.name = "extui10"} : i32 to i64
    %62 = arith.extui %33 {handshake.name = "extui11"} : i32 to i64
    %63 = arith.shli %59, %c2_i64_7 {handshake.name = "shli16"} : i64
    %64 = arith.shli %59, %c3_i64_6 {handshake.name = "shli17"} : i64
    %65 = arith.addi %63, %64 {handshake.name = "addi30"} : i64
    %66 = arith.addi %59, %65 {handshake.name = "addi31"} : i64
    %67 = arith.shli %59, %c4_i64_5 {handshake.name = "shli18"} : i64
    %68 = arith.shli %59, %c5_i64_3 {handshake.name = "shli19"} : i64
    %69 = arith.shli %59, %c6_i64_4 {handshake.name = "shli20"} : i64
    %70 = arith.addi %68, %69 {handshake.name = "addi32"} : i64
    %71 = arith.addi %67, %70 {handshake.name = "addi33"} : i64
    %72 = arith.addi %66, %71 {handshake.name = "addi34"} : i64
    %73 = arith.shli %60, %c3_i64_6 {handshake.name = "shli21"} : i64
    %74 = arith.shli %60, %c4_i64_5 {handshake.name = "shli22"} : i64
    %75 = arith.addi %73, %74 {handshake.name = "addi35"} : i64
    %76 = arith.addi %60, %75 {handshake.name = "addi36"} : i64
    %77 = arith.shli %61, %c2_i64_7 {handshake.name = "shli23"} : i64
    %78 = arith.addi %61, %77 {handshake.name = "addi37"} : i64
    %79 = arith.addi %72, %76 {handshake.name = "addi6"} : i64
    %80 = arith.addi %78, %62 {handshake.name = "addi7"} : i64
    %81 = arith.addi %79, %80 {handshake.name = "addi8"} : i64
    %82 = arith.index_cast %81 {handshake.name = "index_cast2"} : i64 to index
    %83 = memref.load %arg1[%82] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<625xi32>
    %84 = arith.addi %58, %83 {handshake.name = "addi9"} : i32
    cf.br ^bb10(%84 : i32) {handshake.name = "br4"}
  ^bb6:  // pred: ^bb4
    %c5_i32 = arith.constant {handshake.name = "constant24"} 5 : i32
    %c1_i32 = arith.constant {handshake.name = "constant25"} 1 : i32
    %85 = arith.addi %6, %c1_i32 {handshake.name = "addi10"} : i32
    %86 = arith.cmpi ult, %85, %c5_i32 {handshake.name = "cmpi1"} : i32
    cf.cond_br %86, ^bb4(%85 : i32), ^bb7 {handshake.name = "cond_br1"}
  ^bb7:  // pred: ^bb6
    %c5_i32_8 = arith.constant {handshake.name = "constant26"} 5 : i32
    %c1_i32_9 = arith.constant {handshake.name = "constant27"} 1 : i32
    %87 = arith.addi %4, %c1_i32_9 {handshake.name = "addi11"} : i32
    %88 = arith.cmpi ult, %87, %c5_i32_8 {handshake.name = "cmpi2"} : i32
    cf.cond_br %88, ^bb3(%87 : i32), ^bb8 {handshake.name = "cond_br2"}
  ^bb8:  // pred: ^bb7
    %c5_i32_10 = arith.constant {handshake.name = "constant28"} 5 : i32
    %c1_i32_11 = arith.constant {handshake.name = "constant29"} 1 : i32
    %89 = arith.addi %2, %c1_i32_11 {handshake.name = "addi12"} : i32
    %90 = arith.cmpi ult, %89, %c5_i32_10 {handshake.name = "cmpi3"} : i32
    cf.cond_br %90, ^bb2(%89 : i32), ^bb9 {handshake.name = "cond_br3"}
  ^bb9:  // pred: ^bb8
    %c-1_i32 = arith.constant {handshake.name = "constant30"} -1 : i32
    %c5_i32_12 = arith.constant {handshake.name = "constant31"} 5 : i32
    %c1_i32_13 = arith.constant {handshake.name = "constant32"} 1 : i32
    %91 = arith.addi %0, %c1_i32_13 {handshake.name = "addi13"} : i32
    %92 = arith.cmpi ult, %91, %c5_i32_12 {handshake.name = "cmpi4"} : i32
    cf.cond_br %92, ^bb1(%91 : i32), ^bb10(%c-1_i32 : i32) {handshake.name = "cond_br4"}
  ^bb10(%93: i32):  // 2 preds: ^bb5, ^bb9
    return {handshake.name = "return0"} %93 : i32
  }
}

