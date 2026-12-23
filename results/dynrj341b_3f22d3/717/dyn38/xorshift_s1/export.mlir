module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer51"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer52"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %11 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %12 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %19 = addi %9#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %21 = cmpi ult, %19, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i1>
    %24:5 = fork [5] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %25 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %24#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %26 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %27 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %24#4, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %28 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i2>
    %trueResult_8, %falseResult_9 = cond_br %24#0, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %24#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %24#2, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %29:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i2>
    %30 = buffer %29#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i2>
    %31 = extui %30 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %32:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %33 = subi %falseResult_13, %31 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %34 = constant %32#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %35 = extui %34 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %36 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %37 = mux %49#1 [%35, %36] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %49#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %40 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i2>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i2>
    %42 = mux %49#0 [%29#0, %41] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %43 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %44 = mux %49#3 [%33, %43] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %47 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <>
    %result, %index = control_merge [%32#1, %48]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %49:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %54:4 = fork [4] %53 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %57:4 = fork [4] %56 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %60:4 = fork [4] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %61 = shli %39#1, %60#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %62 = buffer %39#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %64 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %66 = xori %63, %65 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %68 = shrui %67#1, %57#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %69 = xori %67#0, %68 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %71 = shli %70#1, %54#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %72 = buffer %70#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %73 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %74 = xori %72, %73 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %76 = buffer %60#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %77 = buffer %75#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %78 = shli %77, %76 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %79 = buffer %75#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %80 = xori %79, %78 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %82 = buffer %57#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %83 = shrui %81#1, %82 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %84 = buffer %81#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %86 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %88 = xori %85, %87 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %90 = buffer %54#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %91 = shli %89#1, %90 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %92 = xori %89#0, %91 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %94:2 = fork [2] %93 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %95 = buffer %60#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %96 = shli %94#1, %95 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %97 = xori %94#0, %96 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %99 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %100 = buffer %98#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %101 = shrui %100, %99 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %102 = buffer %98#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %103 = xori %102, %101 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %106 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %107 = shli %105#1, %106 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %108 = xori %105#0, %107 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %111 = buffer %60#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %112 = shli %110#1, %111 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %113 = xori %110#0, %112 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %116 = buffer %57#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %117 = shrui %115#1, %116 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %118 = xori %115#0, %117 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %122 = buffer %54#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %123 = shli %121#1, %122 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %124 = xori %121#0, %123 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %125 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %126 = addi %125, %51 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %128 = cmpi ne, %127#1, %46#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %129:5 = fork [5] %128 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %129#4, %127#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %130 = buffer %129#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %131, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %132:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %129#0, %42 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %129#2, %46#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %129#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %133 = mux %139#1 [%26, %132#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %134 = mux %139#2 [%trueResult_6, %132#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %135 = mux %139#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i2>, <i2>] to <i2>
    %136:2 = fork [2] %135 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i2>
    %137 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <>
    %result_24, %index_25 = control_merge [%138, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %139:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %140:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %141 = constant %140#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %142 = cmpi ne, %136#1, %141 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i1>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i1>
    %145:5 = fork [5] %144 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %145#1, %134 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %146 = constant %140#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %145#4, %146 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %147 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %145#0, %136#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    sink %falseResult_31 {handshake.name = "sink9"} : <i2>
    %trueResult_32, %falseResult_33 = cond_br %145#2, %140#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %148 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %145#3, %148 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %149 = mux %159#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %153 = mux %159#2 [%147, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = mux %159#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i2>, <i2>] to <i2>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i2>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i2>
    %157:2 = fork [2] %156 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i2>
    %158 = extui %157#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %159:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %160 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %161 = constant %160 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %162 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %163 = constant %162 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %164 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %165 = constant %164 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %166 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %167 = constant %166 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %168 = shli %152#1, %167 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i32>
    %169 = xori %152#0, %168 {handshake.bb = 5 : ui32, handshake.name = "xori12"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %171:2 = fork [2] %170 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i32>
    %172 = shrui %171#1, %165 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %173 = xori %171#0, %172 {handshake.bb = 5 : ui32, handshake.name = "xori13"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i32>
    %176:2 = fork [2] %175 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i32>
    %177 = shli %176#1, %163 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i32>
    %178 = xori %176#0, %177 {handshake.bb = 5 : ui32, handshake.name = "xori14"} : <i32>
    %179 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %180 = addi %179, %161 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %184 = cmpi ne, %183#1, %158 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %185:4 = fork [4] %184 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %185#3, %178 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %185#2, %183#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %185#0, %157#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink12"} : <i2>
    %186 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_44, %falseResult_45 = cond_br %185#1, %187 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %188 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %188, %0#0 : <i32>, <>
  }
}

