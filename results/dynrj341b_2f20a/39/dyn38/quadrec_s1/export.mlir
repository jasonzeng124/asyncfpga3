module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %13 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %16 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i3} : <>, <i3>
    %17 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %18:5 = fork [5] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %19 = constant %18#4 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -1150833019 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %22 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %25 = addi %14#2, %24 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %26 = andi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %27 = cmpi ult, %25, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %29:8 = fork [8] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %30 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %29#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %31 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %32:4 = fork [4] %31 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %33 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %29#2, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %34 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %35 = extui %34 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %36 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %29#7, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %37 = constant %18#2 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %29#3, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %38 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %39 = extui %38 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %29#6, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %29#0, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_22, %falseResult_23 = cond_br %29#5, %18#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %29#4, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %40:2 = fork [2] %falseResult_21 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %41 = extui %40#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %42:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %43 = constant %42#4 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1150833019 : i32} : <>, <i32>
    %44 = subi %falseResult_25, %41 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %45 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %47 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %48 = extsi %47 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %49 = extui %48 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %50 = constant %42#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %51 = extsi %50 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %52 = extui %51 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %53 = mux %71#1 [%46, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %71#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %55 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %56 = mux %54 [%49, %55] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %58:4 = fork [4] %57 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %59 = mux %71#3 [%falseResult_15, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = mux %71#4 [%52, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %63 = mux %71#5 [%43, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %65:3 = fork [3] %64 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %66 = mux %71#0 [%40#0, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %67 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %68 = mux %71#6 [%67, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%42#3, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %71:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 8 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 3 : i32} : <>, <i32>
    %76:8 = fork [8] %75 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %77 = xori %62#1, %65#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %78 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %79 = addi %78, %77 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %80 = shrui %58#3, %76#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %81 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %82 = addi %81, %80 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %83:4 = fork [4] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %84 = buffer %65#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %85 = xori %84, %58#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %86 = buffer %62#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %87 = addi %86, %85 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %88 = buffer %76#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %89 = buffer %83#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %90 = shrui %89, %88 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %91 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %92 = addi %91, %90 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %93:4 = fork [4] %92 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %94 = xori %58#1, %83#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %95 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %96 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %97 = addi %95, %96 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %98 = buffer %76#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %99 = buffer %93#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %100 = shrui %99, %98 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %101 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %102 = addi %101, %100 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %103:4 = fork [4] %102 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %104 = buffer %83#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %105 = xori %104, %93#2 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %106 = buffer %58#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %107 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %108 = addi %106, %107 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %109 = buffer %76#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %110 = shrui %103#3, %109 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %111 = addi %108, %110 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %112:4 = fork [4] %111 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %113 = buffer %93#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %114 = xori %113, %103#2 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %115 = buffer %83#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %116 = addi %115, %114 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %117 = buffer %76#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %118 = shrui %112#3, %117 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %119 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %120 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %121 = addi %119, %120 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %122:4 = fork [4] %121 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %123 = xori %103#1, %112#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %124 = buffer %93#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %125 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %126 = addi %124, %125 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %127 = buffer %76#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %128 = shrui %122#3, %127 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %129 = addi %126, %128 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %131:3 = fork [3] %130 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %132 = buffer %112#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %133 = xori %132, %122#2 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %134 = buffer %103#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %135 = addi %134, %133 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %136 = buffer %76#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %137 = shrui %131#2, %136 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %138 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %139 = addi %138, %137 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %141:2 = fork [2] %140 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %142 = buffer %122#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %143 = xori %142, %131#1 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %144 = buffer %112#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %145 = addi %144, %143 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %146 = buffer %76#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %147 = shrui %141#1, %146 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %148 = buffer %145, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %149 = addi %148, %147 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %150 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %151 = addi %150, %73 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %153 = cmpi ne, %152#1, %70#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %155:8 = fork [8] %154 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %156 = buffer %152#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %155#7, %156 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %155#6, %149 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %157 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %159 = buffer %122#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %155#5, %159 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %160:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %161 = buffer %131#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %155#4, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %162:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %155#3, %141#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %163:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %164 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i3>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %155#0, %165 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i3>
    %166 = buffer %70#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %155#2, %166 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %167 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_40, %falseResult_41 = cond_br %155#1, %167 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %168 = mux %179#1 [%32#0, %163#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %169 = mux %179#2 [%32#1, %160#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %170 = mux %179#3 [%32#2, %162#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %171 = mux %179#4 [%32#3, %158#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %172 = buffer %158#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i32>
    %173 = mux %179#5 [%35, %172] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %174 = mux %179#6 [%trueResult_14, %160#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %175 = mux %179#7 [%39, %162#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %176 = mux %179#8 [%trueResult_18, %163#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %177 = mux %179#0 [%trueResult_20, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %178:2 = fork [2] %177 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i3>
    %result_42, %index_43 = control_merge [%trueResult_22, %falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %179:9 = fork [9] %index_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %180:3 = fork [3] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %181 = constant %180#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i3} : <>, <i3>
    %182 = cmpi ne, %178#1, %181 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i1>
    %184:11 = fork [11] %183 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %185 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %184#1, %185 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %184#2, %174 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %184#3, %175 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %184#4, %176 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %186 = constant %180#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %184#10, %186 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %187 = extui %trueResult_52 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %184#0, %178#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_55 {handshake.name = "sink18"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %184#5, %180#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %184#6, %168 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %184#7, %170 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %184#8, %169 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %184#9, %171 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %188 = buffer %208#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i1>
    %189 = buffer %trueResult_68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i32>
    %190 = mux %188 [%trueResult_44, %189] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i32>
    %192:2 = fork [2] %191 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %193 = mux %208#2 [%trueResult_46, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = mux %208#3 [%trueResult_48, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i32>
    %197:2 = fork [2] %196 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %198 = mux %208#4 [%trueResult_50, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i32>
    %202 = mux %208#5 [%187, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %203 = mux %208#0 [%trueResult_54, %trueResult_78] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i3>, <i3>] to <i3>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i3>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i3>
    %206:2 = fork [2] %205 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i3>
    %207 = extui %206#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %result_66, %index_67 = control_merge [%trueResult_56, %trueResult_80]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %208:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %209 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %210 = constant %209 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %211 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %212 = constant %211 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 3 : i32} : <>, <i32>
    %213 = xori %197#1, %201#1 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i32>
    %214 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i32>
    %216 = addi %215, %213 {handshake.bb = 5 : ui32, handshake.name = "addi18"} : <i32>
    %217 = shrui %192#1, %212 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %218 = buffer %217, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i32>
    %219 = addi %216, %218 {handshake.bb = 5 : ui32, handshake.name = "addi19"} : <i32>
    %220 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i32>
    %221 = addi %220, %210 {handshake.bb = 5 : ui32, handshake.name = "addi20"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i32>
    %223:2 = fork [2] %222 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %224 = cmpi ne, %223#1, %207 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %225:7 = fork [7] %224 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %225#6, %219 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %225#5, %197#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %225#4, %201#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %225#3, %192#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %225#2, %223#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %trueResult_78, %falseResult_79 = cond_br %225#0, %206#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i3>
    sink %falseResult_79 {handshake.name = "sink24"} : <i3>
    %226 = buffer %result_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <>
    %trueResult_80, %falseResult_81 = cond_br %225#1, %226 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %227 = mux %234#0 [%falseResult_5, %falseResult_59, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %228 = mux %234#1 [%9, %falseResult_61, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %229 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i32>
    %230 = mux %234#2 [%falseResult, %229, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %231 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %232 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i32>
    %233 = mux %234#3 [%12, %231, %232] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %234:4 = fork [4] %index_83 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %235 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %236 = constant %235 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 2 : i32} : <>, <i32>
    %237 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %238 = constant %237 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %239 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %240 = constant %239 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 3 : i32} : <>, <i32>
    %241 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i32>
    %242 = shli %241, %238 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %243 = shli %227, %236 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i32>
    %245 = xori %242, %244 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %246 = shli %233, %240 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %247 = xori %245, %246 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %248 = xori %247, %230 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %248, %0#2 : <i32>, <>
  }
}

