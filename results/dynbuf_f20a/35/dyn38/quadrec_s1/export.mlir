module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.076923077000000006 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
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
    %14 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %17 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i3} : <>, <i3>
    %18:5 = fork [5] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %19 = constant %18#4 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -1150833019 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %22 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %25 = addi %15#2, %24 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %26 = andi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %27 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %28 = cmpi ult, %27, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %30:8 = fork [8] %29 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %31 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %30#1, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %32 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %34 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %30#2, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %35 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %36 = extui %35 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %37 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %30#7, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %38 = constant %18#2 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %30#3, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %39 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %40 = extui %39 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %30#6, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %41 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %30#0, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_22, %falseResult_23 = cond_br %30#5, %18#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %30#4, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %42 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i3>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %44 = extui %43#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %45:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %46 = constant %45#4 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1150833019 : i32} : <>, <i32>
    %47 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %48 = subi %47, %44 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %49 = constant %45#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %51 = constant %45#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %52 = extsi %51 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %53 = extui %52 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %54 = constant %45#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %55 = extsi %54 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %56 = extui %55 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %57 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %58 = mux %75#1 [%50, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = mux %75#2 [%53, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %61:4 = fork [4] %60 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %62 = mux %75#3 [%falseResult_15, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = mux %75#4 [%56, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %66 = mux %75#5 [%46, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %66, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %69:3 = fork [3] %68 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %70 = mux %75#0 [%43#0, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %71 = mux %75#6 [%57, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%45#3, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %75:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 8 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 3 : i32} : <>, <i32>
    %80:8 = fork [8] %79 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %81 = xori %65#1, %69#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %82 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %84 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %85 = addi %83, %84 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %86 = shrui %61#3, %80#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %87 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %88 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %89 = addi %87, %88 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %91:4 = fork [4] %90 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %92 = xori %69#1, %61#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %93 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %95 = addi %93, %94 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %96 = buffer %80#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %97 = shrui %91#3, %96 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %98 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %99 = addi %98, %97 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %101:4 = fork [4] %100 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %102 = buffer %61#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %103 = xori %102, %91#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %104 = buffer %69#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %106 = addi %104, %105 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %107 = buffer %80#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %108 = buffer %101#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %109 = shrui %108, %107 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %110 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %111 = addi %110, %109 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %112:4 = fork [4] %111 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %113 = buffer %91#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %114 = xori %113, %101#2 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %115 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %116 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %117 = addi %115, %116 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %118 = buffer %80#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %119 = buffer %112#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %120 = shrui %119, %118 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %121 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %122 = addi %121, %120 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %124:4 = fork [4] %123 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %125 = buffer %101#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %126 = buffer %112#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %127 = xori %125, %126 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %128 = buffer %91#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %129 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %130 = addi %128, %129 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %131 = buffer %80#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %132 = buffer %124#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %133 = shrui %132, %131 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %134 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %135 = addi %134, %133 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %136:4 = fork [4] %135 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %137 = buffer %112#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %138 = xori %137, %124#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %139 = buffer %101#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %140 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %141 = addi %139, %140 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %142 = buffer %80#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %143 = buffer %136#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %144 = shrui %143, %142 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %145 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %146 = addi %145, %144 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %148:3 = fork [3] %147 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %149 = buffer %124#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %150 = buffer %136#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %151 = xori %149, %150 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %152 = buffer %112#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %153 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %154 = addi %152, %153 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %155 = buffer %80#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %156 = buffer %148#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %157 = shrui %156, %155 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %158 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %159 = addi %158, %157 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %161 = buffer %136#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %162 = xori %161, %148#1 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %163 = buffer %124#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %164 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %165 = addi %163, %164 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %166 = buffer %80#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %167 = shrui %160#1, %166 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %168 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %169 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %170 = addi %168, %169 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %171 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %173 = addi %172, %77 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %176 = cmpi ne, %175#1, %74#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i1>
    %178:8 = fork [8] %177 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %179 = buffer %175#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %178#7, %179 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %180 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %178#6, %180 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %181:2 = fork [2] %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %182 = buffer %136#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %178#5, %182 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %183:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %184 = buffer %148#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %178#4, %184 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %185:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %186 = buffer %160#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %178#3, %186 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %187:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %188 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i3>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %178#0, %189 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i3>
    %190 = buffer %74#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %178#2, %190 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %191 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <>
    %trueResult_40, %falseResult_41 = cond_br %178#1, %191 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %192 = mux %202#1 [%33#0, %187#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %193 = mux %202#2 [%33#1, %183#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = mux %202#3 [%33#2, %185#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %195 = mux %202#4 [%33#3, %181#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %196 = mux %202#5 [%36, %181#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %197 = mux %202#6 [%trueResult_14, %183#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %198 = mux %202#7 [%40, %185#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %199 = mux %202#8 [%trueResult_18, %187#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = mux %202#0 [%trueResult_20, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %201:2 = fork [2] %200 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i3>
    %result_42, %index_43 = control_merge [%trueResult_22, %falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %202:9 = fork [9] %index_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %203:3 = fork [3] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %204 = constant %203#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i3} : <>, <i3>
    %205 = cmpi ne, %201#1, %204 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer80"} : <i1>
    %207:11 = fork [11] %206 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %207#1, %196 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %207#2, %197 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %207#3, %198 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %208 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer79"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %207#4, %208 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %209 = constant %203#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %207#10, %209 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %210 = extui %trueResult_52 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %207#0, %201#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_55 {handshake.name = "sink18"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %207#5, %203#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %207#6, %192 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %207#7, %194 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %207#8, %193 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %207#9, %195 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %211 = buffer %231#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer97"} : <i1>
    %212 = buffer %trueResult_68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer103"} : <i32>
    %213 = mux %211 [%trueResult_44, %212] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <i32>
    %216:2 = fork [2] %215 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %217 = mux %231#2 [%trueResult_46, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %218 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer81"} : <i32>
    %219 = mux %231#3 [%218, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer86"} : <i32>
    %221:2 = fork [2] %220 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %222 = mux %231#4 [%trueResult_50, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer89"} : <i32>
    %224:2 = fork [2] %223 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i32>
    %225 = mux %231#5 [%210, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %226 = mux %231#0 [%trueResult_54, %trueResult_78] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i3>, <i3>] to <i3>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer93"} : <i3>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer94"} : <i3>
    %229:2 = fork [2] %228 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i3>
    %230 = extui %229#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %result_66, %index_67 = control_merge [%trueResult_56, %trueResult_80]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %231:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %232 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %233 = constant %232 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %234 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %235 = constant %234 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 3 : i32} : <>, <i32>
    %236 = buffer %221#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer88"} : <i32>
    %237 = xori %236, %224#1 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i32>
    %238 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer85"} : <i32>
    %240 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer98"} : <i32>
    %241 = addi %239, %240 {handshake.bb = 5 : ui32, handshake.name = "addi18"} : <i32>
    %242 = shrui %216#1, %235 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %243 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer99"} : <i32>
    %244 = addi %243, %242 {handshake.bb = 5 : ui32, handshake.name = "addi19"} : <i32>
    %245 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer91"} : <i32>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer92"} : <i32>
    %247 = addi %246, %233 {handshake.bb = 5 : ui32, handshake.name = "addi20"} : <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer100"} : <i32>
    %249:2 = fork [2] %248 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %250 = cmpi ne, %249#1, %230 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer102"} : <i1>
    %252:7 = fork [7] %251 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %252#6, %244 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %253 = buffer %221#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer87"} : <i32>
    %trueResult_70, %falseResult_71 = cond_br %252#5, %253 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %254 = buffer %224#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer90"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %252#4, %254 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %252#3, %216#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %255 = buffer %249#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer101"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %252#2, %255 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %256 = buffer %229#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer95"} : <i3>
    %trueResult_78, %falseResult_79 = cond_br %252#0, %256 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i3>
    sink %falseResult_79 {handshake.name = "sink24"} : <i3>
    %257 = buffer %result_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer96"} : <>
    %trueResult_80, %falseResult_81 = cond_br %252#1, %257 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %258 = mux %264#0 [%falseResult_5, %falseResult_59, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %259 = mux %264#1 [%10, %falseResult_61, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %260 = mux %264#2 [%falseResult, %falseResult_63, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %261 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer104"} : <i32>
    %262 = mux %264#3 [%13, %falseResult_65, %261] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %263 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer107"} : <i2>
    %264:4 = fork [4] %263 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %265 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %266 = constant %265 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 2 : i32} : <>, <i32>
    %267 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %268 = constant %267 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %269 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %270 = constant %269 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 3 : i32} : <>, <i32>
    %271 = shli %259, %268 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %272 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer105"} : <i32>
    %273 = shli %272, %266 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %274 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer108"} : <i32>
    %275 = xori %274, %273 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %276 = shli %262, %270 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %277 = buffer %275, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer109"} : <i32>
    %278 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer110"} : <i32>
    %279 = xori %277, %278 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %280 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer106"} : <i32>
    %281 = xori %279, %280 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %281, %0#2 : <i32>, <>
  }
}

