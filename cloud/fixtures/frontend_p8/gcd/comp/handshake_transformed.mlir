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
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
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
    %29 = mux %33#0 [%trueResult_12, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %33#1 [%trueResult_14, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %33#2 [%28, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %32:8 = fork [8] %31 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %33:3 = fork [3] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %34 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %cs0_16s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_16"} : <>
    %cs0_16c = constant %cs0_16s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_16", value = 1 : i32} : <>, <i32>
    %54 = shrsi %29, %cs0_16c {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %cs0_15s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_15"} : <>
    %cs0_15c = constant %cs0_15s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_15", value = 1 : i32} : <>, <i32>
    %56 = shrsi %30, %cs0_15c {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %cs0_14s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_14"} : <>
    %cs0_14c = constant %cs0_14s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_14", value = 1 : i32} : <>, <i32>
    %58 = addi %32#7, %cs0_14c {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %59 = ori %55#2, %57#2 {handshake.bb = 3 : ui32, handshake.name = "ori1"} : <i32>
    %60 = trunci %59 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %cs1_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %62 = andi %60, %cs1_0c {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %cs2_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = false} : <>, <i1>
    %64 = cmpi eq, %62, %cs2_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %65:4 = fork [4] %64 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %cs0_13s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_13"} : <>
    %cs0_13c = constant %cs0_13s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_13", value = 1 : i32} : <>, <i32>
    %66 = shrsi %55#1, %cs0_13c {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %67:3 = fork [3] %66 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %cs0_12s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_12"} : <>
    %cs0_12c = constant %cs0_12s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_12", value = 1 : i32} : <>, <i32>
    %68 = shrsi %57#1, %cs0_12c {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %69:3 = fork [3] %68 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %70 = addi %32#6, %41 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %71 = ori %67#2, %69#2 {handshake.bb = 3 : ui32, handshake.name = "ori2"} : <i32>
    %72 = trunci %71 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %cs3_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = true} : <>, <i1>
    %74 = andi %72, %cs3_0c {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i1>
    %cs4_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = false} : <>, <i1>
    %76 = cmpi eq, %74, %cs4_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i1>
    %77 = select %65#0[%67#1, %55#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %78 = select %65#1[%69#1, %57#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %79 = select %65#2[%70, %58] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %80 = andi %65#3, %76 {handshake.bb = 3 : ui32, handshake.name = "andi33"} : <i1>
    %81:4 = fork [4] %80 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %cs0_11s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_11"} : <>
    %cs0_11c = constant %cs0_11s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_11", value = 1 : i32} : <>, <i32>
    %82 = shrsi %67#0, %cs0_11c {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %83:3 = fork [3] %82 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %cs0_10s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_10"} : <>
    %cs0_10c = constant %cs0_10s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_10", value = 1 : i32} : <>, <i32>
    %84 = shrsi %69#0, %cs0_10c {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %85:3 = fork [3] %84 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %86 = addi %32#5, %43 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %87 = ori %83#2, %85#2 {handshake.bb = 3 : ui32, handshake.name = "ori3"} : <i32>
    %88 = trunci %87 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %cs5_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = true} : <>, <i1>
    %90 = andi %88, %cs5_0c {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %cs6_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = false} : <>, <i1>
    %92 = cmpi eq, %90, %cs6_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i1>
    %93 = select %81#3[%83#1, %77] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %94 = select %81#2[%85#1, %78] {handshake.bb = 3 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %95 = select %81#1[%86, %79] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %96 = andi %81#0, %92 {handshake.bb = 3 : ui32, handshake.name = "andi34"} : <i1>
    %97:4 = fork [4] %96 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %cs0_9s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_9"} : <>
    %cs0_9c = constant %cs0_9s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_9", value = 1 : i32} : <>, <i32>
    %98 = shrsi %83#0, %cs0_9c {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %cs0_8s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_8"} : <>
    %cs0_8c = constant %cs0_8s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_8", value = 1 : i32} : <>, <i32>
    %100 = shrsi %85#0, %cs0_8c {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %102 = addi %32#4, %45 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %103 = ori %99#2, %101#2 {handshake.bb = 3 : ui32, handshake.name = "ori4"} : <i32>
    %104 = trunci %103 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %cs7_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = true} : <>, <i1>
    %106 = andi %104, %cs7_0c {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i1>
    %cs8_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = false} : <>, <i1>
    %108 = cmpi eq, %106, %cs8_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i1>
    %109 = select %97#3[%99#1, %93] {handshake.bb = 3 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %110 = select %97#2[%101#1, %94] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %111 = select %97#1[%102, %95] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %112 = andi %97#0, %108 {handshake.bb = 3 : ui32, handshake.name = "andi35"} : <i1>
    %113:4 = fork [4] %112 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %cs0_7s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_7"} : <>
    %cs0_7c = constant %cs0_7s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_7", value = 1 : i32} : <>, <i32>
    %114 = shrsi %99#0, %cs0_7c {handshake.bb = 3 : ui32, handshake.name = "shrsi8"} : <i32>
    %115:3 = fork [3] %114 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %cs0_6s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_6"} : <>
    %cs0_6c = constant %cs0_6s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_6", value = 1 : i32} : <>, <i32>
    %116 = shrsi %101#0, %cs0_6c {handshake.bb = 3 : ui32, handshake.name = "shrsi9"} : <i32>
    %117:3 = fork [3] %116 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %118 = addi %32#3, %47 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %119 = ori %115#2, %117#2 {handshake.bb = 3 : ui32, handshake.name = "ori5"} : <i32>
    %120 = trunci %119 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %cs9_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = true} : <>, <i1>
    %122 = andi %120, %cs9_0c {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i1>
    %cs10_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = false} : <>, <i1>
    %124 = cmpi eq, %122, %cs10_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i1>
    %125 = select %113#3[%115#1, %109] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %126 = select %113#2[%117#1, %110] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %127 = select %113#1[%118, %111] {handshake.bb = 3 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %128 = andi %113#0, %124 {handshake.bb = 3 : ui32, handshake.name = "andi36"} : <i1>
    %129:4 = fork [4] %128 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %cs0_5s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_5"} : <>
    %cs0_5c = constant %cs0_5s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_5", value = 1 : i32} : <>, <i32>
    %130 = shrsi %115#0, %cs0_5c {handshake.bb = 3 : ui32, handshake.name = "shrsi10"} : <i32>
    %131:3 = fork [3] %130 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %cs0_4s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_4"} : <>
    %cs0_4c = constant %cs0_4s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_4", value = 1 : i32} : <>, <i32>
    %132 = shrsi %117#0, %cs0_4c {handshake.bb = 3 : ui32, handshake.name = "shrsi11"} : <i32>
    %133:3 = fork [3] %132 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %134 = addi %32#2, %49 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %135 = ori %131#2, %133#2 {handshake.bb = 3 : ui32, handshake.name = "ori6"} : <i32>
    %136 = trunci %135 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %cs11_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %cs11_0c = constant %cs11_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = true} : <>, <i1>
    %138 = andi %136, %cs11_0c {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %cs12_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %cs12_0c = constant %cs12_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = false} : <>, <i1>
    %140 = cmpi eq, %138, %cs12_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i1>
    %141 = select %129#3[%131#1, %125] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %142 = select %129#2[%133#1, %126] {handshake.bb = 3 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %143 = select %129#1[%134, %127] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %144 = andi %129#0, %140 {handshake.bb = 3 : ui32, handshake.name = "andi37"} : <i1>
    %145:4 = fork [4] %144 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i1>
    %cs0_3s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_3"} : <>
    %cs0_3c = constant %cs0_3s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_3", value = 1 : i32} : <>, <i32>
    %146 = shrsi %131#0, %cs0_3c {handshake.bb = 3 : ui32, handshake.name = "shrsi12"} : <i32>
    %147:3 = fork [3] %146 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %cs0_2s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_2"} : <>
    %cs0_2c = constant %cs0_2s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_2", value = 1 : i32} : <>, <i32>
    %148 = shrsi %133#0, %cs0_2c {handshake.bb = 3 : ui32, handshake.name = "shrsi13"} : <i32>
    %149:3 = fork [3] %148 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %150 = addi %32#1, %51 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %151 = ori %147#2, %149#2 {handshake.bb = 3 : ui32, handshake.name = "ori7"} : <i32>
    %152 = trunci %151 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %cs13_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %cs13_0c = constant %cs13_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = true} : <>, <i1>
    %154 = andi %152, %cs13_0c {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %cs14_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %cs14_0c = constant %cs14_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = false} : <>, <i1>
    %156 = cmpi eq, %154, %cs14_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i1>
    %157 = select %145#3[%147#1, %141] {handshake.bb = 3 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %158 = select %145#2[%149#1, %142] {handshake.bb = 3 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %159 = select %145#1[%150, %143] {handshake.bb = 3 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %160 = andi %145#0, %156 {handshake.bb = 3 : ui32, handshake.name = "andi38"} : <i1>
    %161:4 = fork [4] %160 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i1>
    %cs0_1s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_1", value = 1 : i32} : <>, <i32>
    %162 = shrsi %147#0, %cs0_1c {handshake.bb = 3 : ui32, handshake.name = "shrsi14"} : <i32>
    %163:2 = fork [2] %162 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %cs0_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs0_0", value = 1 : i32} : <>, <i32>
    %164 = shrsi %149#0, %cs0_0c {handshake.bb = 3 : ui32, handshake.name = "shrsi15"} : <i32>
    %165:2 = fork [2] %164 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %166 = addi %32#0, %53 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %167 = ori %163#1, %165#1 {handshake.bb = 3 : ui32, handshake.name = "ori8"} : <i32>
    %168 = trunci %167 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i1>
    %169 = constant %34 {handshake.bb = 3 : ui32, handshake.name = "constant43", value = true} : <>, <i1>
    %170 = andi %168, %169 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %171 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant44", value = false} : <>, <i1>
    %172 = cmpi eq, %170, %171 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i1>
    %173 = select %161#3[%163#0, %157] {handshake.bb = 3 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %174 = select %161#2[%165#0, %158] {handshake.bb = 3 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %175 = select %161#1[%166, %159] {handshake.bb = 3 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %176 = andi %161#0, %172 {handshake.bb = 3 : ui32, handshake.name = "andi39"} : <i1>
    %177:4 = fork [4] %176 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %177#3, %173 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %177#2, %174 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %177#1, %175 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %177#0, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %178 = mux %181#0 [%27, %falseResult_27] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %179 = mux %181#1 [%falseResult_15, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %180 = mux %181#2 [%falseResult_13, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%falseResult_19, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %181:3 = fork [3] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork38"} : <i1>
    %182 = br %180 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %183 = br %178 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %184 = br %179 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %185 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <>
    %186 = mux %192#0 [%182, %falseResult_43] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %187:4 = fork [4] %186 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %188 = trunci %187#0 {handshake.bb = 5 : ui32, handshake.name = "trunci9"} : <i32> to <i1>
    %190 = mux %192#1 [%183, %falseResult_37] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %191 = mux %192#2 [%184, %falseResult_39] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%185, %falseResult_41]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %192:3 = fork [3] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %196 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %200 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %cs17_15s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_15"} : <>
    %cs17_15c = constant %cs17_15s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_15", value = 1 : i32} : <>, <i32>
    %202 = cmpi slt, %187#3, %cs17_15c {handshake.bb = 5 : ui32, handshake.name = "cmpi11"} : <i32>
    %cs15_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs15_0"} : <>
    %cs15_0c = constant %cs15_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs15_0", value = true} : <>, <i1>
    %203 = andi %188, %cs15_0c {handshake.bb = 5 : ui32, handshake.name = "andi9"} : <i1>
    %cs18_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs18_0"} : <>
    %cs18_0c = constant %cs18_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs18_0", value = false} : <>, <i1>
    %205 = cmpi ne, %203, %cs18_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi12"} : <i1>
    %206 = ori %205, %202 {handshake.bb = 5 : ui32, handshake.name = "ori9"} : <i1>
    %207:4 = fork [4] %206 {handshake.bb = 5 : ui32, handshake.name = "fork45"} : <i1>
    %cs17_14s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_14"} : <>
    %cs17_14c = constant %cs17_14s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_14", value = 1 : i32} : <>, <i32>
    %208 = shrsi %187#2, %cs17_14c {handshake.bb = 5 : ui32, handshake.name = "shrsi16"} : <i32>
    %209:5 = fork [5] %208 {handshake.bb = 5 : ui32, handshake.name = "fork46"} : <i32>
    %210 = trunci %209#0 {handshake.bb = 5 : ui32, handshake.name = "trunci10"} : <i32> to <i1>
    %cs17_13s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_13"} : <>
    %cs17_13c = constant %cs17_13s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_13", value = 1 : i32} : <>, <i32>
    %212 = cmpi slt, %209#4, %cs17_13c {handshake.bb = 5 : ui32, handshake.name = "cmpi13"} : <i32>
    %cs19_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs19_0"} : <>
    %cs19_0c = constant %cs19_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs19_0", value = true} : <>, <i1>
    %213 = andi %210, %cs19_0c {handshake.bb = 5 : ui32, handshake.name = "andi10"} : <i1>
    %cs20_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs20_0"} : <>
    %cs20_0c = constant %cs20_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs20_0", value = false} : <>, <i1>
    %215 = cmpi ne, %213, %cs20_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi14"} : <i1>
    %216 = ori %215, %212 {handshake.bb = 5 : ui32, handshake.name = "ori10"} : <i1>
    %cs17_12s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_12"} : <>
    %cs17_12c = constant %cs17_12s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_12", value = 1 : i32} : <>, <i32>
    %217 = shrsi %209#3, %cs17_12c {handshake.bb = 5 : ui32, handshake.name = "shrsi17"} : <i32>
    %218:5 = fork [5] %217 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i32>
    %219 = trunci %218#0 {handshake.bb = 5 : ui32, handshake.name = "trunci11"} : <i32> to <i1>
    %221 = select %207#3[%187#1, %209#2] {handshake.bb = 5 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %222 = select %207#2[%209#1, %218#4] {handshake.bb = 5 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %cs16_6s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs16_6"} : <>
    %cs16_6c = constant %cs16_6s {handshake.bb = 5 : ui32, handshake.name = "constant_cs16_6", value = true} : <>, <i1>
    %223 = xori %207#1, %cs16_6c {handshake.bb = 5 : ui32, handshake.name = "xori0"} : <i1>
    %224 = andi %223, %216 {handshake.bb = 5 : ui32, handshake.name = "andi40"} : <i1>
    %225 = ori %207#0, %224 {handshake.bb = 5 : ui32, handshake.name = "ori33"} : <i1>
    %226:4 = fork [4] %225 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i1>
    %cs17_11s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_11"} : <>
    %cs17_11c = constant %cs17_11s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_11", value = 1 : i32} : <>, <i32>
    %227 = cmpi slt, %218#3, %cs17_11c {handshake.bb = 5 : ui32, handshake.name = "cmpi15"} : <i32>
    %cs21_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs21_0"} : <>
    %cs21_0c = constant %cs21_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs21_0", value = true} : <>, <i1>
    %228 = andi %219, %cs21_0c {handshake.bb = 5 : ui32, handshake.name = "andi11"} : <i1>
    %cs22_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs22_0"} : <>
    %cs22_0c = constant %cs22_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs22_0", value = false} : <>, <i1>
    %230 = cmpi ne, %228, %cs22_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi16"} : <i1>
    %231 = ori %230, %227 {handshake.bb = 5 : ui32, handshake.name = "ori11"} : <i1>
    %cs17_10s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_10"} : <>
    %cs17_10c = constant %cs17_10s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_10", value = 1 : i32} : <>, <i32>
    %232 = shrsi %218#2, %cs17_10c {handshake.bb = 5 : ui32, handshake.name = "shrsi18"} : <i32>
    %233:5 = fork [5] %232 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <i32>
    %234 = trunci %233#0 {handshake.bb = 5 : ui32, handshake.name = "trunci12"} : <i32> to <i1>
    %236 = select %226#3[%221, %218#1] {handshake.bb = 5 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %237 = select %226#2[%222, %233#4] {handshake.bb = 5 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %cs16_5s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs16_5"} : <>
    %cs16_5c = constant %cs16_5s {handshake.bb = 5 : ui32, handshake.name = "constant_cs16_5", value = true} : <>, <i1>
    %238 = xori %226#1, %cs16_5c {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i1>
    %239 = andi %238, %231 {handshake.bb = 5 : ui32, handshake.name = "andi41"} : <i1>
    %240 = ori %226#0, %239 {handshake.bb = 5 : ui32, handshake.name = "ori34"} : <i1>
    %241:4 = fork [4] %240 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i1>
    %cs17_9s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_9"} : <>
    %cs17_9c = constant %cs17_9s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_9", value = 1 : i32} : <>, <i32>
    %242 = cmpi slt, %233#3, %cs17_9c {handshake.bb = 5 : ui32, handshake.name = "cmpi17"} : <i32>
    %cs23_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs23_0"} : <>
    %cs23_0c = constant %cs23_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs23_0", value = true} : <>, <i1>
    %243 = andi %234, %cs23_0c {handshake.bb = 5 : ui32, handshake.name = "andi12"} : <i1>
    %cs24_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs24_0"} : <>
    %cs24_0c = constant %cs24_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs24_0", value = false} : <>, <i1>
    %245 = cmpi ne, %243, %cs24_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi18"} : <i1>
    %246 = ori %245, %242 {handshake.bb = 5 : ui32, handshake.name = "ori12"} : <i1>
    %cs17_8s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_8"} : <>
    %cs17_8c = constant %cs17_8s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_8", value = 1 : i32} : <>, <i32>
    %247 = shrsi %233#2, %cs17_8c {handshake.bb = 5 : ui32, handshake.name = "shrsi19"} : <i32>
    %248:5 = fork [5] %247 {handshake.bb = 5 : ui32, handshake.name = "fork51"} : <i32>
    %249 = trunci %248#0 {handshake.bb = 5 : ui32, handshake.name = "trunci13"} : <i32> to <i1>
    %251 = select %241#3[%236, %233#1] {handshake.bb = 5 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %252 = select %241#2[%237, %248#4] {handshake.bb = 5 : ui32, handshake.name = "select35"} : <i1>, <i32>
    %cs16_4s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs16_4"} : <>
    %cs16_4c = constant %cs16_4s {handshake.bb = 5 : ui32, handshake.name = "constant_cs16_4", value = true} : <>, <i1>
    %253 = xori %241#1, %cs16_4c {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i1>
    %254 = andi %253, %246 {handshake.bb = 5 : ui32, handshake.name = "andi42"} : <i1>
    %255 = ori %241#0, %254 {handshake.bb = 5 : ui32, handshake.name = "ori35"} : <i1>
    %256:4 = fork [4] %255 {handshake.bb = 5 : ui32, handshake.name = "fork52"} : <i1>
    %cs17_7s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_7"} : <>
    %cs17_7c = constant %cs17_7s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_7", value = 1 : i32} : <>, <i32>
    %257 = cmpi slt, %248#3, %cs17_7c {handshake.bb = 5 : ui32, handshake.name = "cmpi19"} : <i32>
    %cs25_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs25_0"} : <>
    %cs25_0c = constant %cs25_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs25_0", value = true} : <>, <i1>
    %258 = andi %249, %cs25_0c {handshake.bb = 5 : ui32, handshake.name = "andi13"} : <i1>
    %cs26_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs26_0"} : <>
    %cs26_0c = constant %cs26_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs26_0", value = false} : <>, <i1>
    %260 = cmpi ne, %258, %cs26_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi20"} : <i1>
    %261 = ori %260, %257 {handshake.bb = 5 : ui32, handshake.name = "ori13"} : <i1>
    %cs17_6s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_6"} : <>
    %cs17_6c = constant %cs17_6s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_6", value = 1 : i32} : <>, <i32>
    %262 = shrsi %248#2, %cs17_6c {handshake.bb = 5 : ui32, handshake.name = "shrsi20"} : <i32>
    %263:5 = fork [5] %262 {handshake.bb = 5 : ui32, handshake.name = "fork53"} : <i32>
    %264 = trunci %263#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i32> to <i1>
    %266 = select %256#3[%251, %248#1] {handshake.bb = 5 : ui32, handshake.name = "select37"} : <i1>, <i32>
    %267 = select %256#2[%252, %263#4] {handshake.bb = 5 : ui32, handshake.name = "select38"} : <i1>, <i32>
    %cs16_3s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs16_3"} : <>
    %cs16_3c = constant %cs16_3s {handshake.bb = 5 : ui32, handshake.name = "constant_cs16_3", value = true} : <>, <i1>
    %268 = xori %256#1, %cs16_3c {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i1>
    %269 = andi %268, %261 {handshake.bb = 5 : ui32, handshake.name = "andi43"} : <i1>
    %270 = ori %256#0, %269 {handshake.bb = 5 : ui32, handshake.name = "ori36"} : <i1>
    %271:4 = fork [4] %270 {handshake.bb = 5 : ui32, handshake.name = "fork54"} : <i1>
    %cs17_5s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_5"} : <>
    %cs17_5c = constant %cs17_5s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_5", value = 1 : i32} : <>, <i32>
    %272 = cmpi slt, %263#3, %cs17_5c {handshake.bb = 5 : ui32, handshake.name = "cmpi21"} : <i32>
    %cs27_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs27_0"} : <>
    %cs27_0c = constant %cs27_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs27_0", value = true} : <>, <i1>
    %273 = andi %264, %cs27_0c {handshake.bb = 5 : ui32, handshake.name = "andi14"} : <i1>
    %cs28_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs28_0"} : <>
    %cs28_0c = constant %cs28_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs28_0", value = false} : <>, <i1>
    %275 = cmpi ne, %273, %cs28_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi22"} : <i1>
    %276 = ori %275, %272 {handshake.bb = 5 : ui32, handshake.name = "ori14"} : <i1>
    %cs17_4s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_4"} : <>
    %cs17_4c = constant %cs17_4s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_4", value = 1 : i32} : <>, <i32>
    %277 = shrsi %263#2, %cs17_4c {handshake.bb = 5 : ui32, handshake.name = "shrsi21"} : <i32>
    %278:5 = fork [5] %277 {handshake.bb = 5 : ui32, handshake.name = "fork55"} : <i32>
    %279 = trunci %278#0 {handshake.bb = 5 : ui32, handshake.name = "trunci15"} : <i32> to <i1>
    %281 = select %271#3[%266, %263#1] {handshake.bb = 5 : ui32, handshake.name = "select40"} : <i1>, <i32>
    %282 = select %271#2[%267, %278#4] {handshake.bb = 5 : ui32, handshake.name = "select41"} : <i1>, <i32>
    %cs16_2s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs16_2"} : <>
    %cs16_2c = constant %cs16_2s {handshake.bb = 5 : ui32, handshake.name = "constant_cs16_2", value = true} : <>, <i1>
    %283 = xori %271#1, %cs16_2c {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i1>
    %284 = andi %283, %276 {handshake.bb = 5 : ui32, handshake.name = "andi44"} : <i1>
    %285 = ori %271#0, %284 {handshake.bb = 5 : ui32, handshake.name = "ori37"} : <i1>
    %286:4 = fork [4] %285 {handshake.bb = 5 : ui32, handshake.name = "fork56"} : <i1>
    %cs17_3s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_3"} : <>
    %cs17_3c = constant %cs17_3s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_3", value = 1 : i32} : <>, <i32>
    %287 = cmpi slt, %278#3, %cs17_3c {handshake.bb = 5 : ui32, handshake.name = "cmpi23"} : <i32>
    %cs29_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs29_0"} : <>
    %cs29_0c = constant %cs29_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs29_0", value = true} : <>, <i1>
    %288 = andi %279, %cs29_0c {handshake.bb = 5 : ui32, handshake.name = "andi15"} : <i1>
    %cs30_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs30_0"} : <>
    %cs30_0c = constant %cs30_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs30_0", value = false} : <>, <i1>
    %290 = cmpi ne, %288, %cs30_0c {handshake.bb = 5 : ui32, handshake.name = "cmpi24"} : <i1>
    %291 = ori %290, %287 {handshake.bb = 5 : ui32, handshake.name = "ori15"} : <i1>
    %cs17_2s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_2"} : <>
    %cs17_2c = constant %cs17_2s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_2", value = 1 : i32} : <>, <i32>
    %292 = shrsi %278#2, %cs17_2c {handshake.bb = 5 : ui32, handshake.name = "shrsi22"} : <i32>
    %293:5 = fork [5] %292 {handshake.bb = 5 : ui32, handshake.name = "fork57"} : <i32>
    %294 = trunci %293#0 {handshake.bb = 5 : ui32, handshake.name = "trunci16"} : <i32> to <i1>
    %295 = constant %196 {handshake.bb = 5 : ui32, handshake.name = "constant59", value = true} : <>, <i1>
    %296 = select %286#3[%281, %278#1] {handshake.bb = 5 : ui32, handshake.name = "select43"} : <i1>, <i32>
    %297 = select %286#2[%282, %293#4] {handshake.bb = 5 : ui32, handshake.name = "select44"} : <i1>, <i32>
    %cs16_1s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs16_1"} : <>
    %cs16_1c = constant %cs16_1s {handshake.bb = 5 : ui32, handshake.name = "constant_cs16_1", value = true} : <>, <i1>
    %298 = xori %286#1, %cs16_1c {handshake.bb = 5 : ui32, handshake.name = "xori5"} : <i1>
    %299 = andi %298, %291 {handshake.bb = 5 : ui32, handshake.name = "andi45"} : <i1>
    %300 = ori %286#0, %299 {handshake.bb = 5 : ui32, handshake.name = "ori38"} : <i1>
    %301:4 = fork [4] %300 {handshake.bb = 5 : ui32, handshake.name = "fork58"} : <i1>
    %cs17_1s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_1"} : <>
    %cs17_1c = constant %cs17_1s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_1", value = 1 : i32} : <>, <i32>
    %302 = cmpi slt, %293#3, %cs17_1c {handshake.bb = 5 : ui32, handshake.name = "cmpi25"} : <i32>
    %303 = andi %294, %295 {handshake.bb = 5 : ui32, handshake.name = "andi16"} : <i1>
    %304 = constant %200 {handshake.bb = 5 : ui32, handshake.name = "constant60", value = false} : <>, <i1>
    %305 = cmpi ne, %303, %304 {handshake.bb = 5 : ui32, handshake.name = "cmpi26"} : <i1>
    %306 = ori %305, %302 {handshake.bb = 5 : ui32, handshake.name = "ori16"} : <i1>
    %cs17_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs17_0"} : <>
    %cs17_0c = constant %cs17_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs17_0", value = 1 : i32} : <>, <i32>
    %307 = shrsi %293#2, %cs17_0c {handshake.bb = 5 : ui32, handshake.name = "shrsi23"} : <i32>
    %308 = select %301#3[%296, %293#1] {handshake.bb = 5 : ui32, handshake.name = "select46"} : <i1>, <i32>
    %309 = select %301#2[%297, %307] {handshake.bb = 5 : ui32, handshake.name = "select47"} : <i1>, <i32>
    %cs16_0s = source {handshake.bb = 5 : ui32, handshake.name = "source_cs16_0"} : <>
    %cs16_0c = constant %cs16_0s {handshake.bb = 5 : ui32, handshake.name = "constant_cs16_0", value = true} : <>, <i1>
    %310 = xori %301#1, %cs16_0c {handshake.bb = 5 : ui32, handshake.name = "xori6"} : <i1>
    %311 = andi %310, %306 {handshake.bb = 5 : ui32, handshake.name = "andi46"} : <i1>
    %312 = ori %301#0, %311 {handshake.bb = 5 : ui32, handshake.name = "ori39"} : <i1>
    %313:5 = fork [5] %312 {handshake.bb = 5 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %313#4, %308 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink4"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %313#3, %190 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %313#2, %191 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %313#1, %result_32 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %313#0, %309 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink5"} : <i32>
    %314 = merge %trueResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge4"} : <i32>
    %315 = merge %trueResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i32>
    %316 = merge %trueResult_38 {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i32>
    %result_44, %index_45 = control_merge [%trueResult_40]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_45 {handshake.name = "sink6"} : <i1>
    %317 = br %316 {handshake.bb = 6 : ui32, handshake.name = "br8"} : <i32>
    %318 = br %315 {handshake.bb = 6 : ui32, handshake.name = "br9"} : <i32>
    %319 = br %314 {handshake.bb = 6 : ui32, handshake.name = "br10"} : <i32>
    %320 = br %result_44 {handshake.bb = 6 : ui32, handshake.name = "br11"} : <>
    %321 = mux %327#0 [%317, %falseResult_57] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %322:4 = fork [4] %321 {handshake.bb = 7 : ui32, handshake.name = "fork60"} : <i32>
    %323 = trunci %322#0 {handshake.bb = 7 : ui32, handshake.name = "trunci17"} : <i32> to <i1>
    %325 = mux %327#1 [%318, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %326 = mux %327#2 [%319, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%320, %falseResult_55]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %327:3 = fork [3] %index_47 {handshake.bb = 7 : ui32, handshake.name = "fork61"} : <i1>
    %331 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %335 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %cs33_15s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_15"} : <>
    %cs33_15c = constant %cs33_15s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_15", value = 1 : i32} : <>, <i32>
    %337 = cmpi slt, %322#3, %cs33_15c {handshake.bb = 7 : ui32, handshake.name = "cmpi27"} : <i32>
    %cs31_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs31_0"} : <>
    %cs31_0c = constant %cs31_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs31_0", value = true} : <>, <i1>
    %338 = andi %323, %cs31_0c {handshake.bb = 7 : ui32, handshake.name = "andi17"} : <i1>
    %cs34_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs34_0"} : <>
    %cs34_0c = constant %cs34_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs34_0", value = false} : <>, <i1>
    %340 = cmpi ne, %338, %cs34_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi28"} : <i1>
    %341 = ori %340, %337 {handshake.bb = 7 : ui32, handshake.name = "ori17"} : <i1>
    %342:4 = fork [4] %341 {handshake.bb = 7 : ui32, handshake.name = "fork66"} : <i1>
    %cs33_14s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_14"} : <>
    %cs33_14c = constant %cs33_14s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_14", value = 1 : i32} : <>, <i32>
    %343 = shrsi %322#2, %cs33_14c {handshake.bb = 7 : ui32, handshake.name = "shrsi24"} : <i32>
    %344:5 = fork [5] %343 {handshake.bb = 7 : ui32, handshake.name = "fork67"} : <i32>
    %345 = trunci %344#0 {handshake.bb = 7 : ui32, handshake.name = "trunci18"} : <i32> to <i1>
    %cs33_13s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_13"} : <>
    %cs33_13c = constant %cs33_13s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_13", value = 1 : i32} : <>, <i32>
    %347 = cmpi slt, %344#4, %cs33_13c {handshake.bb = 7 : ui32, handshake.name = "cmpi29"} : <i32>
    %cs35_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs35_0"} : <>
    %cs35_0c = constant %cs35_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs35_0", value = true} : <>, <i1>
    %348 = andi %345, %cs35_0c {handshake.bb = 7 : ui32, handshake.name = "andi18"} : <i1>
    %cs36_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs36_0"} : <>
    %cs36_0c = constant %cs36_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs36_0", value = false} : <>, <i1>
    %350 = cmpi ne, %348, %cs36_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi30"} : <i1>
    %351 = ori %350, %347 {handshake.bb = 7 : ui32, handshake.name = "ori18"} : <i1>
    %cs33_12s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_12"} : <>
    %cs33_12c = constant %cs33_12s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_12", value = 1 : i32} : <>, <i32>
    %352 = shrsi %344#3, %cs33_12c {handshake.bb = 7 : ui32, handshake.name = "shrsi25"} : <i32>
    %353:5 = fork [5] %352 {handshake.bb = 7 : ui32, handshake.name = "fork68"} : <i32>
    %354 = trunci %353#0 {handshake.bb = 7 : ui32, handshake.name = "trunci19"} : <i32> to <i1>
    %356 = select %342#3[%322#1, %344#2] {handshake.bb = 7 : ui32, handshake.name = "select49"} : <i1>, <i32>
    %357 = select %342#2[%344#1, %353#4] {handshake.bb = 7 : ui32, handshake.name = "select50"} : <i1>, <i32>
    %cs32_6s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs32_6"} : <>
    %cs32_6c = constant %cs32_6s {handshake.bb = 7 : ui32, handshake.name = "constant_cs32_6", value = true} : <>, <i1>
    %358 = xori %342#1, %cs32_6c {handshake.bb = 7 : ui32, handshake.name = "xori7"} : <i1>
    %359 = andi %358, %351 {handshake.bb = 7 : ui32, handshake.name = "andi47"} : <i1>
    %360 = ori %342#0, %359 {handshake.bb = 7 : ui32, handshake.name = "ori40"} : <i1>
    %361:4 = fork [4] %360 {handshake.bb = 7 : ui32, handshake.name = "fork69"} : <i1>
    %cs33_11s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_11"} : <>
    %cs33_11c = constant %cs33_11s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_11", value = 1 : i32} : <>, <i32>
    %362 = cmpi slt, %353#3, %cs33_11c {handshake.bb = 7 : ui32, handshake.name = "cmpi31"} : <i32>
    %cs37_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs37_0"} : <>
    %cs37_0c = constant %cs37_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs37_0", value = true} : <>, <i1>
    %363 = andi %354, %cs37_0c {handshake.bb = 7 : ui32, handshake.name = "andi19"} : <i1>
    %cs38_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs38_0"} : <>
    %cs38_0c = constant %cs38_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs38_0", value = false} : <>, <i1>
    %365 = cmpi ne, %363, %cs38_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi32"} : <i1>
    %366 = ori %365, %362 {handshake.bb = 7 : ui32, handshake.name = "ori19"} : <i1>
    %cs33_10s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_10"} : <>
    %cs33_10c = constant %cs33_10s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_10", value = 1 : i32} : <>, <i32>
    %367 = shrsi %353#2, %cs33_10c {handshake.bb = 7 : ui32, handshake.name = "shrsi26"} : <i32>
    %368:5 = fork [5] %367 {handshake.bb = 7 : ui32, handshake.name = "fork70"} : <i32>
    %369 = trunci %368#0 {handshake.bb = 7 : ui32, handshake.name = "trunci20"} : <i32> to <i1>
    %371 = select %361#3[%356, %353#1] {handshake.bb = 7 : ui32, handshake.name = "select52"} : <i1>, <i32>
    %372 = select %361#2[%357, %368#4] {handshake.bb = 7 : ui32, handshake.name = "select53"} : <i1>, <i32>
    %cs32_5s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs32_5"} : <>
    %cs32_5c = constant %cs32_5s {handshake.bb = 7 : ui32, handshake.name = "constant_cs32_5", value = true} : <>, <i1>
    %373 = xori %361#1, %cs32_5c {handshake.bb = 7 : ui32, handshake.name = "xori8"} : <i1>
    %374 = andi %373, %366 {handshake.bb = 7 : ui32, handshake.name = "andi48"} : <i1>
    %375 = ori %361#0, %374 {handshake.bb = 7 : ui32, handshake.name = "ori41"} : <i1>
    %376:4 = fork [4] %375 {handshake.bb = 7 : ui32, handshake.name = "fork71"} : <i1>
    %cs33_9s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_9"} : <>
    %cs33_9c = constant %cs33_9s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_9", value = 1 : i32} : <>, <i32>
    %377 = cmpi slt, %368#3, %cs33_9c {handshake.bb = 7 : ui32, handshake.name = "cmpi33"} : <i32>
    %cs39_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs39_0"} : <>
    %cs39_0c = constant %cs39_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs39_0", value = true} : <>, <i1>
    %378 = andi %369, %cs39_0c {handshake.bb = 7 : ui32, handshake.name = "andi20"} : <i1>
    %cs40_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs40_0"} : <>
    %cs40_0c = constant %cs40_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs40_0", value = false} : <>, <i1>
    %380 = cmpi ne, %378, %cs40_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi34"} : <i1>
    %381 = ori %380, %377 {handshake.bb = 7 : ui32, handshake.name = "ori20"} : <i1>
    %cs33_8s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_8"} : <>
    %cs33_8c = constant %cs33_8s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_8", value = 1 : i32} : <>, <i32>
    %382 = shrsi %368#2, %cs33_8c {handshake.bb = 7 : ui32, handshake.name = "shrsi27"} : <i32>
    %383:5 = fork [5] %382 {handshake.bb = 7 : ui32, handshake.name = "fork72"} : <i32>
    %384 = trunci %383#0 {handshake.bb = 7 : ui32, handshake.name = "trunci21"} : <i32> to <i1>
    %386 = select %376#3[%371, %368#1] {handshake.bb = 7 : ui32, handshake.name = "select55"} : <i1>, <i32>
    %387 = select %376#2[%372, %383#4] {handshake.bb = 7 : ui32, handshake.name = "select56"} : <i1>, <i32>
    %cs32_4s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs32_4"} : <>
    %cs32_4c = constant %cs32_4s {handshake.bb = 7 : ui32, handshake.name = "constant_cs32_4", value = true} : <>, <i1>
    %388 = xori %376#1, %cs32_4c {handshake.bb = 7 : ui32, handshake.name = "xori9"} : <i1>
    %389 = andi %388, %381 {handshake.bb = 7 : ui32, handshake.name = "andi49"} : <i1>
    %390 = ori %376#0, %389 {handshake.bb = 7 : ui32, handshake.name = "ori42"} : <i1>
    %391:4 = fork [4] %390 {handshake.bb = 7 : ui32, handshake.name = "fork73"} : <i1>
    %cs33_7s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_7"} : <>
    %cs33_7c = constant %cs33_7s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_7", value = 1 : i32} : <>, <i32>
    %392 = cmpi slt, %383#3, %cs33_7c {handshake.bb = 7 : ui32, handshake.name = "cmpi35"} : <i32>
    %cs41_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs41_0"} : <>
    %cs41_0c = constant %cs41_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs41_0", value = true} : <>, <i1>
    %393 = andi %384, %cs41_0c {handshake.bb = 7 : ui32, handshake.name = "andi21"} : <i1>
    %cs42_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs42_0"} : <>
    %cs42_0c = constant %cs42_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs42_0", value = false} : <>, <i1>
    %395 = cmpi ne, %393, %cs42_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi36"} : <i1>
    %396 = ori %395, %392 {handshake.bb = 7 : ui32, handshake.name = "ori21"} : <i1>
    %cs33_6s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_6"} : <>
    %cs33_6c = constant %cs33_6s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_6", value = 1 : i32} : <>, <i32>
    %397 = shrsi %383#2, %cs33_6c {handshake.bb = 7 : ui32, handshake.name = "shrsi28"} : <i32>
    %398:5 = fork [5] %397 {handshake.bb = 7 : ui32, handshake.name = "fork74"} : <i32>
    %399 = trunci %398#0 {handshake.bb = 7 : ui32, handshake.name = "trunci22"} : <i32> to <i1>
    %401 = select %391#3[%386, %383#1] {handshake.bb = 7 : ui32, handshake.name = "select58"} : <i1>, <i32>
    %402 = select %391#2[%387, %398#4] {handshake.bb = 7 : ui32, handshake.name = "select59"} : <i1>, <i32>
    %cs32_3s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs32_3"} : <>
    %cs32_3c = constant %cs32_3s {handshake.bb = 7 : ui32, handshake.name = "constant_cs32_3", value = true} : <>, <i1>
    %403 = xori %391#1, %cs32_3c {handshake.bb = 7 : ui32, handshake.name = "xori10"} : <i1>
    %404 = andi %403, %396 {handshake.bb = 7 : ui32, handshake.name = "andi50"} : <i1>
    %405 = ori %391#0, %404 {handshake.bb = 7 : ui32, handshake.name = "ori43"} : <i1>
    %406:4 = fork [4] %405 {handshake.bb = 7 : ui32, handshake.name = "fork75"} : <i1>
    %cs33_5s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_5"} : <>
    %cs33_5c = constant %cs33_5s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_5", value = 1 : i32} : <>, <i32>
    %407 = cmpi slt, %398#3, %cs33_5c {handshake.bb = 7 : ui32, handshake.name = "cmpi37"} : <i32>
    %cs43_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs43_0"} : <>
    %cs43_0c = constant %cs43_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs43_0", value = true} : <>, <i1>
    %408 = andi %399, %cs43_0c {handshake.bb = 7 : ui32, handshake.name = "andi22"} : <i1>
    %cs44_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs44_0"} : <>
    %cs44_0c = constant %cs44_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs44_0", value = false} : <>, <i1>
    %410 = cmpi ne, %408, %cs44_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi38"} : <i1>
    %411 = ori %410, %407 {handshake.bb = 7 : ui32, handshake.name = "ori22"} : <i1>
    %cs33_4s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_4"} : <>
    %cs33_4c = constant %cs33_4s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_4", value = 1 : i32} : <>, <i32>
    %412 = shrsi %398#2, %cs33_4c {handshake.bb = 7 : ui32, handshake.name = "shrsi29"} : <i32>
    %413:5 = fork [5] %412 {handshake.bb = 7 : ui32, handshake.name = "fork76"} : <i32>
    %414 = trunci %413#0 {handshake.bb = 7 : ui32, handshake.name = "trunci23"} : <i32> to <i1>
    %416 = select %406#3[%401, %398#1] {handshake.bb = 7 : ui32, handshake.name = "select61"} : <i1>, <i32>
    %417 = select %406#2[%402, %413#4] {handshake.bb = 7 : ui32, handshake.name = "select62"} : <i1>, <i32>
    %cs32_2s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs32_2"} : <>
    %cs32_2c = constant %cs32_2s {handshake.bb = 7 : ui32, handshake.name = "constant_cs32_2", value = true} : <>, <i1>
    %418 = xori %406#1, %cs32_2c {handshake.bb = 7 : ui32, handshake.name = "xori11"} : <i1>
    %419 = andi %418, %411 {handshake.bb = 7 : ui32, handshake.name = "andi51"} : <i1>
    %420 = ori %406#0, %419 {handshake.bb = 7 : ui32, handshake.name = "ori44"} : <i1>
    %421:4 = fork [4] %420 {handshake.bb = 7 : ui32, handshake.name = "fork77"} : <i1>
    %cs33_3s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_3"} : <>
    %cs33_3c = constant %cs33_3s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_3", value = 1 : i32} : <>, <i32>
    %422 = cmpi slt, %413#3, %cs33_3c {handshake.bb = 7 : ui32, handshake.name = "cmpi39"} : <i32>
    %cs45_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs45_0"} : <>
    %cs45_0c = constant %cs45_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs45_0", value = true} : <>, <i1>
    %423 = andi %414, %cs45_0c {handshake.bb = 7 : ui32, handshake.name = "andi23"} : <i1>
    %cs46_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs46_0"} : <>
    %cs46_0c = constant %cs46_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs46_0", value = false} : <>, <i1>
    %425 = cmpi ne, %423, %cs46_0c {handshake.bb = 7 : ui32, handshake.name = "cmpi40"} : <i1>
    %426 = ori %425, %422 {handshake.bb = 7 : ui32, handshake.name = "ori23"} : <i1>
    %cs33_2s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_2"} : <>
    %cs33_2c = constant %cs33_2s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_2", value = 1 : i32} : <>, <i32>
    %427 = shrsi %413#2, %cs33_2c {handshake.bb = 7 : ui32, handshake.name = "shrsi30"} : <i32>
    %428:5 = fork [5] %427 {handshake.bb = 7 : ui32, handshake.name = "fork78"} : <i32>
    %429 = trunci %428#0 {handshake.bb = 7 : ui32, handshake.name = "trunci24"} : <i32> to <i1>
    %430 = constant %331 {handshake.bb = 7 : ui32, handshake.name = "constant75", value = true} : <>, <i1>
    %431 = select %421#3[%416, %413#1] {handshake.bb = 7 : ui32, handshake.name = "select64"} : <i1>, <i32>
    %432 = select %421#2[%417, %428#4] {handshake.bb = 7 : ui32, handshake.name = "select65"} : <i1>, <i32>
    %cs32_1s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs32_1"} : <>
    %cs32_1c = constant %cs32_1s {handshake.bb = 7 : ui32, handshake.name = "constant_cs32_1", value = true} : <>, <i1>
    %433 = xori %421#1, %cs32_1c {handshake.bb = 7 : ui32, handshake.name = "xori12"} : <i1>
    %434 = andi %433, %426 {handshake.bb = 7 : ui32, handshake.name = "andi52"} : <i1>
    %435 = ori %421#0, %434 {handshake.bb = 7 : ui32, handshake.name = "ori45"} : <i1>
    %436:4 = fork [4] %435 {handshake.bb = 7 : ui32, handshake.name = "fork79"} : <i1>
    %cs33_1s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_1"} : <>
    %cs33_1c = constant %cs33_1s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_1", value = 1 : i32} : <>, <i32>
    %437 = cmpi slt, %428#3, %cs33_1c {handshake.bb = 7 : ui32, handshake.name = "cmpi41"} : <i32>
    %438 = andi %429, %430 {handshake.bb = 7 : ui32, handshake.name = "andi24"} : <i1>
    %439 = constant %335 {handshake.bb = 7 : ui32, handshake.name = "constant76", value = false} : <>, <i1>
    %440 = cmpi ne, %438, %439 {handshake.bb = 7 : ui32, handshake.name = "cmpi42"} : <i1>
    %441 = ori %440, %437 {handshake.bb = 7 : ui32, handshake.name = "ori24"} : <i1>
    %cs33_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs33_0"} : <>
    %cs33_0c = constant %cs33_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs33_0", value = 1 : i32} : <>, <i32>
    %442 = shrsi %428#2, %cs33_0c {handshake.bb = 7 : ui32, handshake.name = "shrsi31"} : <i32>
    %443 = select %436#3[%431, %428#1] {handshake.bb = 7 : ui32, handshake.name = "select67"} : <i1>, <i32>
    %444 = select %436#2[%432, %442] {handshake.bb = 7 : ui32, handshake.name = "select68"} : <i1>, <i32>
    %cs32_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs32_0"} : <>
    %cs32_0c = constant %cs32_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs32_0", value = true} : <>, <i1>
    %445 = xori %436#1, %cs32_0c {handshake.bb = 7 : ui32, handshake.name = "xori13"} : <i1>
    %446 = andi %445, %441 {handshake.bb = 7 : ui32, handshake.name = "andi53"} : <i1>
    %447 = ori %436#0, %446 {handshake.bb = 7 : ui32, handshake.name = "ori46"} : <i1>
    %448:5 = fork [5] %447 {handshake.bb = 7 : ui32, handshake.name = "fork80"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %448#4, %443 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink7"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %448#3, %325 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %448#2, %326 {handshake.bb = 7 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %448#1, %result_46 {handshake.bb = 7 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_56, %falseResult_57 = cond_br %448#0, %444 {handshake.bb = 7 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink8"} : <i32>
    %449 = merge %trueResult_48 {handshake.bb = 8 : ui32, handshake.name = "merge7"} : <i32>
    %450 = merge %trueResult_50 {handshake.bb = 8 : ui32, handshake.name = "merge8"} : <i32>
    %451 = merge %trueResult_52 {handshake.bb = 8 : ui32, handshake.name = "merge9"} : <i32>
    %452:2 = fork [2] %451 {handshake.bb = 8 : ui32, handshake.name = "fork81"} : <i32>
    %result_58, %index_59 = control_merge [%trueResult_54]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_59 {handshake.name = "sink9"} : <i1>
    %453 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %454 = constant %453 {handshake.bb = 8 : ui32, handshake.name = "constant29", value = 0 : i32} : <>, <i32>
    %455 = cmpi eq, %452#1, %454 {handshake.bb = 8 : ui32, handshake.name = "cmpi43"} : <i32>
    %456:4 = fork [4] %455 {handshake.bb = 8 : ui32, handshake.name = "fork82"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %456#3, %449 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %456#2, %450 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %456#1, %result_58 {handshake.bb = 8 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_66, %falseResult_67 = cond_br %456#0, %452#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink10"} : <i32>
    %457 = merge %trueResult_82 {handshake.bb = 9 : ui32, handshake.name = "merge10"} : <i32>
    %458:2 = fork [2] %457 {handshake.bb = 9 : ui32, handshake.name = "fork83"} : <i32>
    %459 = merge %trueResult_84 {handshake.bb = 9 : ui32, handshake.name = "merge11"} : <i32>
    %460 = merge %trueResult_86 {handshake.bb = 9 : ui32, handshake.name = "merge12"} : <i32>
    %461:2 = fork [2] %460 {handshake.bb = 9 : ui32, handshake.name = "fork84"} : <i32>
    %462 = merge %trueResult_88 {handshake.bb = 9 : ui32, handshake.name = "merge13"} : <i32>
    %463:2 = fork [2] %462 {handshake.bb = 9 : ui32, handshake.name = "fork85"} : <i32>
    %result_68, %index_69 = control_merge [%trueResult_90]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_69 {handshake.name = "sink11"} : <i1>
    %464 = source {handshake.bb = 9 : ui32, handshake.name = "source19"} : <>
    %465 = constant %464 {handshake.bb = 9 : ui32, handshake.name = "constant30", value = 0 : i32} : <>, <i32>
    %466 = cmpi slt, %461#1, %463#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi44"} : <i32>
    %467 = select %466[%461#0, %463#0] {handshake.bb = 9 : ui32, handshake.name = "select70"} : <i1>, <i32>
    %468 = cmpi eq, %458#1, %465 {handshake.bb = 9 : ui32, handshake.name = "cmpi45"} : <i32>
    %469:4 = fork [4] %468 {handshake.bb = 9 : ui32, handshake.name = "fork86"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %469#3, %467 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %469#2, %459 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %469#1, %result_68 {handshake.bb = 9 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_76, %falseResult_77 = cond_br %469#0, %458#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_76 {handshake.name = "sink12"} : <i32>
    %470 = mux %475#0 [%falseResult_67, %falseResult_77] {handshake.bb = 10 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %471:2 = fork [2] %470 {handshake.bb = 10 : ui32, handshake.name = "fork87"} : <i32>
    %472 = mux %475#1 [%falseResult_61, %falseResult_71] {handshake.bb = 10 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %473:2 = fork [2] %472 {handshake.bb = 10 : ui32, handshake.name = "fork88"} : <i32>
    %474 = mux %475#2 [%falseResult_63, %falseResult_73] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%falseResult_65, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %475:3 = fork [3] %index_79 {handshake.bb = 10 : ui32, handshake.name = "fork89"} : <i1>
    %476 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %477 = constant %476 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = -1 : i32} : <>, <i32>
    %478 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %479 = constant %478 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %480 = subi %471#1, %473#1 {handshake.bb = 10 : ui32, handshake.name = "subi0"} : <i32>
    %481:3 = fork [3] %480 {handshake.bb = 10 : ui32, handshake.name = "fork90"} : <i32>
    %482 = cmpi sgt, %481#2, %477 {handshake.bb = 10 : ui32, handshake.name = "cmpi46"} : <i32>
    %483 = subi %479, %481#1 {handshake.bb = 10 : ui32, handshake.name = "subi1"} : <i32>
    %484 = select %482[%481#0, %483] {handshake.bb = 10 : ui32, handshake.name = "select71"} : <i1>, <i32>
    %485 = br %484 {handshake.bb = 10 : ui32, handshake.name = "br12"} : <i32>
    %486 = br %474 {handshake.bb = 10 : ui32, handshake.name = "br13"} : <i32>
    %487 = br %471#0 {handshake.bb = 10 : ui32, handshake.name = "br14"} : <i32>
    %488 = br %473#0 {handshake.bb = 10 : ui32, handshake.name = "br15"} : <i32>
    %489 = br %result_78 {handshake.bb = 10 : ui32, handshake.name = "br16"} : <>
    %490 = mux %497#0 [%485, %falseResult_93] {handshake.bb = 11 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %491:4 = fork [4] %490 {handshake.bb = 11 : ui32, handshake.name = "fork91"} : <i32>
    %492 = trunci %491#0 {handshake.bb = 11 : ui32, handshake.name = "trunci25"} : <i32> to <i1>
    %494 = mux %497#1 [%486, %falseResult_85] {handshake.bb = 11 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %495 = mux %497#2 [%487, %falseResult_87] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %496 = mux %497#3 [%488, %falseResult_89] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %result_80, %index_81 = control_merge [%489, %falseResult_91]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %497:4 = fork [4] %index_81 {handshake.bb = 11 : ui32, handshake.name = "fork92"} : <i1>
    %501 = source {handshake.bb = 11 : ui32, handshake.name = "source23"} : <>
    %505 = source {handshake.bb = 11 : ui32, handshake.name = "source24"} : <>
    %cs49_15s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_15"} : <>
    %cs49_15c = constant %cs49_15s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_15", value = 1 : i32} : <>, <i32>
    %507 = cmpi slt, %491#3, %cs49_15c {handshake.bb = 11 : ui32, handshake.name = "cmpi47"} : <i32>
    %cs47_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs47_0"} : <>
    %cs47_0c = constant %cs47_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs47_0", value = true} : <>, <i1>
    %508 = andi %492, %cs47_0c {handshake.bb = 11 : ui32, handshake.name = "andi25"} : <i1>
    %cs50_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs50_0"} : <>
    %cs50_0c = constant %cs50_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs50_0", value = false} : <>, <i1>
    %510 = cmpi ne, %508, %cs50_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi48"} : <i1>
    %511 = ori %510, %507 {handshake.bb = 11 : ui32, handshake.name = "ori25"} : <i1>
    %512:4 = fork [4] %511 {handshake.bb = 11 : ui32, handshake.name = "fork97"} : <i1>
    %cs49_14s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_14"} : <>
    %cs49_14c = constant %cs49_14s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_14", value = 1 : i32} : <>, <i32>
    %513 = shrsi %491#2, %cs49_14c {handshake.bb = 11 : ui32, handshake.name = "shrsi32"} : <i32>
    %514:5 = fork [5] %513 {handshake.bb = 11 : ui32, handshake.name = "fork98"} : <i32>
    %515 = trunci %514#0 {handshake.bb = 11 : ui32, handshake.name = "trunci26"} : <i32> to <i1>
    %cs49_13s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_13"} : <>
    %cs49_13c = constant %cs49_13s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_13", value = 1 : i32} : <>, <i32>
    %517 = cmpi slt, %514#4, %cs49_13c {handshake.bb = 11 : ui32, handshake.name = "cmpi49"} : <i32>
    %cs51_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs51_0"} : <>
    %cs51_0c = constant %cs51_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs51_0", value = true} : <>, <i1>
    %518 = andi %515, %cs51_0c {handshake.bb = 11 : ui32, handshake.name = "andi26"} : <i1>
    %cs52_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs52_0"} : <>
    %cs52_0c = constant %cs52_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs52_0", value = false} : <>, <i1>
    %520 = cmpi ne, %518, %cs52_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi50"} : <i1>
    %521 = ori %520, %517 {handshake.bb = 11 : ui32, handshake.name = "ori26"} : <i1>
    %cs49_12s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_12"} : <>
    %cs49_12c = constant %cs49_12s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_12", value = 1 : i32} : <>, <i32>
    %522 = shrsi %514#3, %cs49_12c {handshake.bb = 11 : ui32, handshake.name = "shrsi33"} : <i32>
    %523:5 = fork [5] %522 {handshake.bb = 11 : ui32, handshake.name = "fork99"} : <i32>
    %524 = trunci %523#0 {handshake.bb = 11 : ui32, handshake.name = "trunci27"} : <i32> to <i1>
    %526 = select %512#3[%491#1, %514#2] {handshake.bb = 11 : ui32, handshake.name = "select72"} : <i1>, <i32>
    %527 = select %512#2[%514#1, %523#4] {handshake.bb = 11 : ui32, handshake.name = "select73"} : <i1>, <i32>
    %cs48_6s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs48_6"} : <>
    %cs48_6c = constant %cs48_6s {handshake.bb = 11 : ui32, handshake.name = "constant_cs48_6", value = true} : <>, <i1>
    %528 = xori %512#1, %cs48_6c {handshake.bb = 11 : ui32, handshake.name = "xori14"} : <i1>
    %529 = andi %528, %521 {handshake.bb = 11 : ui32, handshake.name = "andi54"} : <i1>
    %530 = ori %512#0, %529 {handshake.bb = 11 : ui32, handshake.name = "ori47"} : <i1>
    %531:4 = fork [4] %530 {handshake.bb = 11 : ui32, handshake.name = "fork100"} : <i1>
    %cs49_11s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_11"} : <>
    %cs49_11c = constant %cs49_11s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_11", value = 1 : i32} : <>, <i32>
    %532 = cmpi slt, %523#3, %cs49_11c {handshake.bb = 11 : ui32, handshake.name = "cmpi51"} : <i32>
    %cs53_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs53_0"} : <>
    %cs53_0c = constant %cs53_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs53_0", value = true} : <>, <i1>
    %533 = andi %524, %cs53_0c {handshake.bb = 11 : ui32, handshake.name = "andi27"} : <i1>
    %cs54_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs54_0"} : <>
    %cs54_0c = constant %cs54_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs54_0", value = false} : <>, <i1>
    %535 = cmpi ne, %533, %cs54_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi52"} : <i1>
    %536 = ori %535, %532 {handshake.bb = 11 : ui32, handshake.name = "ori27"} : <i1>
    %cs49_10s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_10"} : <>
    %cs49_10c = constant %cs49_10s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_10", value = 1 : i32} : <>, <i32>
    %537 = shrsi %523#2, %cs49_10c {handshake.bb = 11 : ui32, handshake.name = "shrsi34"} : <i32>
    %538:5 = fork [5] %537 {handshake.bb = 11 : ui32, handshake.name = "fork101"} : <i32>
    %539 = trunci %538#0 {handshake.bb = 11 : ui32, handshake.name = "trunci28"} : <i32> to <i1>
    %541 = select %531#3[%526, %523#1] {handshake.bb = 11 : ui32, handshake.name = "select75"} : <i1>, <i32>
    %542 = select %531#2[%527, %538#4] {handshake.bb = 11 : ui32, handshake.name = "select76"} : <i1>, <i32>
    %cs48_5s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs48_5"} : <>
    %cs48_5c = constant %cs48_5s {handshake.bb = 11 : ui32, handshake.name = "constant_cs48_5", value = true} : <>, <i1>
    %543 = xori %531#1, %cs48_5c {handshake.bb = 11 : ui32, handshake.name = "xori15"} : <i1>
    %544 = andi %543, %536 {handshake.bb = 11 : ui32, handshake.name = "andi55"} : <i1>
    %545 = ori %531#0, %544 {handshake.bb = 11 : ui32, handshake.name = "ori48"} : <i1>
    %546:4 = fork [4] %545 {handshake.bb = 11 : ui32, handshake.name = "fork102"} : <i1>
    %cs49_9s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_9"} : <>
    %cs49_9c = constant %cs49_9s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_9", value = 1 : i32} : <>, <i32>
    %547 = cmpi slt, %538#3, %cs49_9c {handshake.bb = 11 : ui32, handshake.name = "cmpi53"} : <i32>
    %cs55_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs55_0"} : <>
    %cs55_0c = constant %cs55_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs55_0", value = true} : <>, <i1>
    %548 = andi %539, %cs55_0c {handshake.bb = 11 : ui32, handshake.name = "andi28"} : <i1>
    %cs56_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs56_0"} : <>
    %cs56_0c = constant %cs56_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs56_0", value = false} : <>, <i1>
    %550 = cmpi ne, %548, %cs56_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi54"} : <i1>
    %551 = ori %550, %547 {handshake.bb = 11 : ui32, handshake.name = "ori28"} : <i1>
    %cs49_8s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_8"} : <>
    %cs49_8c = constant %cs49_8s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_8", value = 1 : i32} : <>, <i32>
    %552 = shrsi %538#2, %cs49_8c {handshake.bb = 11 : ui32, handshake.name = "shrsi35"} : <i32>
    %553:5 = fork [5] %552 {handshake.bb = 11 : ui32, handshake.name = "fork103"} : <i32>
    %554 = trunci %553#0 {handshake.bb = 11 : ui32, handshake.name = "trunci29"} : <i32> to <i1>
    %556 = select %546#3[%541, %538#1] {handshake.bb = 11 : ui32, handshake.name = "select78"} : <i1>, <i32>
    %557 = select %546#2[%542, %553#4] {handshake.bb = 11 : ui32, handshake.name = "select79"} : <i1>, <i32>
    %cs48_4s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs48_4"} : <>
    %cs48_4c = constant %cs48_4s {handshake.bb = 11 : ui32, handshake.name = "constant_cs48_4", value = true} : <>, <i1>
    %558 = xori %546#1, %cs48_4c {handshake.bb = 11 : ui32, handshake.name = "xori16"} : <i1>
    %559 = andi %558, %551 {handshake.bb = 11 : ui32, handshake.name = "andi56"} : <i1>
    %560 = ori %546#0, %559 {handshake.bb = 11 : ui32, handshake.name = "ori49"} : <i1>
    %561:4 = fork [4] %560 {handshake.bb = 11 : ui32, handshake.name = "fork104"} : <i1>
    %cs49_7s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_7"} : <>
    %cs49_7c = constant %cs49_7s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_7", value = 1 : i32} : <>, <i32>
    %562 = cmpi slt, %553#3, %cs49_7c {handshake.bb = 11 : ui32, handshake.name = "cmpi55"} : <i32>
    %cs57_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs57_0"} : <>
    %cs57_0c = constant %cs57_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs57_0", value = true} : <>, <i1>
    %563 = andi %554, %cs57_0c {handshake.bb = 11 : ui32, handshake.name = "andi29"} : <i1>
    %cs58_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs58_0"} : <>
    %cs58_0c = constant %cs58_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs58_0", value = false} : <>, <i1>
    %565 = cmpi ne, %563, %cs58_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi56"} : <i1>
    %566 = ori %565, %562 {handshake.bb = 11 : ui32, handshake.name = "ori29"} : <i1>
    %cs49_6s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_6"} : <>
    %cs49_6c = constant %cs49_6s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_6", value = 1 : i32} : <>, <i32>
    %567 = shrsi %553#2, %cs49_6c {handshake.bb = 11 : ui32, handshake.name = "shrsi36"} : <i32>
    %568:5 = fork [5] %567 {handshake.bb = 11 : ui32, handshake.name = "fork105"} : <i32>
    %569 = trunci %568#0 {handshake.bb = 11 : ui32, handshake.name = "trunci30"} : <i32> to <i1>
    %571 = select %561#3[%556, %553#1] {handshake.bb = 11 : ui32, handshake.name = "select81"} : <i1>, <i32>
    %572 = select %561#2[%557, %568#4] {handshake.bb = 11 : ui32, handshake.name = "select82"} : <i1>, <i32>
    %cs48_3s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs48_3"} : <>
    %cs48_3c = constant %cs48_3s {handshake.bb = 11 : ui32, handshake.name = "constant_cs48_3", value = true} : <>, <i1>
    %573 = xori %561#1, %cs48_3c {handshake.bb = 11 : ui32, handshake.name = "xori17"} : <i1>
    %574 = andi %573, %566 {handshake.bb = 11 : ui32, handshake.name = "andi57"} : <i1>
    %575 = ori %561#0, %574 {handshake.bb = 11 : ui32, handshake.name = "ori50"} : <i1>
    %576:4 = fork [4] %575 {handshake.bb = 11 : ui32, handshake.name = "fork106"} : <i1>
    %cs49_5s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_5"} : <>
    %cs49_5c = constant %cs49_5s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_5", value = 1 : i32} : <>, <i32>
    %577 = cmpi slt, %568#3, %cs49_5c {handshake.bb = 11 : ui32, handshake.name = "cmpi57"} : <i32>
    %cs59_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs59_0"} : <>
    %cs59_0c = constant %cs59_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs59_0", value = true} : <>, <i1>
    %578 = andi %569, %cs59_0c {handshake.bb = 11 : ui32, handshake.name = "andi30"} : <i1>
    %cs60_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs60_0"} : <>
    %cs60_0c = constant %cs60_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs60_0", value = false} : <>, <i1>
    %580 = cmpi ne, %578, %cs60_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi58"} : <i1>
    %581 = ori %580, %577 {handshake.bb = 11 : ui32, handshake.name = "ori30"} : <i1>
    %cs49_4s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_4"} : <>
    %cs49_4c = constant %cs49_4s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_4", value = 1 : i32} : <>, <i32>
    %582 = shrsi %568#2, %cs49_4c {handshake.bb = 11 : ui32, handshake.name = "shrsi37"} : <i32>
    %583:5 = fork [5] %582 {handshake.bb = 11 : ui32, handshake.name = "fork107"} : <i32>
    %584 = trunci %583#0 {handshake.bb = 11 : ui32, handshake.name = "trunci31"} : <i32> to <i1>
    %586 = select %576#3[%571, %568#1] {handshake.bb = 11 : ui32, handshake.name = "select84"} : <i1>, <i32>
    %587 = select %576#2[%572, %583#4] {handshake.bb = 11 : ui32, handshake.name = "select85"} : <i1>, <i32>
    %cs48_2s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs48_2"} : <>
    %cs48_2c = constant %cs48_2s {handshake.bb = 11 : ui32, handshake.name = "constant_cs48_2", value = true} : <>, <i1>
    %588 = xori %576#1, %cs48_2c {handshake.bb = 11 : ui32, handshake.name = "xori18"} : <i1>
    %589 = andi %588, %581 {handshake.bb = 11 : ui32, handshake.name = "andi58"} : <i1>
    %590 = ori %576#0, %589 {handshake.bb = 11 : ui32, handshake.name = "ori51"} : <i1>
    %591:4 = fork [4] %590 {handshake.bb = 11 : ui32, handshake.name = "fork108"} : <i1>
    %cs49_3s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_3"} : <>
    %cs49_3c = constant %cs49_3s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_3", value = 1 : i32} : <>, <i32>
    %592 = cmpi slt, %583#3, %cs49_3c {handshake.bb = 11 : ui32, handshake.name = "cmpi59"} : <i32>
    %cs61_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs61_0"} : <>
    %cs61_0c = constant %cs61_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs61_0", value = true} : <>, <i1>
    %593 = andi %584, %cs61_0c {handshake.bb = 11 : ui32, handshake.name = "andi31"} : <i1>
    %cs62_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs62_0"} : <>
    %cs62_0c = constant %cs62_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs62_0", value = false} : <>, <i1>
    %595 = cmpi ne, %593, %cs62_0c {handshake.bb = 11 : ui32, handshake.name = "cmpi60"} : <i1>
    %596 = ori %595, %592 {handshake.bb = 11 : ui32, handshake.name = "ori31"} : <i1>
    %cs49_2s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_2"} : <>
    %cs49_2c = constant %cs49_2s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_2", value = 1 : i32} : <>, <i32>
    %597 = shrsi %583#2, %cs49_2c {handshake.bb = 11 : ui32, handshake.name = "shrsi38"} : <i32>
    %598:5 = fork [5] %597 {handshake.bb = 11 : ui32, handshake.name = "fork109"} : <i32>
    %599 = trunci %598#0 {handshake.bb = 11 : ui32, handshake.name = "trunci32"} : <i32> to <i1>
    %600 = constant %501 {handshake.bb = 11 : ui32, handshake.name = "constant91", value = true} : <>, <i1>
    %601 = select %591#3[%586, %583#1] {handshake.bb = 11 : ui32, handshake.name = "select87"} : <i1>, <i32>
    %602 = select %591#2[%587, %598#4] {handshake.bb = 11 : ui32, handshake.name = "select88"} : <i1>, <i32>
    %cs48_1s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs48_1"} : <>
    %cs48_1c = constant %cs48_1s {handshake.bb = 11 : ui32, handshake.name = "constant_cs48_1", value = true} : <>, <i1>
    %603 = xori %591#1, %cs48_1c {handshake.bb = 11 : ui32, handshake.name = "xori19"} : <i1>
    %604 = andi %603, %596 {handshake.bb = 11 : ui32, handshake.name = "andi59"} : <i1>
    %605 = ori %591#0, %604 {handshake.bb = 11 : ui32, handshake.name = "ori52"} : <i1>
    %606:4 = fork [4] %605 {handshake.bb = 11 : ui32, handshake.name = "fork110"} : <i1>
    %cs49_1s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_1"} : <>
    %cs49_1c = constant %cs49_1s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_1", value = 1 : i32} : <>, <i32>
    %607 = cmpi slt, %598#3, %cs49_1c {handshake.bb = 11 : ui32, handshake.name = "cmpi61"} : <i32>
    %608 = andi %599, %600 {handshake.bb = 11 : ui32, handshake.name = "andi32"} : <i1>
    %609 = constant %505 {handshake.bb = 11 : ui32, handshake.name = "constant92", value = false} : <>, <i1>
    %610 = cmpi ne, %608, %609 {handshake.bb = 11 : ui32, handshake.name = "cmpi62"} : <i1>
    %611 = ori %610, %607 {handshake.bb = 11 : ui32, handshake.name = "ori32"} : <i1>
    %cs49_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs49_0"} : <>
    %cs49_0c = constant %cs49_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs49_0", value = 1 : i32} : <>, <i32>
    %612 = shrsi %598#2, %cs49_0c {handshake.bb = 11 : ui32, handshake.name = "shrsi39"} : <i32>
    %613 = select %606#3[%601, %598#1] {handshake.bb = 11 : ui32, handshake.name = "select90"} : <i1>, <i32>
    %614 = select %606#2[%602, %612] {handshake.bb = 11 : ui32, handshake.name = "select91"} : <i1>, <i32>
    %cs48_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs48_0"} : <>
    %cs48_0c = constant %cs48_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs48_0", value = true} : <>, <i1>
    %615 = xori %606#1, %cs48_0c {handshake.bb = 11 : ui32, handshake.name = "xori20"} : <i1>
    %616 = andi %615, %611 {handshake.bb = 11 : ui32, handshake.name = "andi60"} : <i1>
    %617 = ori %606#0, %616 {handshake.bb = 11 : ui32, handshake.name = "ori53"} : <i1>
    %618:6 = fork [6] %617 {handshake.bb = 11 : ui32, handshake.name = "fork111"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %618#5, %613 {handshake.bb = 11 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink13"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %618#4, %494 {handshake.bb = 11 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %618#3, %495 {handshake.bb = 11 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %618#2, %496 {handshake.bb = 11 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %618#1, %result_80 {handshake.bb = 11 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %618#0, %614 {handshake.bb = 11 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink14"} : <i32>
    %619 = mux %621#0 [%trueResult_60, %trueResult_70] {handshake.bb = 12 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %620 = mux %621#1 [%trueResult_62, %trueResult_72] {handshake.bb = 12 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_94, %index_95 = control_merge [%trueResult_64, %trueResult_74]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %621:2 = fork [2] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork112"} : <i1>
    %622 = shli %619, %620 {handshake.bb = 12 : ui32, handshake.name = "shli0"} : <i32>
    %623 = br %622 {handshake.bb = 12 : ui32, handshake.name = "br17"} : <i32>
    %624 = br %result_94 {handshake.bb = 12 : ui32, handshake.name = "br18"} : <>
    %625 = mux %index_97 [%trueResult, %trueResult_4, %623] {handshake.bb = 13 : ui32, handshake.name = "mux21"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_96, %index_97 = control_merge [%trueResult_0, %trueResult_6, %624]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_96 {handshake.name = "sink15"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %625, %0#0 : <i32>, <>
  }
}

