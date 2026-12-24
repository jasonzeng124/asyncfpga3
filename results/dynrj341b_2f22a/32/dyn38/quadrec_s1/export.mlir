module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %6:6 = fork [6] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#5, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %6#2, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -368449945 : i30} : <>, <i30>
    %trueResult_6, %falseResult_7 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i30>
    sink %trueResult_6 {handshake.name = "sink2"} : <i30>
    %8 = extsi %falseResult_7 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i30> to <i31>
    %9 = extui %8 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %10 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -59837582 : i27} : <>, <i27>
    %trueResult_8, %falseResult_9 = cond_br %6#1, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i27>
    sink %trueResult_8 {handshake.name = "sink3"} : <i27>
    %11 = extsi %falseResult_9 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %12 = extui %11 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %13 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i32>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %16 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i3} : <>, <i3>
    %17:5 = fork [5] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %18 = constant %17#4 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -1150833019 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %21 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %24 = addi %14#2, %23 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %25 = andi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %26 = cmpi ult, %24, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %27:8 = fork [8] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %28 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %27#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %29 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %32 = constant %17#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %27#2, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %33 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %34 = extui %33 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %trueResult_14, %falseResult_15 = cond_br %27#7, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %35 = constant %17#2 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %27#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %36 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %37 = extui %36 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %27#6, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %27#0, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_22, %falseResult_23 = cond_br %27#5, %17#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %27#4, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %38:2 = fork [2] %falseResult_21 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %39 = extui %38#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %40:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %41 = constant %40#4 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1150833019 : i32} : <>, <i32>
    %42 = subi %falseResult_25, %39 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %43 = constant %40#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %45 = constant %40#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %46 = extsi %45 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %48 = constant %40#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %49 = extsi %48 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %51 = mux %65#1 [%44, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %trueResult_28, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %53 = mux %65#2 [%47, %52] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %54:4 = fork [4] %53 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %55 = mux %65#3 [%falseResult_15, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %trueResult_32, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %57 = mux %65#4 [%50, %56] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %59 = mux %65#5 [%41, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %60:3 = fork [3] %59 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %61 = mux %65#0 [%38#0, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %62 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %63 = mux %65#6 [%42, %62] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%40#3, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %65:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 8 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 3 : i32} : <>, <i32>
    %70:8 = fork [8] %69 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %71 = xori %58#1, %60#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %72 = addi %55, %71 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %73 = shrui %54#3, %70#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %74 = addi %72, %73 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %75:4 = fork [4] %74 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %76 = buffer %54#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %77 = xori %60#1, %76 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %78 = addi %58#0, %77 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %79 = buffer %75#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %80 = shrui %79, %70#6 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %81 = addi %78, %80 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %82:4 = fork [4] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %83 = xori %54#1, %75#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %84 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %85 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %86 = addi %84, %85 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %87 = buffer %70#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %88 = buffer %82#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %89 = shrui %88, %87 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %90 = addi %86, %89 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %92:4 = fork [4] %91 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %93 = buffer %75#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %94 = buffer %82#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %95 = xori %93, %94 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %96 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %97 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %98 = addi %96, %97 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %99 = buffer %70#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %100 = shrui %92#3, %99 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %101 = addi %98, %100 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %102:4 = fork [4] %101 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %103 = buffer %82#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %105 = xori %104, %92#2 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %106 = buffer %75#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %108 = addi %107, %105 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %109 = buffer %70#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %110 = shrui %102#3, %109 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %111 = addi %108, %110 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %113:4 = fork [4] %112 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %114 = xori %92#1, %102#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %115 = buffer %82#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %116 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %117 = addi %115, %116 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %118 = buffer %70#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %119 = shrui %113#3, %118 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %120 = addi %117, %119 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %122 = xori %102#1, %113#2 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %123 = addi %92#0, %122 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %124 = buffer %70#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %125 = shrui %121#2, %124 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %126 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %127 = addi %126, %125 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %131 = xori %113#1, %121#1 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %132 = buffer %102#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %133 = addi %132, %131 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %134 = buffer %70#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %135 = shrui %130#1, %134 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %136 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %138 = addi %137, %135 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %139 = addi %51, %67 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %141 = cmpi ne, %140#1, %64#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %144:8 = fork [8] %143 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %145 = buffer %140#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %144#7, %146 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %144#6, %138 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %147:2 = fork [2] %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %148 = buffer %113#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %144#5, %148 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %149:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %150 = buffer %121#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %144#4, %150 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %151:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %144#3, %130#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %152:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %153 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i3>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %144#0, %154 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i3>
    %155 = buffer %64#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %144#2, %155 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %156 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_40, %falseResult_41 = cond_br %144#1, %157 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %158 = mux %169#1 [%31#0, %152#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %159 = mux %169#2 [%31#1, %149#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %160 = mux %169#3 [%31#2, %151#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %161 = mux %169#4 [%31#3, %147#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %162 = mux %169#5 [%34, %147#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %163 = mux %169#6 [%trueResult_14, %149#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = mux %169#7 [%37, %151#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %165 = mux %169#8 [%trueResult_18, %152#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %166 = mux %169#0 [%trueResult_20, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %167:2 = fork [2] %166 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i3>
    %result_42, %index_43 = control_merge [%trueResult_22, %falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %168 = buffer %index_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i1>
    %169:9 = fork [9] %168 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %170:3 = fork [3] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %171 = constant %170#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i3} : <>, <i3>
    %172 = cmpi ne, %167#1, %171 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i1>
    %175:11 = fork [11] %174 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %175#1, %162 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %175#2, %163 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %175#3, %164 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %175#4, %165 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %176 = constant %170#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %175#10, %176 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %177 = extui %trueResult_52 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %175#0, %167#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_55 {handshake.name = "sink18"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %175#5, %170#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %175#6, %158 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %175#7, %160 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %175#8, %159 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %175#9, %161 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %178 = buffer %trueResult_68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %180 = mux %201#1 [%trueResult_44, %179] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %181:2 = fork [2] %180 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %182 = buffer %trueResult_70, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %183 = mux %201#2 [%trueResult_46, %182] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %184 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %185 = mux %201#3 [%trueResult_48, %184] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %186:2 = fork [2] %185 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %187 = buffer %trueResult_74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i32>
    %189 = mux %201#4 [%trueResult_50, %188] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %190:2 = fork [2] %189 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i32>
    %191 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i32>
    %193 = mux %201#5 [%177, %192] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i3>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i3>
    %196 = mux %201#0 [%trueResult_54, %195] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i3>, <i3>] to <i3>
    %197:2 = fork [2] %196 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i3>
    %198 = extui %197#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %199 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <>
    %result_66, %index_67 = control_merge [%trueResult_56, %200]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %201:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %202 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %203 = constant %202 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %204 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %205 = constant %204 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 3 : i32} : <>, <i32>
    %206 = xori %186#1, %190#1 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i32>
    %207 = addi %183, %206 {handshake.bb = 5 : ui32, handshake.name = "addi18"} : <i32>
    %208 = shrui %181#1, %205 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %209 = addi %207, %208 {handshake.bb = 5 : ui32, handshake.name = "addi19"} : <i32>
    %210 = addi %193, %203 {handshake.bb = 5 : ui32, handshake.name = "addi20"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %212 = cmpi ne, %211#1, %198 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %213:7 = fork [7] %212 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %213#6, %209 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %213#5, %186#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %213#4, %190#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %213#3, %181#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %213#2, %211#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %trueResult_78, %falseResult_79 = cond_br %213#0, %197#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i3>
    sink %falseResult_79 {handshake.name = "sink24"} : <i3>
    %trueResult_80, %falseResult_81 = cond_br %213#1, %result_66 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %214 = mux %219#0 [%falseResult_5, %falseResult_59, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %215 = mux %219#1 [%9, %falseResult_61, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %216 = mux %219#2 [%falseResult, %falseResult_63, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %217 = mux %219#3 [%12, %falseResult_65, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %218 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i2>
    %219:4 = fork [4] %218 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %220 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %221 = constant %220 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 2 : i32} : <>, <i32>
    %222 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %223 = constant %222 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %224 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %225 = constant %224 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 3 : i32} : <>, <i32>
    %226 = shli %215, %223 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %227 = shli %214, %221 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %228 = xori %226, %227 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %229 = shli %217, %225 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %230 = xori %228, %229 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %231 = xori %230, %216 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %231, %0#2 : <i32>, <>
  }
}

