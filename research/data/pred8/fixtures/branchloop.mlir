module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %7 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %9 = mux %14#0 [%trueResult, %trueResult_32] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %13 = mux %14#1 [%8, %trueResult_34] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_36]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %18 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %19 = cmpi eq, %17, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %20:3 = fork [3] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#1, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %21 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %23 = trunci %22#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %25 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink1"} : <i1>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %cs0_0s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %28 = andi %23, %cs0_0c {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %29 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %30 = cmpi eq, %28, %29 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %31:3 = fork [3] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %31#0, %22#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %31#1, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %31#2, %result_10 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %32 = mux %35#0 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %35#1 [%trueResult_14, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34:8 = fork [8] %33 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_18, %index_19 = control_merge [%trueResult_16, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %35:2 = fork [2] %index_19 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %cs2_8s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %cs2_8c = constant %cs2_8s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %54 = shrsi %32, %cs2_8c {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %56 = trunci %55#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %cs2_7s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %cs2_7c = constant %cs2_7s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %58 = addi %34#7, %cs2_7c {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %cs3_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %59 = andi %56, %cs3_0c {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %cs4_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %61 = cmpi eq, %59, %cs4_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %62:3 = fork [3] %61 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %cs2_6s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %cs2_6c = constant %cs2_6s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %63 = shrsi %55#2, %cs2_6c {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %65 = trunci %64#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %67 = addi %34#6, %43 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %cs5_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %68 = andi %65, %cs5_0c {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %cs6_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %70 = cmpi eq, %68, %cs6_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %71 = select %62#0[%64#2, %55#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %72 = select %62#1[%67, %58] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %73 = andi %62#2, %70 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %74:3 = fork [3] %73 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %cs2_5s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %cs2_5c = constant %cs2_5s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %75 = shrsi %64#1, %cs2_5c {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %76:3 = fork [3] %75 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %77 = trunci %76#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %cs1_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %79 = addi %34#5, %cs1_0c {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %cs7_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %80 = andi %77, %cs7_0c {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %cs8_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %82 = cmpi eq, %80, %cs8_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %83 = select %74#2[%76#2, %71] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %84 = select %74#1[%79, %72] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %85 = andi %74#0, %82 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %86:3 = fork [3] %85 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %cs2_4s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %cs2_4c = constant %cs2_4s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %87 = shrsi %76#1, %cs2_4c {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %91 = addi %34#4, %45 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %cs9_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %92 = andi %89, %cs9_0c {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %cs10_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %94 = cmpi eq, %92, %cs10_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %95 = select %86#2[%88#2, %83] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %96 = select %86#1[%91, %84] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %97 = andi %86#0, %94 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %98:3 = fork [3] %97 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %cs2_3s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %99 = shrsi %88#1, %cs2_3c {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %100:3 = fork [3] %99 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %101 = trunci %100#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %103 = addi %34#3, %47 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %cs11_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %cs11_0c = constant %cs11_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %104 = andi %101, %cs11_0c {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %cs12_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %cs12_0c = constant %cs12_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %106 = cmpi eq, %104, %cs12_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %107 = select %98#2[%100#2, %95] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %108 = select %98#1[%103, %96] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %109 = andi %98#0, %106 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %110:3 = fork [3] %109 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %cs2_2s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %111 = shrsi %100#1, %cs2_2c {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %112:3 = fork [3] %111 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %113 = trunci %112#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %115 = addi %34#2, %49 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %cs13_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %cs13_0c = constant %cs13_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %116 = andi %113, %cs13_0c {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %cs14_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %cs14_0c = constant %cs14_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %118 = cmpi eq, %116, %cs14_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %119 = select %110#2[%112#2, %107] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %120 = select %110#1[%115, %108] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %121 = andi %110#0, %118 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %122:3 = fork [3] %121 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %cs2_1s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %123 = shrsi %112#1, %cs2_1c {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %124:3 = fork [3] %123 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %125 = trunci %124#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %127 = addi %34#1, %51 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %cs15_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %cs15_0c = constant %cs15_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %128 = andi %125, %cs15_0c {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %cs16_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %cs16_0c = constant %cs16_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %130 = cmpi eq, %128, %cs16_0c {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %131 = select %122#2[%124#2, %119] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %132 = select %122#1[%127, %120] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %133 = andi %122#0, %130 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %134:3 = fork [3] %133 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %cs2_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %135 = shrsi %124#1, %cs2_0c {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %137 = trunci %136#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %139 = addi %34#0, %53 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %cs17_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %cs17_0c = constant %cs17_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %140 = andi %137, %cs17_0c {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %141 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %142 = cmpi eq, %140, %141 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %143 = select %134#2[%136#1, %131] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %144 = select %134#1[%139, %132] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %145 = andi %134#0, %142 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %146:3 = fork [3] %145 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %146#2, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %146#1, %144 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %146#0, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %147 = mux %149#0 [%falseResult_15, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %148 = mux %149#1 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_26, %index_27 = control_merge [%falseResult_17, %falseResult_25]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %149:2 = fork [2] %index_27 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %150 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %151 = constant %150 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %152 = addi %148, %151 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %153 = br %147 {handshake.bb = 4 : ui32, handshake.name = "br2"} : <i32>
    %154 = br %152 {handshake.bb = 4 : ui32, handshake.name = "br3"} : <i32>
    %155 = br %result_26 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <>
    %156 = merge %trueResult_4 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i32>
    %157 = merge %trueResult_6 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %result_28, %index_29 = control_merge [%trueResult_8]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_29 {handshake.name = "sink2"} : <i1>
    %158 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %159 = constant %158 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %160 = shrsi %156, %159 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %161 = br %157 {handshake.bb = 5 : ui32, handshake.name = "br5"} : <i32>
    %162 = br %160 {handshake.bb = 5 : ui32, handshake.name = "br6"} : <i32>
    %163 = br %result_28 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <>
    %164 = mux %167#0 [%153, %161] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %165 = mux %167#1 [%154, %162] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %166:2 = fork [2] %165 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_30, %index_31 = control_merge [%155, %163]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %167:2 = fork [2] %index_31 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %cs18_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %cs18_1c = constant %cs18_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %171 = addi %164, %cs18_1c {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %cs18_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %cs18_0c = constant %cs18_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %172 = cmpi sgt, %166#1, %cs18_0c {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %173:3 = fork [3] %172 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %173#2, %166#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink3"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %173#1, %171 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %173#0, %result_30 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %174 = mux %index_39 [%7, %falseResult_35] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%falseResult_3, %falseResult_37]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_38 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %174, %0#1 : <i32>, <>
  }
}

