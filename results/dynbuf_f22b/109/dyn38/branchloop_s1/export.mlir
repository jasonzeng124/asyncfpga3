module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = buffer %21#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %10 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i32>
    %12 = mux %9 [%trueResult, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = buffer %13#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %15 = trunci %14 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %16 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %17 = buffer %21#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %18 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %20 = mux %17 [%8, %19] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = andi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %25 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %26 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %28 = cmpi eq, %27, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %29:3 = fork [3] %28 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %30 = buffer %13#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %32 = buffer %29#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %33 = buffer %32, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %33, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %34 = buffer %29#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %34, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %35 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_8, %falseResult_9 = cond_br %29#2, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %36:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %37 = trunci %36#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %38 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %40 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %44 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i2>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i2>
    %46 = andi %45, %43 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %47 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %48 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i2>
    %49 = cmpi eq, %48, %47 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %50:3 = fork [3] %49 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %51 = buffer %36#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %52 = buffer %50#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %52, %51 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %53 = buffer %50#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %53, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %50#2, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %54 = mux %61#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %56 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %57 = mux %56 [%55, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %58:8 = fork [8] %57 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %59 = buffer %index_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i1>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %77 = shrsi %54, %76 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %80 = trunci %79#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %83 = buffer %58#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %84 = addi %83, %82 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %87 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i2>
    %88 = andi %87, %86 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %91 = cmpi eq, %88, %90 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i1>
    %93:3 = fork [3] %92 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %94 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %95 = constant %94 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %96 = shrsi %79#2, %95 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %100 = trunci %99#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %101 = addi %58#6, %64 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %102 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %103 = constant %102 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %104 = andi %100, %103 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %105 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %106 = constant %105 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %107 = cmpi eq, %104, %106 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %108 = buffer %79#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %109 = select %93#0[%99#2, %108] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %110 = buffer %93#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i1>
    %111 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %112 = select %110[%111, %84] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %113 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i1>
    %114 = andi %93#2, %113 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %115:3 = fork [3] %114 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %116 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %117 = constant %116 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %118 = shrsi %99#1, %117 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %119:3 = fork [3] %118 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %120 = trunci %119#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %121 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %122 = constant %121 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %123 = addi %58#5, %122 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %124 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %125 = constant %124 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %126 = andi %120, %125 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %127 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %128 = constant %127 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %129 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i2>
    %130 = cmpi eq, %129, %128 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %131 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %132 = buffer %115#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i1>
    %133 = select %132[%119#2, %131] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %134 = select %115#1[%123, %112] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %135 = andi %115#0, %130 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i1>
    %137:3 = fork [3] %136 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %138 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %139 = constant %138 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %140 = shrsi %119#1, %139 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %143:3 = fork [3] %142 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %144 = trunci %143#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %145 = addi %58#4, %66 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %146 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %147 = constant %146 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %148 = andi %144, %147 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %149 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %150 = constant %149 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %151 = cmpi eq, %148, %150 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %152 = buffer %137#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i1>
    %153 = select %152[%143#2, %133] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %154 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %155 = select %137#1[%145, %154] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %156 = andi %137#0, %151 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %157:3 = fork [3] %156 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %158 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %159 = constant %158 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %160 = shrsi %143#1, %159 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %161:3 = fork [3] %160 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %162 = trunci %161#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %163 = addi %58#3, %68 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %164 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %165 = constant %164 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %166 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i2>
    %167 = andi %166, %165 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %168 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %169 = constant %168 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %170 = cmpi eq, %167, %169 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %171 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %173 = buffer %157#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i1>
    %174 = select %173[%161#2, %172] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %175 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %177 = buffer %157#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i1>
    %178 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %179 = select %177[%178, %176] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %180 = buffer %157#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i1>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i1>
    %182 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i1>
    %183 = andi %181, %182 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %184:3 = fork [3] %183 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %185 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %186 = constant %185 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %187 = shrsi %161#1, %186 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %188:3 = fork [3] %187 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %189 = trunci %188#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %190 = addi %58#2, %70 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %191 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %192 = constant %191 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %193 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i2>
    %194 = andi %193, %192 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %195 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %196 = constant %195 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %197 = cmpi eq, %194, %196 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %198 = select %184#2[%188#2, %174] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %199 = select %184#1[%190, %179] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %200 = andi %184#0, %197 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %201:3 = fork [3] %200 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %202 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %203 = constant %202 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %204 = shrsi %188#1, %203 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %205:3 = fork [3] %204 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %206 = trunci %205#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %207 = addi %58#1, %72 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %208 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %209 = constant %208 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %210 = andi %206, %209 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %211 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %212 = constant %211 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %213 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i2>
    %214 = cmpi eq, %213, %212 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %215 = select %201#2[%205#2, %198] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %216 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %217 = select %201#1[%207, %216] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %218 = buffer %201#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i1>
    %219 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i1>
    %220 = andi %218, %219 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i1>
    %222:3 = fork [3] %221 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %223 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %224 = constant %223 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %225 = shrsi %205#1, %224 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %226:2 = fork [2] %225 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %227 = trunci %226#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %228 = buffer %58#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %229 = addi %228, %74 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %230 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %231 = constant %230 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %232 = andi %227, %231 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %233 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %234 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i2>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i2>
    %236 = cmpi eq, %235, %233 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %237 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %239 = select %222#2[%226#1, %238] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %240 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %242 = select %222#1[%229, %241] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %243 = andi %222#0, %236 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i1>
    %245:3 = fork [3] %244 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %246 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %248 = buffer %245#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %248, %247 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %249 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %245#1, %249 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %250 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <>
    %trueResult_22, %falseResult_23 = cond_br %245#0, %251 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %252 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer96"} : <i32>
    %253 = mux %260#0 [%falseResult_13, %252] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %254 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i32>
    %255 = mux %260#1 [%254, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %256 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <>
    %257 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer97"} : <>
    %result_24, %index_25 = control_merge [%256, %257]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %258 = buffer %index_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i1>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i1>
    %260:2 = fork [2] %259 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %261 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %262 = constant %261 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %263 = buffer %255, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i32>
    %264 = addi %263, %262 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %265 = buffer %253, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i32>
    %266 = buffer %result_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <>
    %267 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %268 = constant %267 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %269 = buffer %trueResult_4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer11"} : <i32>
    %270 = shrsi %269, %268 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %271 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i32>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i32>
    %273 = buffer %270, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <i32>
    %274 = buffer %trueResult_8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <>
    %275 = mux %280#0 [%265, %272] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %276 = buffer %280#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i1>
    %277 = mux %276 [%264, %273] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %278:2 = fork [2] %277 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %279 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <>
    %result_26, %index_27 = control_merge [%266, %279]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %280:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %281 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %282 = constant %281 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %283 = addi %275, %282 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %284 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %285 = constant %284 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %286 = cmpi sgt, %278#1, %285 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %287:3 = fork [3] %286 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %287#2, %278#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %288 = buffer %287#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %288, %283 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %289 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <>
    %290 = buffer %289, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <>
    %291 = buffer %287#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i1>
    %292 = buffer %291, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %292, %290 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %293 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %293, %0#1 : <i32>, <>
  }
}

