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
    %7 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer131"} : <i1>
    %8 = extui %7 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %10 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %11 = mux %22#0 [%trueResult, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %16 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %17 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %19 = mux %22#1 [%9, %18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <>
    %result, %index = control_merge [%trueResult_2, %21]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = andi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %26 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %27 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %28 = cmpi eq, %27, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %32 = buffer %14#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %31#0, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %33 = buffer %19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %34 = buffer %31#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %34, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %35 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %36 = buffer %31#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %36, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %37 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %40 = buffer %39#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %42 = trunci %41 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %43 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %45 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = -1 : i2} : <>, <i2>
    %50 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i2>
    %51 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i2>
    %52 = andi %50, %51 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %53 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %54 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i2>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i2>
    %56 = cmpi eq, %55, %53 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i1>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %59:3 = fork [3] %58 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %60 = buffer %39#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %62 = buffer %59#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %62, %61 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %63 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %59#1, %64 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %65 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <>
    %67 = buffer %59#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %67, %66 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %68 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i1>
    %69 = mux %68 [%trueResult_10, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = buffer %trueResult_12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %71 = buffer %77#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i1>
    %72 = mux %71 [%70, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %75:4 = fork [4] %74 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %76 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <>
    %result_16, %index_17 = control_merge [%76, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %77:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_4"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_4", value = 1 : i32} : <>, <i32>
    %85 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %87 = shrsi %86, %84 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %90:3 = fork [3] %89 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %91 = trunci %90#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_3"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_3", value = 1 : i32} : <>, <i32>
    %94 = addi %75#3, %93 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs3_0"} : <>
    %96 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant_cs3_0", value = -1 : i2} : <>, <i2>
    %97 = andi %91, %96 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %98 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs4_0"} : <>
    %99 = constant %98 {handshake.bb = 3 : ui32, handshake.name = "constant_cs4_0", value = -1 : i2} : <>, <i2>
    %100 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i2>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i2>
    %102 = cmpi eq, %101, %99 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i1>
    %105:3 = fork [3] %104 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %106 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_2"} : <>
    %107 = constant %106 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_2", value = 1 : i32} : <>, <i32>
    %108 = shrsi %90#2, %107 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %111:3 = fork [3] %110 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %112 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %114 = trunci %113 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %115 = addi %75#2, %80 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %116 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs5_0"} : <>
    %117 = constant %116 {handshake.bb = 3 : ui32, handshake.name = "constant_cs5_0", value = -1 : i2} : <>, <i2>
    %118 = andi %114, %117 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %119 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs6_0"} : <>
    %120 = constant %119 {handshake.bb = 3 : ui32, handshake.name = "constant_cs6_0", value = -1 : i2} : <>, <i2>
    %121 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i2>
    %122 = cmpi eq, %121, %120 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %123 = buffer %90#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %124 = buffer %105#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i1>
    %125 = buffer %111#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %126 = select %124[%125, %123] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %127 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %128 = buffer %127, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %129 = buffer %105#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i1>
    %130 = select %129[%115, %128] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %131 = andi %105#2, %122 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i1>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i1>
    %134:3 = fork [3] %133 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %135 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %136 = constant %135 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 1 : i32} : <>, <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i32>
    %138 = shrsi %111#1, %137 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %139:3 = fork [3] %138 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %140 = trunci %139#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %141 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs1_0"} : <>
    %142 = constant %141 {handshake.bb = 3 : ui32, handshake.name = "constant_cs1_0", value = 3 : i32} : <>, <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i32>
    %144 = addi %75#1, %143 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %145 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs7_0"} : <>
    %146 = constant %145 {handshake.bb = 3 : ui32, handshake.name = "constant_cs7_0", value = -1 : i2} : <>, <i2>
    %147 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i2>
    %148 = andi %147, %146 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i2>
    %149 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs8_0"} : <>
    %150 = constant %149 {handshake.bb = 3 : ui32, handshake.name = "constant_cs8_0", value = -1 : i2} : <>, <i2>
    %151 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i2>
    %152 = cmpi eq, %151, %150 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i2>
    %153 = select %134#2[%139#2, %126] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %154 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i32>
    %155 = buffer %134#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i1>
    %156 = select %155[%144, %154] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %157 = buffer %134#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i1>
    %158 = andi %157, %152 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i1>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer115"} : <i1>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i1>
    %161:3 = fork [3] %160 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %162 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %163 = constant %162 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 1 : i32} : <>, <i32>
    %164 = buffer %139#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i32>
    %166 = shrsi %165, %163 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %167:2 = fork [2] %166 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %168 = trunci %167#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %169 = addi %75#0, %82 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %170 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs9_0"} : <>
    %171 = constant %170 {handshake.bb = 3 : ui32, handshake.name = "constant_cs9_0", value = -1 : i2} : <>, <i2>
    %172 = andi %168, %171 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i2>
    %173 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -1 : i2} : <>, <i2>
    %174 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <i2>
    %175 = cmpi eq, %174, %173 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i2>
    %176 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i32>
    %177 = select %161#2[%167#1, %176] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %178 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer113"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i32>
    %180 = buffer %161#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i1>
    %181 = select %180[%169, %179] {handshake.bb = 3 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %182 = buffer %161#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i1>
    %183 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i1>
    %184 = andi %182, %183 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i1>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer125"} : <i1>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer126"} : <i1>
    %187:3 = fork [3] %186 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %188 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i32>
    %190 = buffer %187#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer128"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %190, %189 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %191 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer123"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer124"} : <i32>
    %193 = buffer %187#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer127"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %193, %192 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %194 = buffer %result_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <>
    %trueResult_22, %falseResult_23 = cond_br %187#0, %195 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %196 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i32>
    %197 = buffer %207#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer65"} : <i1>
    %198 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer129"} : <i32>
    %199 = mux %197 [%196, %198] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = buffer %207#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer66"} : <i1>
    %201 = mux %200 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %202 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <>
    %204 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer130"} : <>
    %result_24, %index_25 = control_merge [%203, %204]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %205 = buffer %index_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i1>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i1>
    %207:2 = fork [2] %206 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i1>
    %208 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %209 = constant %208 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %210 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i32>
    %211 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer67"} : <i32>
    %212 = addi %210, %211 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer68"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer69"} : <i32>
    %215 = buffer %result_24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <>
    %216 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer10"} : <i32>
    %217 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer11"} : <>
    %218 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %219 = constant %218 {handshake.bb = 5 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %220 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i32>
    %221 = shrsi %220, %219 {handshake.bb = 5 : ui32, handshake.name = "shrsi4"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <i32>
    %224 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <>
    %225 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i32>
    %227 = buffer %241#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i1>
    %228 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i32>
    %229 = mux %227 [%228, %226] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %230 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %232 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %234 = mux %241#1 [%233, %231] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i32>
    %238 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <>
    %239 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <>
    %result_26, %index_27 = control_merge [%239, %238]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %240 = buffer %index_27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i1>
    %241:2 = fork [2] %240 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <i1>
    %242 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_1"} : <>
    %243 = constant %242 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_1", value = 1 : i32} : <>, <i32>
    %244 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %245 = addi %244, %243 {handshake.bb = 6 : ui32, handshake.name = "addi5"} : <i32>
    %246 = source {handshake.bb = 6 : ui32, handshake.name = "source_cs10_0"} : <>
    %247 = constant %246 {handshake.bb = 6 : ui32, handshake.name = "constant_cs10_0", value = 1 : i32} : <>, <i32>
    %248 = buffer %237#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %249 = cmpi sgt, %248, %247 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i32>
    %250:3 = fork [3] %249 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %250#2, %237#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %251 = buffer %245, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %250#1, %252 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %253 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <>
    %254 = buffer %250#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %254, %253 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %255 = buffer %index_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer132"} : <i1>
    %256 = mux %255 [%8, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %256, %0#1 : <i32>, <>
  }
}

