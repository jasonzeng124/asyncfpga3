module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer92"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %8 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %10 = buffer %19#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %11 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %13 = mux %10 [%trueResult, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %16 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %17 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %18 = mux %19#1 [%9, %17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = andi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %23 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %24 = cmpi eq, %22, %23 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %27:3 = fork [3] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %28 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %27#0, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %30 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %32 = buffer %27#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %32, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %33 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_8, %falseResult_9 = cond_br %27#2, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %35:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %36 = trunci %35#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %37 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %41 = andi %36, %40 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %42 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %43 = cmpi eq, %41, %42 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i1>
    %45:3 = fork [3] %44 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %46 = buffer %35#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %47 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %47, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %48 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %45#1, %48 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %45#2, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %49 = buffer %trueResult_18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %50 = mux %60#0 [%trueResult_10, %49] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %52 = buffer %51, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %53 = mux %60#1 [%52, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %56:8 = fork [8] %55 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %57 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <>
    %58 = buffer %57, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <>
    %result_16, %index_17 = control_merge [%58, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %59 = buffer %index_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i1>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %76 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %78 = shrsi %77, %75 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %80 = trunci %79#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %83 = addi %56#7, %82 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %86 = andi %80, %85 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %89 = cmpi eq, %86, %88 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %90:3 = fork [3] %89 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %92 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %93 = buffer %79#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %94 = shrsi %93, %92 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %95:3 = fork [3] %94 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %96 = trunci %95#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %97 = addi %56#6, %63 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %98 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %99 = constant %98 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %100 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i2>
    %101 = buffer %100, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i2>
    %102 = andi %101, %99 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %103 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %104 = constant %103 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %105 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i2>
    %106 = cmpi eq, %105, %104 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %107 = select %90#0[%95#2, %79#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %108 = select %90#1[%97, %83] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %109 = buffer %90#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %111 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i1>
    %112 = andi %110, %111 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %113:3 = fork [3] %112 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %114 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %115 = constant %114 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %116 = shrsi %95#1, %115 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %119:3 = fork [3] %118 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %120 = trunci %119#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %121 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %122 = constant %121 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %123 = addi %56#5, %122 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %124 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %125 = constant %124 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %126 = andi %120, %125 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %127 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %128 = constant %127 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %129 = cmpi eq, %126, %128 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %130 = select %113#2[%119#2, %107] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %131 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %132 = select %113#1[%123, %131] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %133 = andi %113#0, %129 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %134:3 = fork [3] %133 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %135 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %136 = constant %135 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %137 = shrsi %119#1, %136 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %138:3 = fork [3] %137 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %139 = trunci %138#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %140 = addi %56#4, %65 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %141 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %142 = constant %141 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %143 = andi %139, %142 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %144 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %145 = constant %144 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %146 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i2>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i2>
    %148 = cmpi eq, %147, %145 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %149 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %151 = select %134#2[%138#2, %150] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %152 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %154 = select %134#1[%140, %153] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %155 = andi %134#0, %148 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i1>
    %158:3 = fork [3] %157 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %159 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %160 = constant %159 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %161 = shrsi %138#1, %160 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %162:3 = fork [3] %161 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %163 = trunci %162#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %164 = addi %56#3, %67 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %165 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %166 = constant %165 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %167 = andi %163, %166 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %168 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %169 = constant %168 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %170 = cmpi eq, %167, %169 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %171 = select %158#2[%162#2, %151] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %172 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %174 = select %158#1[%164, %173] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %175 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i1>
    %176 = andi %158#0, %175 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i1>
    %178:3 = fork [3] %177 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %179 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %180 = constant %179 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %181 = shrsi %162#1, %180 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %182:3 = fork [3] %181 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %183 = buffer %182#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %185 = trunci %184 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %186 = addi %56#2, %69 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %187 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %188 = constant %187 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %189 = andi %185, %188 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %190 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %191 = constant %190 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %192 = cmpi eq, %189, %191 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %193 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %195 = select %178#2[%182#2, %194] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %196 = select %178#1[%186, %174] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %197 = andi %178#0, %192 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i1>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i1>
    %200:3 = fork [3] %199 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %201 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %202 = constant %201 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %203 = shrsi %182#1, %202 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %206:3 = fork [3] %205 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %207 = trunci %206#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %208 = addi %56#1, %71 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %209 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %210 = constant %209 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %211 = andi %207, %210 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %212 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %213 = constant %212 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %214 = cmpi eq, %211, %213 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %215 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %217 = select %200#2[%206#2, %216] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %218 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %220 = select %200#1[%208, %219] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %221 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i1>
    %222 = andi %200#0, %221 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %223:3 = fork [3] %222 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %224 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %225 = constant %224 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %226 = shrsi %206#1, %225 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %227:2 = fork [2] %226 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %228 = trunci %227#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %229 = addi %56#0, %73 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %230 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %231 = constant %230 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %232 = andi %228, %231 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %233 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %234 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i2>
    %235 = cmpi eq, %234, %233 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %236 = select %223#2[%227#1, %217] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %237 = select %223#1[%229, %220] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %238 = buffer %223#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i1>
    %239 = andi %238, %235 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i1>
    %241:3 = fork [3] %240 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %242 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %241#2, %242 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %243 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %241#1, %244 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %245 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <>
    %trueResult_22, %falseResult_23 = cond_br %241#0, %246 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %247 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %249 = buffer %255#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i1>
    %250 = mux %249 [%248, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %251 = buffer %255#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i1>
    %252 = mux %251 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %253 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <>
    %254 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer90"} : <>
    %result_24, %index_25 = control_merge [%253, %254]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %255:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %256 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %257 = constant %256 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %258 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %259 = addi %258, %257 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %260 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer10"} : <i32>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer11"} : <i32>
    %262 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %263 = constant %262 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %264 = buffer %261, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i32>
    %265 = shrsi %264, %263 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %266 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i32>
    %268 = mux %276#0 [%267, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %269 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i32>
    %270 = mux %276#1 [%269, %265] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i32>
    %273:2 = fork [2] %272 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %274 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <>
    %result_26, %index_27 = control_merge [%result_24, %274]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %275 = buffer %index_27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i1>
    %276:2 = fork [2] %275 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %277 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %278 = constant %277 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %279 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %280 = addi %279, %278 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %281 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %282 = constant %281 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %283 = cmpi sgt, %273#1, %282 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i1>
    %285:3 = fork [3] %284 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %285#2, %273#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %285#1, %280 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %286 = buffer %result_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <>
    %287 = buffer %285#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %287, %286 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %288 = mux %index_35 [%8, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %288, %0#1 : <i32>, <>
  }
}

