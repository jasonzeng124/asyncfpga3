module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 2.000000e-01 : f64, "2" = 0.000000e+00 : f64, "3" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %22 = buffer %11#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %23 = buffer %21#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %23, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %24 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %25 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %26 = buffer %21#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %26, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %27 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %29 = trunci %28#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %30 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %34 = andi %29, %33 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %35 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %36 = cmpi eq, %34, %35 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %37:3 = fork [3] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %38 = buffer %28#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %39 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %39, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %40 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %41 = buffer %37#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %41, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %37#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %42 = mux %48#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %48#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %45:8 = fork [8] %44 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %46 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <>
    %result_16, %index_17 = control_merge [%trueResult_14, %46]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %47 = buffer %index_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i1>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %64 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %65 = shrsi %64, %63 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %67 = buffer %66#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %68 = trunci %67 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %71 = addi %45#7, %70 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %74 = andi %68, %73 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %77 = cmpi eq, %74, %76 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %78:3 = fork [3] %77 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %81 = buffer %66#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %82 = shrsi %81, %80 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %83:3 = fork [3] %82 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %84 = trunci %83#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %85 = addi %45#6, %51 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %88 = andi %84, %87 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %91 = cmpi eq, %88, %90 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %92 = select %78#0[%83#2, %66#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %93 = select %78#1[%85, %71] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %94 = andi %78#2, %91 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %96:3 = fork [3] %95 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %97 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %98 = constant %97 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %99 = shrsi %83#1, %98 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %100:3 = fork [3] %99 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %101 = trunci %100#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %102 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %103 = constant %102 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %104 = addi %45#5, %103 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %105 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %106 = constant %105 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %107 = andi %101, %106 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %108 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %109 = constant %108 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %110 = cmpi eq, %107, %109 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %111 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %112 = select %96#2[%100#2, %111] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %113 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %114 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %115 = select %96#1[%114, %113] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %116 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %117 = andi %96#0, %116 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %118:3 = fork [3] %117 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %119 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %120 = constant %119 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %121 = shrsi %100#1, %120 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %122:3 = fork [3] %121 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %123 = trunci %122#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %124 = addi %45#4, %53 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %125 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %126 = constant %125 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %127 = andi %123, %126 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %129 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %130 = cmpi eq, %127, %129 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %131 = select %118#2[%122#2, %112] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %132 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %133 = select %118#1[%132, %115] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %134 = buffer %118#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %135 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i1>
    %136 = andi %134, %135 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %137:3 = fork [3] %136 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %138 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %139 = constant %138 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %140 = shrsi %122#1, %139 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %141:3 = fork [3] %140 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %142 = trunci %141#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %143 = addi %45#3, %55 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %144 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %145 = constant %144 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %146 = andi %142, %145 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %147 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %148 = constant %147 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %149 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i2>
    %150 = cmpi eq, %149, %148 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %151 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %152 = select %137#2[%141#2, %151] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %153 = buffer %133, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %154 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %155 = select %137#1[%154, %153] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %156 = andi %137#0, %150 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %157:3 = fork [3] %156 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %158 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %159 = constant %158 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %160 = shrsi %141#1, %159 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %161:3 = fork [3] %160 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %162 = trunci %161#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %163 = addi %45#2, %57 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %164 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %165 = constant %164 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %166 = andi %162, %165 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %167 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %168 = constant %167 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %169 = cmpi eq, %166, %168 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %170 = select %157#2[%161#2, %152] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %171 = select %157#1[%163, %155] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %172 = buffer %157#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %173 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %174 = andi %172, %173 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %175:3 = fork [3] %174 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %176 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %177 = constant %176 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %178 = shrsi %161#1, %177 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %179:3 = fork [3] %178 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %180 = trunci %179#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %181 = addi %45#1, %59 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %182 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %183 = constant %182 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %184 = andi %180, %183 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %185 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %186 = constant %185 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %187 = cmpi eq, %184, %186 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %188 = select %175#2[%179#2, %170] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %189 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %190 = buffer %175#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %191 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %192 = select %190[%191, %189] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %193 = andi %175#0, %187 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %194:3 = fork [3] %193 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %195 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %196 = constant %195 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %197 = shrsi %179#1, %196 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %199 = trunci %198#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %200 = addi %45#0, %61 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %201 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %202 = constant %201 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %203 = andi %199, %202 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %204 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %205 = cmpi eq, %203, %204 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %206 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %207 = buffer %194#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %208 = select %207[%198#1, %206] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %209 = buffer %194#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i1>
    %210 = select %209[%200, %192] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %211 = andi %194#0, %205 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %212:3 = fork [3] %211 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %213 = buffer %212#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %213, %208 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %214 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %215 = buffer %212#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %215, %214 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %216 = buffer %result_16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_22, %falseResult_23 = cond_br %212#0, %216 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %217 = buffer %221#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i1>
    %218 = mux %217 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %219 = buffer %221#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i1>
    %220 = mux %219 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %221:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %222 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %223 = constant %222 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %224 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i32>
    %225 = addi %224, %223 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %226 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i32>
    %227 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %228 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer6"} : <i32>
    %229 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %230 = constant %229 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %231 = shrsi %trueResult_4, %230 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %232 = mux %239#0 [%226, %228] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %233 = mux %239#1 [%227, %231] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %236:2 = fork [2] %235 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %237 = buffer %result_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <>
    %238 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <>
    %result_26, %index_27 = control_merge [%237, %238]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %239:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %240 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %241 = constant %240 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %242 = buffer %232, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %244 = addi %243, %241 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %245 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %246 = constant %245 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %247 = cmpi sgt, %236#1, %246 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %248:3 = fork [3] %247 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %248#2, %236#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %249 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %248#1, %249 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %250 = buffer %result_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <>
    %trueResult_32, %falseResult_33 = cond_br %248#0, %250 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %251 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %251, %0#1 : <i32>, <>
  }
}

