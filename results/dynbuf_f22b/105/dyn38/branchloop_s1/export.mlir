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
    %7 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer118"} : <i1>
    %8 = extui %7 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %10 = mux %16#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %15 = mux %16#1 [%9, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %20 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %21 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %23 = cmpi eq, %22, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25 = buffer %12#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %24#0, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %26 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %24#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %28 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_8, %falseResult_9 = cond_br %24#2, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %29:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %30 = trunci %29#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %34 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i2>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i2>
    %36 = andi %35, %33 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %37 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %38 = cmpi eq, %36, %37 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %40:3 = fork [3] %39 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %41 = buffer %29#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %40#0, %42 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %43 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %45 = buffer %40#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %45, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %46 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <>
    %48 = buffer %40#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %48, %47 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %49 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %50 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %52 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i32>
    %53 = mux %51 [%49, %52] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %55 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %56 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i32>
    %57 = mux %55 [%54, %56] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %60:8 = fork [8] %59 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_16, %index_17 = control_merge [%trueResult_14, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %61:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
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
    %77 = shrsi %53, %76 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %78:3 = fork [3] %77 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %79 = buffer %78#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %81 = trunci %80 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_7"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_7", value = 1 : i32} : <>, <i32>
    %84 = addi %60#7, %83 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %87 = andi %81, %86 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %90 = cmpi eq, %87, %89 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %91:3 = fork [3] %90 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_6"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_6", value = 1 : i32} : <>, <i32>
    %94 = buffer %78#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %96 = shrsi %95, %93 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %97:3 = fork [3] %96 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %98 = trunci %97#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %99 = addi %60#6, %64 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %100 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %101 = constant %100 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %102 = andi %98, %101 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %103 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %104 = constant %103 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %105 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i2>
    %106 = cmpi eq, %105, %104 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %107 = buffer %78#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %108 = select %91#0[%97#2, %107] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %109 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %110 = buffer %91#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i1>
    %111 = select %110[%99, %109] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %112 = buffer %91#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i1>
    %113 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i1>
    %114 = andi %112, %113 {handshake.bb = 3 : ui32, handshake.name = "andi10"} : <i1>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i1>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i1>
    %117:3 = fork [3] %116 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %118 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_5"} : <>
    %119 = constant %118 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_5", value = 1 : i32} : <>, <i32>
    %120 = shrsi %97#1, %119 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %123:3 = fork [3] %122 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %124 = trunci %123#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %125 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %126 = constant %125 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %127 = addi %60#5, %126 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %128 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %129 = constant %128 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %130 = andi %124, %129 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %131 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %132 = constant %131 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %133 = cmpi eq, %130, %132 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %134 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %136 = buffer %123#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %137 = select %117#2[%136, %135] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %138 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %140 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %142 = select %117#1[%141, %139] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %143 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i1>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i1>
    %145 = andi %117#0, %144 {handshake.bb = 3 : ui32, handshake.name = "andi11"} : <i1>
    %146:3 = fork [3] %145 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %147 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %148 = constant %147 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %149 = shrsi %123#1, %148 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %150:3 = fork [3] %149 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %151 = trunci %150#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %152 = addi %60#4, %66 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %153 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %154 = constant %153 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %155 = andi %151, %154 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %156 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs10_0"} : <>
    %157 = constant %156 {handshake.bb = 3 : ui32, handshake.name = "constant_cs10_0", value = -1 : i2} : <>, <i2>
    %158 = cmpi eq, %155, %157 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %159 = buffer %137, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %160 = select %146#2[%150#2, %159] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %161 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %162 = select %146#1[%161, %142] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %163 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i1>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i1>
    %165 = andi %146#0, %164 {handshake.bb = 3 : ui32, handshake.name = "andi12"} : <i1>
    %166:3 = fork [3] %165 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %167 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %168 = constant %167 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %169 = shrsi %150#1, %168 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %170:3 = fork [3] %169 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %171 = trunci %170#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %172 = addi %60#3, %68 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %173 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs11_0"} : <>
    %174 = constant %173 {handshake.bb = 3 : ui32, handshake.name = "constant_cs11_0", value = -1 : i2} : <>, <i2>
    %175 = andi %171, %174 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i2>
    %176 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs12_0"} : <>
    %177 = constant %176 {handshake.bb = 3 : ui32, handshake.name = "constant_cs12_0", value = -1 : i2} : <>, <i2>
    %178 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i2>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i2>
    %180 = cmpi eq, %179, %177 {handshake.bb = 3 : ui32, handshake.name = "cmpi7"} : <i2>
    %181 = select %166#2[%170#2, %160] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %182 = select %166#1[%172, %162] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %183 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i1>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i1>
    %185 = andi %166#0, %184 {handshake.bb = 3 : ui32, handshake.name = "andi13"} : <i1>
    %186:3 = fork [3] %185 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %187 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %188 = constant %187 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %189 = shrsi %170#1, %188 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %192:3 = fork [3] %191 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %193 = trunci %192#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i2>
    %194 = addi %60#2, %70 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %195 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs13_0"} : <>
    %196 = constant %195 {handshake.bb = 3 : ui32, handshake.name = "constant_cs13_0", value = -1 : i2} : <>, <i2>
    %197 = andi %193, %196 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i2>
    %198 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs14_0"} : <>
    %199 = constant %198 {handshake.bb = 3 : ui32, handshake.name = "constant_cs14_0", value = -1 : i2} : <>, <i2>
    %200 = cmpi eq, %197, %199 {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i2>
    %201 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %203 = buffer %186#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i1>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i1>
    %205 = select %204[%192#2, %202] {handshake.bb = 3 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %206 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %208 = buffer %186#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i1>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i1>
    %210 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %211 = select %209[%210, %207] {handshake.bb = 3 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %212 = buffer %186#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i1>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i1>
    %214 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i1>
    %216 = andi %213, %215 {handshake.bb = 3 : ui32, handshake.name = "andi14"} : <i1>
    %217:3 = fork [3] %216 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %218 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %219 = constant %218 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %220 = shrsi %192#1, %219 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %221:3 = fork [3] %220 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %222 = trunci %221#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %223 = addi %60#1, %72 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %224 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs15_0"} : <>
    %225 = constant %224 {handshake.bb = 3 : ui32, handshake.name = "constant_cs15_0", value = -1 : i2} : <>, <i2>
    %226 = andi %222, %225 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i2>
    %227 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs16_0"} : <>
    %228 = constant %227 {handshake.bb = 3 : ui32, handshake.name = "constant_cs16_0", value = -1 : i2} : <>, <i2>
    %229 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i2>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i2>
    %231 = cmpi eq, %230, %228 {handshake.bb = 3 : ui32, handshake.name = "cmpi9"} : <i2>
    %232 = select %217#2[%221#2, %205] {handshake.bb = 3 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %233 = select %217#1[%223, %211] {handshake.bb = 3 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %234 = andi %217#0, %231 {handshake.bb = 3 : ui32, handshake.name = "andi15"} : <i1>
    %235:3 = fork [3] %234 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i1>
    %236 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %237 = constant %236 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %238 = buffer %221#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %240 = shrsi %239, %237 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %241:2 = fork [2] %240 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %242 = trunci %241#0 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i32> to <i2>
    %243 = addi %60#0, %74 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %244 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs17_0"} : <>
    %245 = constant %244 {handshake.bb = 3 : ui32, handshake.name = "constant_cs17_0", value = -1 : i2} : <>, <i2>
    %246 = andi %242, %245 {handshake.bb = 3 : ui32, handshake.name = "andi9"} : <i2>
    %247 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant36", value = -1 : i2} : <>, <i2>
    %248 = cmpi eq, %246, %247 {handshake.bb = 3 : ui32, handshake.name = "cmpi10"} : <i2>
    %249 = select %235#2[%241#1, %232] {handshake.bb = 3 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %250 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i32>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i32>
    %252 = buffer %235#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i1>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i1>
    %254 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i32>
    %255 = select %253[%254, %251] {handshake.bb = 3 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %256 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i1>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i1>
    %258 = andi %235#0, %257 {handshake.bb = 3 : ui32, handshake.name = "andi16"} : <i1>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i1>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i1>
    %261:3 = fork [3] %260 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %262 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i32>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %261#2, %263 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %261#1, %255 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %264 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <>
    %trueResult_22, %falseResult_23 = cond_br %261#0, %265 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %266 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer114"} : <i32>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer115"} : <i32>
    %268 = mux %275#0 [%falseResult_13, %267] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %269 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i32>
    %271 = buffer %275#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i1>
    %272 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer113"} : <i32>
    %273 = mux %271 [%270, %272] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %274 = buffer %index_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i1>
    %275:2 = fork [2] %274 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i1>
    %276 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %277 = constant %276 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %278 = addi %273, %277 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i32>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i32>
    %281 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer7"} : <i32>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer8"} : <i32>
    %283 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %284 = constant %283 {handshake.bb = 5 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %285 = shrsi %282, %284 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %286 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer9"} : <i32>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer10"} : <i32>
    %288 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer11"} : <>
    %289 = buffer %298#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i1>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i1>
    %291 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i32>
    %292 = mux %290 [%291, %287] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %293 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <i32>
    %294 = buffer %298#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i1>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i1>
    %296 = mux %295 [%280, %293] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %297:2 = fork [2] %296 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %288]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %298:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %299 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_1"} : <>
    %300 = constant %299 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %301 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %303 = addi %302, %300 {handshake.bb = 6 : ui32, handshake.name = "addi9"} : <i32>
    %304 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs18_0"} : <>
    %305 = constant %304 {handshake.bb = 6 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %306 = buffer %297#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i32>
    %307 = cmpi sgt, %306, %305 {handshake.bb = 6 : ui32, handshake.name = "cmpi11"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i1>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i1>
    %310:3 = fork [3] %309 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %311 = buffer %297#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %310#2, %311 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %310#1, %303 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %312 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <>
    %313 = buffer %312, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_32, %falseResult_33 = cond_br %310#0, %313 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %314 = buffer %index_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer119"} : <i1>
    %315 = mux %314 [%8, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %315, %0#1 : <i32>, <>
  }
}

