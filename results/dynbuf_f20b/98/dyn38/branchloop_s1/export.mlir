module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 5.000000e-01 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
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
    %9 = mux %15#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %13 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %14 = mux %15#1 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = andi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %19 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %20 = cmpi eq, %18, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %21:3 = fork [3] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %21#0, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %22 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %21#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %23:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %24 = trunci %23#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %27 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %28 = andi %24, %27 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %29 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %30 = cmpi eq, %28, %29 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %31:3 = fork [3] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %31#0, %23#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %31#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %31#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %32 = mux %37#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %37#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %36:8 = fork [8] %35 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %37:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %40 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %42 = constant %41 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %53 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %54 = shrsi %53, %52 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %57 = trunci %56#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %60 = addi %36#7, %59 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %63 = andi %57, %62 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %66 = cmpi eq, %63, %65 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %67:3 = fork [3] %66 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %70 = shrsi %56#2, %69 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %71:3 = fork [3] %70 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %72 = trunci %71#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %73 = addi %36#6, %40 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %76 = andi %72, %75 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %79 = cmpi eq, %76, %78 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %80 = select %67#0[%71#2, %56#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %81 = select %67#1[%73, %60] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %82 = andi %67#2, %79 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %83:3 = fork [3] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %86 = shrsi %71#1, %85 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %87:3 = fork [3] %86 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %88 = trunci %87#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %91 = addi %36#5, %90 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %94 = andi %88, %93 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %96 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %97 = cmpi eq, %94, %96 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %98 = select %83#2[%87#2, %80] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %99 = select %83#1[%91, %81] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %100 = andi %83#0, %97 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %102 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %103 = constant %102 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %104 = shrsi %87#1, %103 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %105:3 = fork [3] %104 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %106 = trunci %105#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %107 = addi %36#4, %42 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %108 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %109 = constant %108 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %110 = andi %106, %109 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %111 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %112 = constant %111 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %113 = cmpi eq, %110, %112 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %114 = select %101#2[%105#2, %98] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %115 = select %101#1[%107, %99] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %116 = andi %101#0, %113 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %117:3 = fork [3] %116 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %118 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %119 = constant %118 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %120 = shrsi %105#1, %119 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %122 = trunci %121#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %123 = addi %36#3, %44 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %124 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %125 = constant %124 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %126 = andi %122, %125 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %127 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %128 = constant %127 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %129 = cmpi eq, %126, %128 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %130 = select %117#2[%121#2, %114] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %131 = select %117#1[%123, %115] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %132 = andi %117#0, %129 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %133:3 = fork [3] %132 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %134 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %135 = constant %134 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %136 = shrsi %121#1, %135 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %137:3 = fork [3] %136 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %138 = trunci %137#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %139 = addi %36#2, %46 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %140 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %141 = constant %140 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %142 = andi %138, %141 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %143 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %144 = constant %143 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %145 = cmpi eq, %142, %144 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %146 = select %133#2[%137#2, %130] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %147 = select %133#1[%139, %131] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %148 = andi %133#0, %145 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %149:3 = fork [3] %148 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %150 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %151 = constant %150 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %152 = shrsi %137#1, %151 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %153:3 = fork [3] %152 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %154 = trunci %153#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %155 = addi %36#1, %48 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %156 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %157 = constant %156 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %158 = andi %154, %157 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %159 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %160 = constant %159 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %161 = cmpi eq, %158, %160 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %162 = select %149#2[%153#2, %146] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %163 = select %149#1[%155, %147] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %164 = andi %149#0, %161 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %165:3 = fork [3] %164 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %166 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %167 = constant %166 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %168 = shrsi %153#1, %167 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %169:2 = fork [2] %168 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %170 = trunci %169#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %171 = addi %36#0, %50 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %172 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %173 = constant %172 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %174 = andi %170, %173 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %175 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %176 = cmpi eq, %174, %175 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %177 = select %165#2[%169#1, %162] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %178 = select %165#1[%171, %163] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %179 = andi %165#0, %176 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %180:3 = fork [3] %179 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %180#2, %177 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %180#1, %178 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %181 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_22, %falseResult_23 = cond_br %180#0, %181 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %182 = mux %184#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %183 = mux %184#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %184:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %185 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %186 = constant %185 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %187 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i32>
    %188 = addi %187, %186 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %189 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i32>
    %190 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %191 = constant %190 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %192 = shrsi %trueResult_4, %191 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %193 = mux %198#0 [%189, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = mux %198#1 [%188, %192] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer11"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <i32>
    %197:2 = fork [2] %196 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %198:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %199 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %200 = constant %199 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %201 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer9"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer10"} : <i32>
    %203 = addi %202, %200 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %204 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %205 = constant %204 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %206 = cmpi sgt, %197#1, %205 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %207:3 = fork [3] %206 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %207#2, %197#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %207#1, %203 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %208 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <>
    %trueResult_32, %falseResult_33 = cond_br %207#0, %208 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %209 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %209, %0#1 : <i32>, <>
  }
}

