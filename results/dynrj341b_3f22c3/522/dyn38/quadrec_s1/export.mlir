module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer52"} : <i1>
    %7:6 = fork [6] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#5, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %7#2, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -368449945 : i30} : <>, <i30>
    %trueResult_6, %falseResult_7 = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i30>
    sink %trueResult_6 {handshake.name = "sink2"} : <i30>
    %9 = extsi %falseResult_7 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i30> to <i31>
    %10 = extui %9 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %11 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -59837582 : i27} : <>, <i27>
    %trueResult_8, %falseResult_9 = cond_br %7#1, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i27>
    sink %trueResult_8 {handshake.name = "sink3"} : <i27>
    %12 = extsi %falseResult_9 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %13 = extui %12 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %14 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %17 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %18 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <>
    %19:5 = fork [5] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %20 = constant %19#4 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1150833019 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %23 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %26 = addi %15#2, %25 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %27 = andi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %28 = cmpi ult, %26, %23 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %31:8 = fork [8] %30 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %32 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %31#1, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %33 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %37 = constant %19#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %31#2, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %38 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %39 = extui %38 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %trueResult_14, %falseResult_15 = cond_br %31#7, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %40 = constant %19#2 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %31#3, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %41 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %42 = extui %41 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %31#6, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %43 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i2>
    %trueResult_20, %falseResult_21 = cond_br %31#0, %43 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i2>
    %trueResult_22, %falseResult_23 = cond_br %31#5, %19#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %31#4, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %44:2 = fork [2] %falseResult_21 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %45 = extui %44#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %46:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %47 = constant %46#4 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -1150833019 : i32} : <>, <i32>
    %48 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i32>
    %49 = subi %48, %45 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %50 = constant %46#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %51 = extui %50 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %52 = constant %46#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %53 = extsi %52 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %54 = extui %53 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %55 = constant %46#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %56 = extsi %55 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %57 = extui %56 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %58 = mux %77#1 [%51, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %77#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i1>
    %60 = mux %59 [%54, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %62:4 = fork [4] %61 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %63 = mux %77#3 [%falseResult_15, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = mux %77#4 [%57, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %68 = mux %77#5 [%47, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %71:3 = fork [3] %70 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %72 = mux %77#0 [%44#0, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i2>, <i2>] to <i2>
    %73 = mux %77#6 [%49, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%46#3, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %77:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %82:4 = fork [4] %81 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %83 = xori %67#1, %71#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %84 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %86 = addi %85, %83 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %87 = shrui %62#3, %82#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %88 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %89 = addi %88, %87 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %90:4 = fork [4] %89 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %91 = xori %71#1, %62#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %92 = addi %67#0, %91 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %93 = shrui %90#3, %82#2 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %95 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %97 = addi %94, %96 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %100 = xori %62#1, %90#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %101 = buffer %71#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %102 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %104 = addi %101, %103 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %105 = buffer %82#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %106 = buffer %99#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %107 = shrui %106, %105 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %108 = addi %104, %107 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %110 = buffer %90#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %111 = xori %110, %99#1 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %112 = buffer %62#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %113 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %114 = addi %112, %113 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %115 = buffer %82#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %116 = shrui %109#1, %115 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %118 = addi %114, %117 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %119 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %120 = addi %119, %79 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %124 = cmpi ne, %123#1, %76#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %125:8 = fork [8] %124 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %125#7, %123#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %126 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %128 = buffer %125#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %128, %127 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %129:2 = fork [2] %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %130 = buffer %90#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %125#5, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %131:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %125#4, %99#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %132:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %125#3, %109#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %133:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %134 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i2>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %125#0, %135 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    %trueResult_38, %falseResult_39 = cond_br %125#2, %76#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %136 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_40, %falseResult_41 = cond_br %125#1, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %138 = mux %151#1 [%36#0, %133#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = mux %151#2 [%36#1, %131#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %140 = mux %151#3 [%36#2, %132#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %141 = mux %151#4 [%36#3, %129#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %142 = mux %151#5 [%39, %129#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %143 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i32>
    %144 = mux %151#6 [%143, %131#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = mux %151#7 [%42, %132#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = mux %151#8 [%trueResult_18, %133#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = mux %151#0 [%trueResult_20, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %148:2 = fork [2] %147 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i2>
    %149 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <>
    %result_42, %index_43 = control_merge [%149, %falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %150 = buffer %index_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i1>
    %151:9 = fork [9] %150 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %152 = buffer %result_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <>
    %153:3 = fork [3] %152 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <>
    %154 = constant %153#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i2} : <>, <i2>
    %155 = cmpi ne, %148#1, %154 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer65"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer66"} : <i1>
    %158:11 = fork [11] %157 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %158#1, %142 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %158#2, %144 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %158#3, %145 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %158#4, %146 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %159 = constant %153#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %158#10, %159 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %160 = extui %trueResult_52 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %158#0, %148#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_55 {handshake.name = "sink18"} : <i2>
    %trueResult_56, %falseResult_57 = cond_br %158#5, %153#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %158#6, %138 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %158#7, %140 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %158#8, %139 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %158#9, %141 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %161 = mux %178#1 [%trueResult_44, %trueResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %164:2 = fork [2] %163 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %165 = mux %178#2 [%trueResult_46, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %166 = mux %178#3 [%trueResult_48, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %169:2 = fork [2] %168 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %170 = mux %178#4 [%trueResult_50, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %173:2 = fork [2] %172 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i32>
    %174 = mux %178#5 [%160, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %175 = mux %178#0 [%trueResult_54, %trueResult_78] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i2>, <i2>] to <i2>
    %176:2 = fork [2] %175 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i2>
    %177 = extui %176#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i2> to <i32>
    %result_66, %index_67 = control_merge [%trueResult_56, %trueResult_80]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %178:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %179 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %180 = constant %179 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %181 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %182 = constant %181 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 3 : i32} : <>, <i32>
    %183 = xori %169#1, %173#1 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %184 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %186 = addi %185, %183 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %187 = shrui %164#1, %182 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %188 = addi %186, %187 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %189 = addi %174, %180 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %191:2 = fork [2] %190 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %192 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %193 = cmpi ne, %191#1, %192 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i1>
    %195:7 = fork [7] %194 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %195#6, %188 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %195#5, %169#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %195#4, %173#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %195#3, %164#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %196 = buffer %191#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %195#2, %196 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %197 = buffer %176#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i2>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i2>
    %trueResult_78, %falseResult_79 = cond_br %195#0, %198 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i2>
    sink %falseResult_79 {handshake.name = "sink24"} : <i2>
    %199 = buffer %result_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <>
    %trueResult_80, %falseResult_81 = cond_br %195#1, %200 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %201 = mux %206#0 [%falseResult_5, %falseResult_59, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %202 = mux %206#1 [%10, %falseResult_61, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %203 = mux %206#2 [%falseResult, %falseResult_63, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %204 = mux %206#3 [%13, %falseResult_65, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %205 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i2>
    %206:4 = fork [4] %205 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %207 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %208 = constant %207 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %209 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %210 = constant %209 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %211 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %212 = constant %211 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 3 : i32} : <>, <i32>
    %213 = shli %202, %210 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %214 = shli %201, %208 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %215 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer68"} : <i32>
    %216 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <i32>
    %217 = xori %215, %216 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i32>
    %218 = shli %204, %212 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %219 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i32>
    %220 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i32>
    %221 = xori %219, %220 {handshake.bb = 6 : ui32, handshake.name = "xori6"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %223 = xori %222, %203 {handshake.bb = 6 : ui32, handshake.name = "xori7"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %223, %0#2 : <i32>, <>
  }
}

