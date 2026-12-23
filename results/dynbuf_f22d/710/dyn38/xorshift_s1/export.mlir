module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %6 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %16 = addi %7#2, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %18 = cmpi ult, %16, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %23:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i2>
    %24 = extui %23#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %25:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %26 = subi %falseResult_13, %24 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %27 = constant %25#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %28 = extui %27 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %29 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i1>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i1>
    %31 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %33 = mux %30 [%28, %32] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %42#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %37 = mux %42#0 [%23#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %38 = mux %42#3 [%26, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%25#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %42:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %47:4 = fork [4] %46 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %50:4 = fork [4] %49 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %53:4 = fork [4] %52 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %54 = shli %36#1, %53#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %55 = xori %36#0, %54 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = shrui %57#1, %50#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %59 = xori %57#0, %58 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %61 = buffer %60#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %62 = shli %61, %47#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %63 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %64 = xori %63, %62 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %66 = buffer %53#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %67 = shli %65#1, %66 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %68 = xori %65#0, %67 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %71 = buffer %50#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %72 = shrui %70#1, %71 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %74 = xori %70#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %76 = shli %75#1, %47#2 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %77 = xori %75#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %79 = buffer %53#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %80 = shli %78#1, %79 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %81 = xori %78#0, %80 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %83 = buffer %50#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %84 = buffer %82#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %85 = shrui %84, %83 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %86 = buffer %82#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %87 = xori %86, %85 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %88:2 = fork [2] %87 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %89 = shli %88#1, %47#1 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %90 = buffer %88#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %91 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %93 = xori %90, %92 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %94:2 = fork [2] %93 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %95 = buffer %53#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %96 = shli %94#1, %95 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %98 = xori %94#0, %97 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %100 = buffer %50#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %101 = shrui %99#1, %100 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %102 = xori %99#0, %101 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %103:2 = fork [2] %102 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %104 = buffer %47#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %105 = shli %103#1, %104 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %106 = xori %103#0, %105 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %107 = addi %33, %44 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %109 = buffer %108#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %110 = cmpi ne, %109, %41#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %111:5 = fork [5] %110 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %111#4, %108#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %111#3, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %112:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %113 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i2>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %111#0, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %111#2, %41#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %115 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_22, %falseResult_23 = cond_br %111#1, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %117 = mux %122#1 [%22, %112#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %118 = mux %122#2 [%trueResult_6, %112#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %119 = mux %122#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i2>, <i2>] to <i2>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i2>
    %121:2 = fork [2] %120 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i2>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %122:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %123:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %124 = constant %123#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %125 = cmpi ne, %121#1, %124 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i1>
    %127:5 = fork [5] %126 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %127#1, %118 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %128 = constant %123#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %127#4, %128 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %129 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %127#0, %121#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    sink %falseResult_31 {handshake.name = "sink9"} : <i2>
    %trueResult_32, %falseResult_33 = cond_br %127#2, %123#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %127#3, %117 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %130 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i32>
    %132 = mux %144#1 [%trueResult_26, %131] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %133:2 = fork [2] %132 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %134 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i32>
    %136 = mux %144#2 [%129, %135] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %137 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i2>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i2>
    %139 = mux %144#0 [%trueResult_30, %138] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i2>, <i2>] to <i2>
    %140:2 = fork [2] %139 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i2>
    %141 = extui %140#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %142 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <>
    %result_36, %index_37 = control_merge [%trueResult_32, %143]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %144:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %145 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %146 = constant %145 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %147 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %148 = constant %147 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %149 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %150 = constant %149 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %151 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %152 = constant %151 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %153 = shli %133#1, %152 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i32>
    %154 = xori %133#0, %153 {handshake.bb = 5 : ui32, handshake.name = "xori12"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i32>
    %156 = shrui %155#1, %150 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %157 = xori %155#0, %156 {handshake.bb = 5 : ui32, handshake.name = "xori13"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i32>
    %159 = shli %158#1, %148 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i32>
    %160 = xori %158#0, %159 {handshake.bb = 5 : ui32, handshake.name = "xori14"} : <i32>
    %161 = addi %136, %146 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %162:2 = fork [2] %161 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %163 = cmpi ne, %162#1, %141 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %164:4 = fork [4] %163 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %164#3, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %164#2, %162#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %164#0, %140#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink12"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %164#1, %result_36 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %165 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %165, %0#0 : <i32>, <>
  }
}

