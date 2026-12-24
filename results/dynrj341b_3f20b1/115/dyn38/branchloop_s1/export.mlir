module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 0.33333332999999998 : f64, "2" = 2.000000e-01 : f64, "3" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = mux %16#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = buffer %11#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13 = trunci %12 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %15 = mux %16#1 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %20 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %21 = cmpi eq, %19, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %23 = buffer %11#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %22#0, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %24 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %26 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %27:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %28 = trunci %27#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %32 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i2>
    %33 = andi %32, %31 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %34 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %35 = cmpi eq, %33, %34 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %36:3 = fork [3] %35 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %37 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %36#0, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %38 = buffer %falseResult_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %36#1, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %39 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_14, %falseResult_15 = cond_br %36#2, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %40 = mux %45#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %45#1 [%trueResult_12, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %45:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %53 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %55 = shrsi %54, %52 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %57 = trunci %56#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %60 = addi %44#3, %59 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %63 = andi %57, %62 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %66 = cmpi eq, %63, %65 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %67:3 = fork [3] %66 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %70 = shrsi %56#2, %69 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %71:3 = fork [3] %70 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %72 = trunci %71#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %73 = addi %44#2, %48 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %76 = andi %72, %75 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %79 = cmpi eq, %76, %78 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %80 = select %67#0[%71#2, %56#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %81 = select %67#1[%73, %60] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %82 = andi %67#2, %79 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %83:3 = fork [3] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %86 = shrsi %71#1, %85 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %87:3 = fork [3] %86 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %88 = trunci %87#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %91 = addi %44#1, %90 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %94 = andi %88, %93 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %96 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %97 = cmpi eq, %94, %96 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %98 = select %83#2[%87#2, %80] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %99 = select %83#1[%91, %81] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %100 = andi %83#0, %97 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %102 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %103 = constant %102 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %104 = shrsi %87#1, %103 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %106 = trunci %105#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %107 = addi %44#0, %50 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %108 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %109 = constant %108 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %110 = andi %106, %109 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %111 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %112 = cmpi eq, %110, %111 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %113 = select %101#2[%105#1, %98] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %114 = select %101#1[%107, %99] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %115 = andi %101#0, %112 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %117:3 = fork [3] %116 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %118 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %117#2, %118 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %119 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %117#1, %119 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %120 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %trueResult_22, %falseResult_23 = cond_br %117#0, %120 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %121 = mux %123#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %122 = mux %123#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %123:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %124 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %125 = constant %124 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %126 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i32>
    %128 = addi %127, %125 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %129 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i32>
    %130 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %131 = constant %130 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %132 = shrsi %trueResult_4, %131 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %133 = mux %139#0 [%129, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %134 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %135 = buffer %139#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i1>
    %136 = mux %135 [%128, %134] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %139:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %140 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %141 = constant %140 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %142 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %144 = addi %143, %141 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %145 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %146 = constant %145 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %147 = cmpi sgt, %138#1, %146 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %148:3 = fork [3] %147 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %148#2, %138#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %148#1, %144 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %149 = buffer %result_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_32, %falseResult_33 = cond_br %148#0, %149 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %150 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %150, %0#1 : <i32>, <>
  }
}

