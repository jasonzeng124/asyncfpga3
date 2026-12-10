module {
  func.func @matrix(%arg0: memref<900xi32> {handshake.arg_name = "inA"}, %arg1: memref<900xi32> {handshake.arg_name = "inB"}, %arg2: memref<900xi32> {handshake.arg_name = "outC"}) {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    cf.br ^bb1(%c0_i32 : i32) {handshake.name = "br0"}
  ^bb1(%0: i32):  // 2 preds: ^bb0, ^bb5
    %c0_i32_0 = arith.constant {handshake.name = "constant9"} 0 : i32
    %1 = arith.extui %0 {handshake.name = "extui0"} : i32 to i64
    %2 = arith.extui %0 {handshake.name = "extui1"} : i32 to i64
    cf.br ^bb2(%c0_i32_0 : i32) {handshake.name = "br1"}
  ^bb2(%3: i32):  // 2 preds: ^bb1, ^bb4
    %c0_i32_1 = arith.constant {handshake.name = "constant10"} 0 : i32
    %4 = arith.extui %3 {handshake.name = "extui2"} : i32 to i64
    cf.br ^bb3(%c0_i32_1, %c0_i32_1 : i32, i32) {handshake.name = "br2"}
  ^bb3(%5: i32, %6: i32):  // 2 preds: ^bb2, ^bb3
    %c30_i32 = arith.constant {handshake.name = "constant11"} 30 : i32
    %c2_i32 = arith.constant {handshake.name = "constant12"} 2 : i32
    %c1_i32 = arith.constant {handshake.name = "constant13"} 1 : i32
    %c4_i64 = arith.constant {handshake.name = "constant14"} 4 : i64
    %c3_i64 = arith.constant {handshake.name = "constant15"} 3 : i64
    %c2_i64 = arith.constant {handshake.name = "constant16"} 2 : i64
    %c1_i64 = arith.constant {handshake.name = "constant17"} 1 : i64
    %7 = arith.extui %5 {handshake.name = "extui3"} : i32 to i64
    %8 = arith.shli %1, %c1_i64 {handshake.name = "shli0"} : i64
    %9 = arith.shli %1, %c2_i64 {handshake.name = "shli1"} : i64
    %10 = arith.addi %8, %9 {handshake.name = "addi11"} : i64
    %11 = arith.shli %1, %c3_i64 {handshake.name = "shli2"} : i64
    %12 = arith.shli %1, %c4_i64 {handshake.name = "shli3"} : i64
    %13 = arith.addi %11, %12 {handshake.name = "addi12"} : i64
    %14 = arith.addi %10, %13 {handshake.name = "addi13"} : i64
    %15 = arith.addi %14, %7 {handshake.name = "addi0"} : i64
    %16 = arith.index_cast %15 {handshake.name = "index_cast0"} : i64 to index
    %17 = memref.load %arg0[%16] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : memref<900xi32>
    %18 = arith.extui %5 {handshake.name = "extui4"} : i32 to i64
    %19 = arith.shli %18, %c1_i64 {handshake.name = "shli4"} : i64
    %20 = arith.shli %18, %c2_i64 {handshake.name = "shli5"} : i64
    %21 = arith.addi %19, %20 {handshake.name = "addi14"} : i64
    %22 = arith.shli %18, %c3_i64 {handshake.name = "shli6"} : i64
    %23 = arith.shli %18, %c4_i64 {handshake.name = "shli7"} : i64
    %24 = arith.addi %22, %23 {handshake.name = "addi15"} : i64
    %25 = arith.addi %21, %24 {handshake.name = "addi16"} : i64
    %26 = arith.addi %25, %4 {handshake.name = "addi1"} : i64
    %27 = arith.index_cast %26 {handshake.name = "index_cast1"} : i64 to index
    %28 = memref.load %arg1[%27] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : memref<900xi32>
    %29 = arith.muli %17, %28 {handshake.name = "muli2"} : i32
    %30 = arith.addi %6, %29 {handshake.name = "addi2"} : i32
    %31 = arith.addi %5, %c1_i32 {handshake.name = "addi3"} : i32
    %32 = arith.extui %31 {handshake.name = "extui5"} : i32 to i64
    %33 = arith.shli %1, %c1_i64 {handshake.name = "shli8"} : i64
    %34 = arith.shli %1, %c2_i64 {handshake.name = "shli9"} : i64
    %35 = arith.addi %33, %34 {handshake.name = "addi17"} : i64
    %36 = arith.shli %1, %c3_i64 {handshake.name = "shli10"} : i64
    %37 = arith.shli %1, %c4_i64 {handshake.name = "shli11"} : i64
    %38 = arith.addi %36, %37 {handshake.name = "addi18"} : i64
    %39 = arith.addi %35, %38 {handshake.name = "addi19"} : i64
    %40 = arith.addi %39, %32 {handshake.name = "addi4"} : i64
    %41 = arith.index_cast %40 {handshake.name = "index_cast2"} : i64 to index
    %42 = memref.load %arg0[%41] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : memref<900xi32>
    %43 = arith.extui %31 {handshake.name = "extui6"} : i32 to i64
    %44 = arith.shli %43, %c1_i64 {handshake.name = "shli12"} : i64
    %45 = arith.shli %43, %c2_i64 {handshake.name = "shli13"} : i64
    %46 = arith.addi %44, %45 {handshake.name = "addi20"} : i64
    %47 = arith.shli %43, %c3_i64 {handshake.name = "shli14"} : i64
    %48 = arith.shli %43, %c4_i64 {handshake.name = "shli15"} : i64
    %49 = arith.addi %47, %48 {handshake.name = "addi21"} : i64
    %50 = arith.addi %46, %49 {handshake.name = "addi22"} : i64
    %51 = arith.addi %50, %4 {handshake.name = "addi5"} : i64
    %52 = arith.index_cast %51 {handshake.name = "index_cast3"} : i64 to index
    %53 = memref.load %arg1[%52] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : memref<900xi32>
    %54 = arith.muli %42, %53 {handshake.name = "muli5"} : i32
    %55 = arith.addi %30, %54 {handshake.name = "addi6"} : i32
    %56 = arith.addi %5, %c2_i32 {handshake.name = "addi7"} : i32
    %57 = arith.cmpi ult, %56, %c30_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %57, ^bb3(%56, %55 : i32, i32), ^bb4(%55 : i32) {handshake.name = "cond_br0"}
  ^bb4(%58: i32):  // pred: ^bb3
    %c30_i32_2 = arith.constant {handshake.name = "constant18"} 30 : i32
    %c1_i32_3 = arith.constant {handshake.name = "constant19"} 1 : i32
    %c4_i64_4 = arith.constant {handshake.name = "constant20"} 4 : i64
    %c3_i64_5 = arith.constant {handshake.name = "constant21"} 3 : i64
    %c2_i64_6 = arith.constant {handshake.name = "constant22"} 2 : i64
    %c1_i64_7 = arith.constant {handshake.name = "constant23"} 1 : i64
    %59 = arith.extui %3 {handshake.name = "extui7"} : i32 to i64
    %60 = arith.shli %2, %c1_i64_7 {handshake.name = "shli16"} : i64
    %61 = arith.shli %2, %c2_i64_6 {handshake.name = "shli17"} : i64
    %62 = arith.addi %60, %61 {handshake.name = "addi23"} : i64
    %63 = arith.shli %2, %c3_i64_5 {handshake.name = "shli18"} : i64
    %64 = arith.shli %2, %c4_i64_4 {handshake.name = "shli19"} : i64
    %65 = arith.addi %63, %64 {handshake.name = "addi24"} : i64
    %66 = arith.addi %62, %65 {handshake.name = "addi25"} : i64
    %67 = arith.addi %66, %59 {handshake.name = "addi8"} : i64
    %68 = arith.index_cast %67 {handshake.name = "index_cast4"} : i64 to index
    memref.store %58, %arg2[%68] {handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : memref<900xi32>
    %69 = arith.addi %3, %c1_i32_3 {handshake.name = "addi9"} : i32
    %70 = arith.cmpi ne, %69, %c30_i32_2 {handshake.name = "cmpi1"} : i32
    cf.cond_br %70, ^bb2(%69 : i32), ^bb5 {handshake.name = "cond_br1"}
  ^bb5:  // pred: ^bb4
    %c30_i32_8 = arith.constant {handshake.name = "constant24"} 30 : i32
    %c1_i32_9 = arith.constant {handshake.name = "constant25"} 1 : i32
    %71 = arith.addi %0, %c1_i32_9 {handshake.name = "addi10"} : i32
    %72 = arith.cmpi ne, %71, %c30_i32_8 {handshake.name = "cmpi2"} : i32
    cf.cond_br %72, ^bb1(%71 : i32), ^bb6 {handshake.name = "cond_br2"}
  ^bb6:  // pred: ^bb5
    return {handshake.name = "return0"}
  }
}

