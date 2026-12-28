module {
  handshake.func @gcd(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %6 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %7 = merge %falseResult {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink1"} : <i1>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 0 : i32} : <>, <i32>
    %11 = cmpi eq, %8#1, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %12#2, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %12#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %12#0, %8#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink2"} : <i32>
    %13 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %15 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink3"} : <i1>
    %17:3 = fork [3] %result_10 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %18 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %19 = ori %14#1, %16#1 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i32>
    %20 = trunci %19 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %21 = constant %18 {handshake.bb = 2 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %22 = andi %20, %21 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %23 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %24 = cmpi eq, %22, %23 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i1>
    %25:4 = fork [4] %24 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %25#0, %14#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %25#1, %16#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %26 = constant %17#1 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_16, %falseResult_17 = cond_br %25#3, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %27 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %28 = extui %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %25#2, %17#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %29 = mux %32#0 [%trueResult_12, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %32#1 [%trueResult_14, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %32#2 [%28, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %32:3 = fork [3] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i1>
    %33 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %37 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %40 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 4 : i32} : <>, <i32>
    %cs0_7s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_7"} : <>
    %cs0_7c = constant %cs0_7s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_7", value = 1 : i32} : <>, <i32>
    %41 = shrsi %29, %cs0_7c {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %cs0_6s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_6"} : <>
    %cs0_6c = constant %cs0_6s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_6", value = 1 : i32} : <>, <i32>
    %43 = shrsi %30, %cs0_6c {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %45 = ori %42#1, %44#1 {handshake.bb = 3 : ui32, handshake.name = "ori1"} : <i32>
    %46 = trunci %45 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %cs1_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %48 = andi %46, %cs1_0c {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %cs2_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = false} : <>, <i1>
    %50 = cmpi eq, %48, %cs2_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %cs0_5s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_5"} : <>
    %cs0_5c = constant %cs0_5s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_5", value = 1 : i32} : <>, <i32>
    %51 = shrsi %42#0, %cs0_5c {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %cs0_4s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_4"} : <>
    %cs0_4c = constant %cs0_4s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_4", value = 1 : i32} : <>, <i32>
    %53 = shrsi %44#0, %cs0_4c {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %55 = ori %52#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "ori2"} : <i32>
    %56 = trunci %55 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %cs3_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = true} : <>, <i1>
    %58 = andi %56, %cs3_0c {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i1>
    %cs4_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %60 = cmpi eq, %58, %cs4_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i1>
    %61 = andi %50, %60 {handshake.bb = 3 : ui32, handshake.name = "andi17"} : <i1>
    %cs0_3s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_3"} : <>
    %cs0_3c = constant %cs0_3s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_3", value = 1 : i32} : <>, <i32>
    %62 = shrsi %52#0, %cs0_3c {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %cs0_2s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_2"} : <>
    %cs0_2c = constant %cs0_2s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_2", value = 1 : i32} : <>, <i32>
    %64 = shrsi %54#0, %cs0_2c {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %66 = ori %63#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "ori3"} : <i32>
    %67 = trunci %66 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %cs5_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %69 = andi %67, %cs5_0c {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %cs6_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %71 = cmpi eq, %69, %cs6_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i1>
    %72 = andi %61, %71 {handshake.bb = 3 : ui32, handshake.name = "andi18"} : <i1>
    %cs0_1s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_1", value = 1 : i32} : <>, <i32>
    %73 = shrsi %63#0, %cs0_1c {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %cs0_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_0", value = 1 : i32} : <>, <i32>
    %75 = shrsi %65#0, %cs0_0c {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %77 = addi %31, %40 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %78 = ori %74#1, %76#1 {handshake.bb = 3 : ui32, handshake.name = "ori4"} : <i32>
    %79 = trunci %78 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %80 = constant %33 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = true} : <>, <i1>
    %81 = andi %79, %80 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i1>
    %82 = constant %37 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %83 = cmpi eq, %81, %82 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i1>
    %84 = andi %72, %83 {handshake.bb = 3 : ui32, handshake.name = "andi19"} : <i1>
    %85:4 = fork [4] %84 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %85#3, %74#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %85#2, %76#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %85#1, %77 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %85#0, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %86 = mux %89#0 [%27, %falseResult_27] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %87 = mux %89#1 [%falseResult_15, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %88 = mux %89#2 [%falseResult_13, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%falseResult_19, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %89:3 = fork [3] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i1>
    %90 = br %88 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %91 = br %86 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %92 = br %87 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %93 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <>
    %94 = mux %100#0 [%90, %falseResult_43] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %95:3 = fork [3] %94 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %96 = trunci %95#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %98 = mux %100#1 [%91, %falseResult_37] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %99 = mux %100#2 [%92, %falseResult_39] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%93, %falseResult_41]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %100:3 = fork [3] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %104 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %108 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %cs9_7s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_7"} : <>
    %cs9_7c = constant %cs9_7s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_7", value = 1 : i32} : <>, <i32>
    %110 = cmpi slt, %95#2, %cs9_7c {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %cs7_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %111 = andi %96, %cs7_0c {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %cs10_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs10_0", value = false} : <>, <i1>
    %113 = cmpi ne, %111, %cs10_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i1>
    %114 = ori %113, %110 {handshake.bb = 5 : ui32, handshake.name = "ori5"} : <i1>
    %115:2 = fork [2] %114 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i1>
    %cs9_6s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_6"} : <>
    %cs9_6c = constant %cs9_6s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_6", value = 1 : i32} : <>, <i32>
    %116 = shrsi %95#1, %cs9_6c {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %118 = trunci %117#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %cs9_5s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_5"} : <>
    %cs9_5c = constant %cs9_5s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_5", value = 1 : i32} : <>, <i32>
    %120 = cmpi slt, %117#2, %cs9_5c {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %cs11_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs11_0"} : <>
    %cs11_0c = constant %cs11_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs11_0", value = true} : <>, <i1>
    %121 = andi %118, %cs11_0c {handshake.bb = 5 : ui32, handshake.name = "andi6"} : <i1>
    %cs12_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs12_0"} : <>
    %cs12_0c = constant %cs12_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs12_0", value = false} : <>, <i1>
    %123 = cmpi ne, %121, %cs12_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi10"} : <i1>
    %124 = ori %123, %120 {handshake.bb = 5 : ui32, handshake.name = "ori6"} : <i1>
    %cs9_4s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_4"} : <>
    %cs9_4c = constant %cs9_4s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_4", value = 1 : i32} : <>, <i32>
    %125 = shrsi %117#1, %cs9_4c {handshake.bb = 5 : ui32, handshake.name = "shrsi9"} : <i32>
    %126:3 = fork [3] %125 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i32>
    %127 = trunci %126#0 {handshake.bb = 5 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %cs8_2s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs8_2"} : <>
    %cs8_2c = constant %cs8_2s {handshake.bb = 5 : ui32, handshake.name = "constant_cs8_2", value = true} : <>, <i1>
    %129 = xori %115#1, %cs8_2c {handshake.bb = 5 : ui32, handshake.name = "xori0"} : <i1>
    %130 = andi %129, %124 {handshake.bb = 5 : ui32, handshake.name = "andi20"} : <i1>
    %131 = ori %115#0, %130 {handshake.bb = 5 : ui32, handshake.name = "ori17"} : <i1>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %cs9_3s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_3"} : <>
    %cs9_3c = constant %cs9_3s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_3", value = 1 : i32} : <>, <i32>
    %133 = cmpi slt, %126#2, %cs9_3c {handshake.bb = 5 : ui32, handshake.name = "cmpi11"} : <i32>
    %cs13_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs13_0"} : <>
    %cs13_0c = constant %cs13_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs13_0", value = true} : <>, <i1>
    %134 = andi %127, %cs13_0c {handshake.bb = 5 : ui32, handshake.name = "andi7"} : <i1>
    %cs14_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs14_0"} : <>
    %cs14_0c = constant %cs14_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs14_0", value = false} : <>, <i1>
    %136 = cmpi ne, %134, %cs14_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi12"} : <i1>
    %137 = ori %136, %133 {handshake.bb = 5 : ui32, handshake.name = "ori7"} : <i1>
    %cs9_2s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_2"} : <>
    %cs9_2c = constant %cs9_2s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_2", value = 1 : i32} : <>, <i32>
    %138 = shrsi %126#1, %cs9_2c {handshake.bb = 5 : ui32, handshake.name = "shrsi10"} : <i32>
    %139:4 = fork [4] %138 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %140 = trunci %139#0 {handshake.bb = 5 : ui32, handshake.name = "trunci8"} : <i32> to <i1>
    %141 = constant %104 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %cs8_1s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs8_1"} : <>
    %cs8_1c = constant %cs8_1s {handshake.bb = 5 : ui32, handshake.name = "constant_cs8_1", value = true} : <>, <i1>
    %142 = xori %132#1, %cs8_1c {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i1>
    %143 = andi %142, %137 {handshake.bb = 5 : ui32, handshake.name = "andi21"} : <i1>
    %144 = ori %132#0, %143 {handshake.bb = 5 : ui32, handshake.name = "ori18"} : <i1>
    %145:2 = fork [2] %144 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i1>
    %cs9_1s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_1"} : <>
    %cs9_1c = constant %cs9_1s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_1", value = 1 : i32} : <>, <i32>
    %146 = cmpi slt, %139#3, %cs9_1c {handshake.bb = 5 : ui32, handshake.name = "cmpi13"} : <i32>
    %147 = andi %140, %141 {handshake.bb = 5 : ui32, handshake.name = "andi8"} : <i1>
    %148 = constant %108 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %149 = cmpi ne, %147, %148 {handshake.bb = 5 : ui32, handshake.name = "cmpi14"} : <i1>
    %150 = ori %149, %146 {handshake.bb = 5 : ui32, handshake.name = "ori8"} : <i1>
    %cs9_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs9_0", value = 1 : i32} : <>, <i32>
    %151 = shrsi %139#2, %cs9_0c {handshake.bb = 5 : ui32, handshake.name = "shrsi11"} : <i32>
    %cs8_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %152 = xori %145#1, %cs8_0c {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i1>
    %153 = andi %152, %150 {handshake.bb = 5 : ui32, handshake.name = "andi22"} : <i1>
    %154 = ori %145#0, %153 {handshake.bb = 5 : ui32, handshake.name = "ori19"} : <i1>
    %155:5 = fork [5] %154 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %155#4, %139#1 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink4"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %155#3, %98 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %155#2, %99 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %155#1, %result_32 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %155#0, %151 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink5"} : <i32>
    %156 = merge %trueResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge4"} : <i32>
    %157 = merge %trueResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i32>
    %158 = merge %trueResult_38 {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i32>
    %result_44, %index_45 = control_merge [%trueResult_40]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_45 {handshake.name = "sink6"} : <i1>
    %159 = br %158 {handshake.bb = 6 : ui32, handshake.name = "br8"} : <i32>
    %160 = br %157 {handshake.bb = 6 : ui32, handshake.name = "br9"} : <i32>
    %161 = br %156 {handshake.bb = 6 : ui32, handshake.name = "br10"} : <i32>
    %162 = br %result_44 {handshake.bb = 6 : ui32, handshake.name = "br11"} : <>
    %163 = mux %169#0 [%159, %falseResult_57] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %164:3 = fork [3] %163 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i32>
    %165 = trunci %164#0 {handshake.bb = 7 : ui32, handshake.name = "trunci9"} : <i32> to <i1>
    %167 = mux %169#1 [%160, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = mux %169#2 [%161, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%162, %falseResult_55]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %169:3 = fork [3] %index_47 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i1>
    %173 = source {handshake.bb = 7 : ui32, handshake.name = "source10"} : <>
    %177 = source {handshake.bb = 7 : ui32, handshake.name = "source11"} : <>
    %cs17_7s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_7"} : <>
    %cs17_7c = constant %cs17_7s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_7", value = 1 : i32} : <>, <i32>
    %179 = cmpi slt, %164#2, %cs17_7c {handshake.bb = 7 : ui32, handshake.name = "cmpi15"} : <i32>
    %cs15_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs15_0"} : <>
    %cs15_0c = constant %cs15_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs15_0", value = true} : <>, <i1>
    %180 = andi %165, %cs15_0c {handshake.bb = 7 : ui32, handshake.name = "andi9"} : <i1>
    %cs18_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs18_0"} : <>
    %cs18_0c = constant %cs18_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs18_0", value = false} : <>, <i1>
    %182 = cmpi ne, %180, %cs18_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi16"} : <i1>
    %183 = ori %182, %179 {handshake.bb = 7 : ui32, handshake.name = "ori9"} : <i1>
    %184:2 = fork [2] %183 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %cs17_6s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_6"} : <>
    %cs17_6c = constant %cs17_6s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_6", value = 1 : i32} : <>, <i32>
    %185 = shrsi %164#1, %cs17_6c {handshake.bb = 7 : ui32, handshake.name = "shrsi12"} : <i32>
    %186:3 = fork [3] %185 {handshake.bb = 7 : ui32, handshake.name = "fork43"} : <i32>
    %187 = trunci %186#0 {handshake.bb = 7 : ui32, handshake.name = "trunci10"} : <i32> to <i1>
    %cs17_5s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_5"} : <>
    %cs17_5c = constant %cs17_5s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_5", value = 1 : i32} : <>, <i32>
    %189 = cmpi slt, %186#2, %cs17_5c {handshake.bb = 7 : ui32, handshake.name = "cmpi17"} : <i32>
    %cs19_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs19_0"} : <>
    %cs19_0c = constant %cs19_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs19_0", value = true} : <>, <i1>
    %190 = andi %187, %cs19_0c {handshake.bb = 7 : ui32, handshake.name = "andi10"} : <i1>
    %cs20_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs20_0"} : <>
    %cs20_0c = constant %cs20_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs20_0", value = false} : <>, <i1>
    %192 = cmpi ne, %190, %cs20_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi18"} : <i1>
    %193 = ori %192, %189 {handshake.bb = 7 : ui32, handshake.name = "ori10"} : <i1>
    %cs17_4s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_4"} : <>
    %cs17_4c = constant %cs17_4s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_4", value = 1 : i32} : <>, <i32>
    %194 = shrsi %186#1, %cs17_4c {handshake.bb = 7 : ui32, handshake.name = "shrsi13"} : <i32>
    %195:3 = fork [3] %194 {handshake.bb = 7 : ui32, handshake.name = "fork44"} : <i32>
    %196 = trunci %195#0 {handshake.bb = 7 : ui32, handshake.name = "trunci11"} : <i32> to <i1>
    %cs16_2s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs16_2"} : <>
    %cs16_2c = constant %cs16_2s {handshake.bb = 7 : ui32, handshake.name = "constant_cs16_2", value = true} : <>, <i1>
    %198 = xori %184#1, %cs16_2c {handshake.bb = 7 : ui32, handshake.name = "xori3"} : <i1>
    %199 = andi %198, %193 {handshake.bb = 7 : ui32, handshake.name = "andi23"} : <i1>
    %200 = ori %184#0, %199 {handshake.bb = 7 : ui32, handshake.name = "ori20"} : <i1>
    %201:2 = fork [2] %200 {handshake.bb = 7 : ui32, handshake.name = "fork45"} : <i1>
    %cs17_3s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_3"} : <>
    %cs17_3c = constant %cs17_3s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_3", value = 1 : i32} : <>, <i32>
    %202 = cmpi slt, %195#2, %cs17_3c {handshake.bb = 7 : ui32, handshake.name = "cmpi19"} : <i32>
    %cs21_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs21_0"} : <>
    %cs21_0c = constant %cs21_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs21_0", value = true} : <>, <i1>
    %203 = andi %196, %cs21_0c {handshake.bb = 7 : ui32, handshake.name = "andi11"} : <i1>
    %cs22_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs22_0"} : <>
    %cs22_0c = constant %cs22_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs22_0", value = false} : <>, <i1>
    %205 = cmpi ne, %203, %cs22_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi20"} : <i1>
    %206 = ori %205, %202 {handshake.bb = 7 : ui32, handshake.name = "ori11"} : <i1>
    %cs17_2s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_2"} : <>
    %cs17_2c = constant %cs17_2s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_2", value = 1 : i32} : <>, <i32>
    %207 = shrsi %195#1, %cs17_2c {handshake.bb = 7 : ui32, handshake.name = "shrsi14"} : <i32>
    %208:4 = fork [4] %207 {handshake.bb = 7 : ui32, handshake.name = "fork46"} : <i32>
    %209 = trunci %208#0 {handshake.bb = 7 : ui32, handshake.name = "trunci12"} : <i32> to <i1>
    %210 = constant %173 {handshake.bb = 7 : ui32, handshake.name = "constant45", value = true} : <>, <i1>
    %cs16_1s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs16_1"} : <>
    %cs16_1c = constant %cs16_1s {handshake.bb = 7 : ui32, handshake.name = "constant_cs16_1", value = true} : <>, <i1>
    %211 = xori %201#1, %cs16_1c {handshake.bb = 7 : ui32, handshake.name = "xori4"} : <i1>
    %212 = andi %211, %206 {handshake.bb = 7 : ui32, handshake.name = "andi24"} : <i1>
    %213 = ori %201#0, %212 {handshake.bb = 7 : ui32, handshake.name = "ori21"} : <i1>
    %214:2 = fork [2] %213 {handshake.bb = 7 : ui32, handshake.name = "fork47"} : <i1>
    %cs17_1s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_1"} : <>
    %cs17_1c = constant %cs17_1s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_1", value = 1 : i32} : <>, <i32>
    %215 = cmpi slt, %208#3, %cs17_1c {handshake.bb = 7 : ui32, handshake.name = "cmpi21"} : <i32>
    %216 = andi %209, %210 {handshake.bb = 7 : ui32, handshake.name = "andi12"} : <i1>
    %217 = constant %177 {handshake.bb = 7 : ui32, handshake.name = "constant46", value = false} : <>, <i1>
    %218 = cmpi ne, %216, %217 {handshake.bb = 7 : ui32, handshake.name = "cmpi22"} : <i1>
    %219 = ori %218, %215 {handshake.bb = 7 : ui32, handshake.name = "ori12"} : <i1>
    %cs17_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs17_0"} : <>
    %cs17_0c = constant %cs17_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs17_0", value = 1 : i32} : <>, <i32>
    %220 = shrsi %208#2, %cs17_0c {handshake.bb = 7 : ui32, handshake.name = "shrsi15"} : <i32>
    %cs16_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs16_0"} : <>
    %cs16_0c = constant %cs16_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs16_0", value = true} : <>, <i1>
    %221 = xori %214#1, %cs16_0c {handshake.bb = 7 : ui32, handshake.name = "xori5"} : <i1>
    %222 = andi %221, %219 {handshake.bb = 7 : ui32, handshake.name = "andi25"} : <i1>
    %223 = ori %214#0, %222 {handshake.bb = 7 : ui32, handshake.name = "ori22"} : <i1>
    %224:5 = fork [5] %223 {handshake.bb = 7 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %224#4, %208#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink7"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %224#3, %167 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %224#2, %168 {handshake.bb = 7 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %224#1, %result_46 {handshake.bb = 7 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_56, %falseResult_57 = cond_br %224#0, %220 {handshake.bb = 7 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink8"} : <i32>
    %225 = merge %trueResult_48 {handshake.bb = 8 : ui32, handshake.name = "merge7"} : <i32>
    %226 = merge %trueResult_50 {handshake.bb = 8 : ui32, handshake.name = "merge8"} : <i32>
    %227 = merge %trueResult_52 {handshake.bb = 8 : ui32, handshake.name = "merge9"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 8 : ui32, handshake.name = "fork49"} : <i32>
    %result_58, %index_59 = control_merge [%trueResult_54]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_59 {handshake.name = "sink9"} : <i1>
    %229 = source {handshake.bb = 8 : ui32, handshake.name = "source12"} : <>
    %230 = constant %229 {handshake.bb = 8 : ui32, handshake.name = "constant17", value = 0 : i32} : <>, <i32>
    %231 = cmpi eq, %228#1, %230 {handshake.bb = 8 : ui32, handshake.name = "cmpi23"} : <i32>
    %232:4 = fork [4] %231 {handshake.bb = 8 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %232#3, %225 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %232#2, %226 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %232#1, %result_58 {handshake.bb = 8 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_66, %falseResult_67 = cond_br %232#0, %228#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink10"} : <i32>
    %233 = merge %trueResult_82 {handshake.bb = 9 : ui32, handshake.name = "merge10"} : <i32>
    %234:2 = fork [2] %233 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %235 = merge %trueResult_84 {handshake.bb = 9 : ui32, handshake.name = "merge11"} : <i32>
    %236 = merge %trueResult_86 {handshake.bb = 9 : ui32, handshake.name = "merge12"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %238 = merge %trueResult_88 {handshake.bb = 9 : ui32, handshake.name = "merge13"} : <i32>
    %239:2 = fork [2] %238 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i32>
    %result_68, %index_69 = control_merge [%trueResult_90]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_69 {handshake.name = "sink11"} : <i1>
    %240 = source {handshake.bb = 9 : ui32, handshake.name = "source13"} : <>
    %241 = constant %240 {handshake.bb = 9 : ui32, handshake.name = "constant18", value = 0 : i32} : <>, <i32>
    %242 = cmpi slt, %237#1, %239#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi24"} : <i32>
    %243 = select %242[%237#0, %239#0] {handshake.bb = 9 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %244 = cmpi eq, %234#1, %241 {handshake.bb = 9 : ui32, handshake.name = "cmpi25"} : <i32>
    %245:4 = fork [4] %244 {handshake.bb = 9 : ui32, handshake.name = "fork54"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %245#3, %243 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %245#2, %235 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %245#1, %result_68 {handshake.bb = 9 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_76, %falseResult_77 = cond_br %245#0, %234#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_76 {handshake.name = "sink12"} : <i32>
    %246 = mux %251#0 [%falseResult_67, %falseResult_77] {handshake.bb = 10 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %247:2 = fork [2] %246 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %248 = mux %251#1 [%falseResult_61, %falseResult_71] {handshake.bb = 10 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %249:2 = fork [2] %248 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %250 = mux %251#2 [%falseResult_63, %falseResult_73] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%falseResult_65, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %251:3 = fork [3] %index_79 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i1>
    %252 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %253 = constant %252 {handshake.bb = 10 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %254 = source {handshake.bb = 10 : ui32, handshake.name = "source15"} : <>
    %255 = constant %254 {handshake.bb = 10 : ui32, handshake.name = "constant20", value = 0 : i32} : <>, <i32>
    %256 = subi %247#1, %249#1 {handshake.bb = 10 : ui32, handshake.name = "subi0"} : <i32>
    %257:3 = fork [3] %256 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %258 = cmpi sgt, %257#2, %253 {handshake.bb = 10 : ui32, handshake.name = "cmpi26"} : <i32>
    %259 = subi %255, %257#1 {handshake.bb = 10 : ui32, handshake.name = "subi1"} : <i32>
    %260 = select %258[%257#0, %259] {handshake.bb = 10 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %261 = br %260 {handshake.bb = 10 : ui32, handshake.name = "br12"} : <i32>
    %262 = br %250 {handshake.bb = 10 : ui32, handshake.name = "br13"} : <i32>
    %263 = br %247#0 {handshake.bb = 10 : ui32, handshake.name = "br14"} : <i32>
    %264 = br %249#0 {handshake.bb = 10 : ui32, handshake.name = "br15"} : <i32>
    %265 = br %result_78 {handshake.bb = 10 : ui32, handshake.name = "br16"} : <>
    %266 = mux %273#0 [%261, %falseResult_93] {handshake.bb = 11 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %267:3 = fork [3] %266 {handshake.bb = 11 : ui32, handshake.name = "fork59"} : <i32>
    %268 = trunci %267#0 {handshake.bb = 11 : ui32, handshake.name = "trunci13"} : <i32> to <i1>
    %270 = mux %273#1 [%262, %falseResult_85] {handshake.bb = 11 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %271 = mux %273#2 [%263, %falseResult_87] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %272 = mux %273#3 [%264, %falseResult_89] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %result_80, %index_81 = control_merge [%265, %falseResult_91]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %273:4 = fork [4] %index_81 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i1>
    %277 = source {handshake.bb = 11 : ui32, handshake.name = "source17"} : <>
    %281 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %cs25_7s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_7"} : <>
    %cs25_7c = constant %cs25_7s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_7", value = 1 : i32} : <>, <i32>
    %283 = cmpi slt, %267#2, %cs25_7c {handshake.bb = 11 : ui32, handshake.name = "cmpi27"} : <i32>
    %cs23_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs23_0"} : <>
    %cs23_0c = constant %cs23_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs23_0", value = true} : <>, <i1>
    %284 = andi %268, %cs23_0c {handshake.bb = 11 : ui32, handshake.name = "andi13"} : <i1>
    %cs26_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs26_0"} : <>
    %cs26_0c = constant %cs26_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs26_0", value = false} : <>, <i1>
    %286 = cmpi ne, %284, %cs26_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi28"} : <i1>
    %287 = ori %286, %283 {handshake.bb = 11 : ui32, handshake.name = "ori13"} : <i1>
    %288:2 = fork [2] %287 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %cs25_6s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_6"} : <>
    %cs25_6c = constant %cs25_6s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_6", value = 1 : i32} : <>, <i32>
    %289 = shrsi %267#1, %cs25_6c {handshake.bb = 11 : ui32, handshake.name = "shrsi16"} : <i32>
    %290:3 = fork [3] %289 {handshake.bb = 11 : ui32, handshake.name = "fork66"} : <i32>
    %291 = trunci %290#0 {handshake.bb = 11 : ui32, handshake.name = "trunci14"} : <i32> to <i1>
    %cs25_5s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_5"} : <>
    %cs25_5c = constant %cs25_5s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_5", value = 1 : i32} : <>, <i32>
    %293 = cmpi slt, %290#2, %cs25_5c {handshake.bb = 11 : ui32, handshake.name = "cmpi29"} : <i32>
    %cs27_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs27_0"} : <>
    %cs27_0c = constant %cs27_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs27_0", value = true} : <>, <i1>
    %294 = andi %291, %cs27_0c {handshake.bb = 11 : ui32, handshake.name = "andi14"} : <i1>
    %cs28_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs28_0"} : <>
    %cs28_0c = constant %cs28_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs28_0", value = false} : <>, <i1>
    %296 = cmpi ne, %294, %cs28_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi30"} : <i1>
    %297 = ori %296, %293 {handshake.bb = 11 : ui32, handshake.name = "ori14"} : <i1>
    %cs25_4s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_4"} : <>
    %cs25_4c = constant %cs25_4s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_4", value = 1 : i32} : <>, <i32>
    %298 = shrsi %290#1, %cs25_4c {handshake.bb = 11 : ui32, handshake.name = "shrsi17"} : <i32>
    %299:3 = fork [3] %298 {handshake.bb = 11 : ui32, handshake.name = "fork67"} : <i32>
    %300 = trunci %299#0 {handshake.bb = 11 : ui32, handshake.name = "trunci15"} : <i32> to <i1>
    %cs24_2s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs24_2"} : <>
    %cs24_2c = constant %cs24_2s {handshake.bb = 11 : ui32, handshake.name = "constant_cs24_2", value = true} : <>, <i1>
    %302 = xori %288#1, %cs24_2c {handshake.bb = 11 : ui32, handshake.name = "xori6"} : <i1>
    %303 = andi %302, %297 {handshake.bb = 11 : ui32, handshake.name = "andi26"} : <i1>
    %304 = ori %288#0, %303 {handshake.bb = 11 : ui32, handshake.name = "ori23"} : <i1>
    %305:2 = fork [2] %304 {handshake.bb = 11 : ui32, handshake.name = "fork68"} : <i1>
    %cs25_3s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_3"} : <>
    %cs25_3c = constant %cs25_3s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_3", value = 1 : i32} : <>, <i32>
    %306 = cmpi slt, %299#2, %cs25_3c {handshake.bb = 11 : ui32, handshake.name = "cmpi31"} : <i32>
    %cs29_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs29_0"} : <>
    %cs29_0c = constant %cs29_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs29_0", value = true} : <>, <i1>
    %307 = andi %300, %cs29_0c {handshake.bb = 11 : ui32, handshake.name = "andi15"} : <i1>
    %cs30_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs30_0"} : <>
    %cs30_0c = constant %cs30_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs30_0", value = false} : <>, <i1>
    %309 = cmpi ne, %307, %cs30_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi32"} : <i1>
    %310 = ori %309, %306 {handshake.bb = 11 : ui32, handshake.name = "ori15"} : <i1>
    %cs25_2s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_2"} : <>
    %cs25_2c = constant %cs25_2s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_2", value = 1 : i32} : <>, <i32>
    %311 = shrsi %299#1, %cs25_2c {handshake.bb = 11 : ui32, handshake.name = "shrsi18"} : <i32>
    %312:4 = fork [4] %311 {handshake.bb = 11 : ui32, handshake.name = "fork69"} : <i32>
    %313 = trunci %312#0 {handshake.bb = 11 : ui32, handshake.name = "trunci16"} : <i32> to <i1>
    %314 = constant %277 {handshake.bb = 11 : ui32, handshake.name = "constant53", value = true} : <>, <i1>
    %cs24_1s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs24_1"} : <>
    %cs24_1c = constant %cs24_1s {handshake.bb = 11 : ui32, handshake.name = "constant_cs24_1", value = true} : <>, <i1>
    %315 = xori %305#1, %cs24_1c {handshake.bb = 11 : ui32, handshake.name = "xori7"} : <i1>
    %316 = andi %315, %310 {handshake.bb = 11 : ui32, handshake.name = "andi27"} : <i1>
    %317 = ori %305#0, %316 {handshake.bb = 11 : ui32, handshake.name = "ori24"} : <i1>
    %318:2 = fork [2] %317 {handshake.bb = 11 : ui32, handshake.name = "fork70"} : <i1>
    %cs25_1s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_1"} : <>
    %cs25_1c = constant %cs25_1s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_1", value = 1 : i32} : <>, <i32>
    %319 = cmpi slt, %312#3, %cs25_1c {handshake.bb = 11 : ui32, handshake.name = "cmpi33"} : <i32>
    %320 = andi %313, %314 {handshake.bb = 11 : ui32, handshake.name = "andi16"} : <i1>
    %321 = constant %281 {handshake.bb = 11 : ui32, handshake.name = "constant54", value = false} : <>, <i1>
    %322 = cmpi ne, %320, %321 {handshake.bb = 11 : ui32, handshake.name = "cmpi34"} : <i1>
    %323 = ori %322, %319 {handshake.bb = 11 : ui32, handshake.name = "ori16"} : <i1>
    %cs25_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs25_0"} : <>
    %cs25_0c = constant %cs25_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs25_0", value = 1 : i32} : <>, <i32>
    %324 = shrsi %312#2, %cs25_0c {handshake.bb = 11 : ui32, handshake.name = "shrsi19"} : <i32>
    %cs24_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs24_0"} : <>
    %cs24_0c = constant %cs24_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs24_0", value = true} : <>, <i1>
    %325 = xori %318#1, %cs24_0c {handshake.bb = 11 : ui32, handshake.name = "xori8"} : <i1>
    %326 = andi %325, %323 {handshake.bb = 11 : ui32, handshake.name = "andi28"} : <i1>
    %327 = ori %318#0, %326 {handshake.bb = 11 : ui32, handshake.name = "ori25"} : <i1>
    %328:6 = fork [6] %327 {handshake.bb = 11 : ui32, handshake.name = "fork71"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %328#5, %312#1 {handshake.bb = 11 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink13"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %328#4, %270 {handshake.bb = 11 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %328#3, %271 {handshake.bb = 11 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %328#2, %272 {handshake.bb = 11 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %328#1, %result_80 {handshake.bb = 11 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %328#0, %324 {handshake.bb = 11 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink14"} : <i32>
    %329 = mux %331#0 [%trueResult_60, %trueResult_70] {handshake.bb = 12 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %330 = mux %331#1 [%trueResult_62, %trueResult_72] {handshake.bb = 12 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_94, %index_95 = control_merge [%trueResult_64, %trueResult_74]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %331:2 = fork [2] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork72"} : <i1>
    %332 = shli %329, %330 {handshake.bb = 12 : ui32, handshake.name = "shli0"} : <i32>
    %333 = br %332 {handshake.bb = 12 : ui32, handshake.name = "br17"} : <i32>
    %334 = br %result_94 {handshake.bb = 12 : ui32, handshake.name = "br18"} : <>
    %335 = mux %index_97 [%trueResult, %trueResult_4, %333] {handshake.bb = 13 : ui32, handshake.name = "mux21"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_96, %index_97 = control_merge [%trueResult_0, %trueResult_6, %334]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_96 {handshake.name = "sink15"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %335, %0#0 : <i32>, <>
  }
}

