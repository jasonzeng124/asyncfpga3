module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer108"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer109"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %9 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %11 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %12 = mux %23#0 [%trueResult, %11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %17 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %18 = buffer %23#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %19 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %21 = mux %18 [%10, %20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <>
    %result, %index = control_merge [%trueResult_2, %22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = andi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %27 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %28 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %29 = cmpi eq, %28, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %30:3 = fork [3] %29 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %30#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %30#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %31 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %trueResult_8, %falseResult_9 = cond_br %30#2, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %32 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %35 = trunci %34#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %36 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %37 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %41 = andi %35, %40 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %42 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %43 = cmpi eq, %41, %42 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %44:3 = fork [3] %43 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %45 = buffer %34#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %46 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %47, %45 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %48 = buffer %36, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %50 = buffer %44#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %51, %49 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %52 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <>
    %54 = buffer %44#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %54, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %55 = mux %66#0 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %58 = buffer %66#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %60 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i32>
    %62 = mux %59 [%57, %61] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %63:8 = fork [8] %62 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %64 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <>
    %65 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <>
    %result_16, %index_17 = control_merge [%64, %65]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %66:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 4 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 5 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 6 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_8"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_8", value = 1 : i32} : <>, <i32>
    %82 = shrsi %55, %81 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %85:3 = fork [3] %84 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %86 = trunci %85#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %89 = addi %63#7, %88 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %92 = andi %86, %91 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %93 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %94 = constant %93 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %95 = cmpi eq, %92, %94 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i1>
    %97:3 = fork [3] %96 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %98 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %99 = constant %98 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %100 = shrsi %85#2, %99 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %102:3 = fork [3] %101 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %103 = trunci %102#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %104 = buffer %63#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %105 = addi %104, %69 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %106 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %107 = constant %106 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %108 = andi %103, %107 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %109 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %110 = constant %109 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %111 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i2>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i2>
    %113 = cmpi eq, %112, %110 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %114 = buffer %97#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i1>
    %115 = select %114[%102#2, %85#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %116 = select %97#1[%105, %89] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %117 = andi %97#2, %113 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i1>
    %119:3 = fork [3] %118 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %120 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %121 = constant %120 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %122 = shrsi %102#1, %121 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %123:3 = fork [3] %122 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %124 = trunci %123#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %125 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %126 = constant %125 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %127 = addi %63#5, %126 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %129 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %130 = andi %124, %129 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %131 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %132 = constant %131 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %133 = cmpi eq, %130, %132 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %134 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %135 = select %119#2[%123#2, %134] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %136 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %138 = buffer %119#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i1>
    %139 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %140 = select %138[%139, %137] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %141 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i1>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i1>
    %143 = andi %119#0, %142 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %144:3 = fork [3] %143 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %145 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %146 = constant %145 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %147 = shrsi %123#1, %146 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %148:3 = fork [3] %147 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %149 = buffer %148#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %150 = trunci %149 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %151 = addi %63#4, %71 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %152 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %153 = constant %152 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %154 = andi %150, %153 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %155 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %156 = constant %155 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %157 = cmpi eq, %154, %156 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %158 = select %144#2[%148#2, %135] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %159 = buffer %144#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i1>
    %160 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %161 = select %159[%160, %140] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %162 = buffer %144#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i1>
    %163 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i1>
    %164 = andi %162, %163 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %165:3 = fork [3] %164 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %166 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %167 = constant %166 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %168 = shrsi %148#1, %167 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %171:3 = fork [3] %170 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %172 = trunci %171#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %173 = addi %63#3, %73 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %174 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %175 = constant %174 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %176 = andi %172, %175 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %177 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %178 = constant %177 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %179 = cmpi eq, %176, %178 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %180 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %182 = buffer %165#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i1>
    %183 = select %182[%171#2, %181] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %184 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %185 = buffer %165#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i1>
    %186 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %187 = select %185[%186, %184] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %188 = buffer %165#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i1>
    %189 = andi %188, %179 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %190:3 = fork [3] %189 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %191 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %192 = constant %191 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %193 = shrsi %171#1, %192 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %194:3 = fork [3] %193 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %195 = trunci %194#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %196 = addi %63#2, %75 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %197 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %198 = constant %197 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %199 = andi %195, %198 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %200 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %201 = constant %200 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %202 = cmpi eq, %199, %201 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %203 = select %190#2[%194#2, %183] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %204 = select %190#1[%196, %187] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %205 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i1>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i1>
    %207 = andi %190#0, %206 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i1>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i1>
    %210:3 = fork [3] %209 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %211 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %212 = constant %211 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %213 = shrsi %194#1, %212 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %214:3 = fork [3] %213 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %215 = trunci %214#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %216 = addi %63#1, %77 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %217 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %218 = constant %217 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %219 = andi %215, %218 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %220 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %221 = constant %220 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %222 = cmpi eq, %219, %221 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %223 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %225 = select %210#2[%214#2, %224] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %226 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %228 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %229 = select %210#1[%228, %227] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %230 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i1>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i1>
    %232 = andi %210#0, %231 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i1>
    %234:3 = fork [3] %233 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %235 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %236 = constant %235 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %237 = shrsi %214#1, %236 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %239 = buffer %238#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %241 = trunci %240 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %242 = buffer %63#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %243 = buffer %242, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %244 = addi %243, %79 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %245 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %246 = constant %245 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %247 = andi %241, %246 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %248 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %249 = cmpi eq, %247, %248 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %250 = select %234#2[%238#1, %225] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %251 = select %234#1[%244, %229] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %252 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i1>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i1>
    %254 = andi %234#0, %253 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %255:3 = fork [3] %254 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %256 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %258 = buffer %255#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %258, %257 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %259 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %260 = buffer %255#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i1>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %261, %259 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %262 = buffer %result_16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <>
    %trueResult_22, %falseResult_23 = cond_br %255#0, %262 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %263 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i32>
    %264 = buffer %270#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i1>
    %265 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer103"} : <i32>
    %266 = mux %264 [%263, %265] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %267 = mux %270#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %268 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <>
    %269 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer104"} : <>
    %result_24, %index_25 = control_merge [%268, %269]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %270:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %271 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %272 = constant %271 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %273 = addi %267, %272 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %275 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer5"} : <i32>
    %276 = buffer %275, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer6"} : <i32>
    %277 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer7"} : <i32>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer8"} : <i32>
    %279 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %280 = constant %279 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %281 = shrsi %276, %280 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer9"} : <i32>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer10"} : <i32>
    %284 = buffer %294#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i1>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i1>
    %286 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i32>
    %287 = mux %285 [%286, %278] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %288 = buffer %294#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i1>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i1>
    %290 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i32>
    %291 = mux %289 [%290, %283] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %292:2 = fork [2] %291 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %293 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer11"} : <>
    %result_26, %index_27 = control_merge [%result_24, %293]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %294:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %295 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %296 = constant %295 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %297 = addi %287, %296 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %298 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %299 = constant %298 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %300 = cmpi sgt, %292#1, %299 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %301:3 = fork [3] %300 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %301#2, %292#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %301#1, %297 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %302 = buffer %result_26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <>
    %303 = buffer %301#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i1>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %304, %302 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %305 = mux %index_35 [%9, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %305, %0#1 : <i32>, <>
  }
}

