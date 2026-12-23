module {
  handshake.func @countloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %11 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %12:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#1 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 7 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %18 = addi %9#2, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = andi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %20 = cmpi ult, %18, %15 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21:5 = fork [5] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %23 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %21#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %21#0, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    %trueResult_12, %falseResult_13 = cond_br %21#3, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %21#2, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %25:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %26 = extui %25#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i3> to <i32>
    %27:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i32} : <>, <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -8 : i32} : <>, <i32>
    %33 = subi %falseResult_15, %26 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = addi %34#1, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %36 = shrui %35, %30#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = shli %36, %30#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %38 = constant %27#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %41 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %43 = mux %64#1 [%40#0, %42] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44:9 = fork [9] %43 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %45 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %47 = mux %64#2 [%40#1, %46] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %50 = mux %64#3 [%falseResult_9, %49] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %51:9 = fork [9] %50 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %52 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i3>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i3>
    %54 = mux %64#0 [%25#0, %53] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %55 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %57 = mux %64#4 [%34#0, %56] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %59 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %61 = mux %64#5 [%37, %60] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <>
    %result, %index = control_merge [%27#1, %63]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %64:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 8 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 6 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 4 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 2 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 3 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %81 = addi %47, %44#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %82 = xori %81, %51#8 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %83 = addi %44#7, %76 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %84 = addi %82, %83 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %85 = xori %84, %51#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %86 = addi %44#6, %74 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %87 = addi %85, %86 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %88 = xori %87, %51#6 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %89 = addi %44#5, %78 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %90 = addi %88, %89 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %92 = xori %91, %51#5 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %93 = buffer %44#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %94 = addi %93, %72 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %95 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %96 = addi %95, %94 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %97 = buffer %51#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %98 = xori %96, %97 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %99 = addi %44#3, %70 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %100 = buffer %99, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %101 = addi %98, %100 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %102 = buffer %51#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %103 = xori %101, %102 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %104 = buffer %44#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %105 = addi %104, %68 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %106 = addi %103, %105 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %107 = buffer %51#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %108 = xori %106, %107 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %109 = addi %44#1, %80 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %111 = addi %108, %110 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %112 = buffer %51#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %113 = xori %111, %112 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %114 = addi %44#0, %66 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %116 = cmpi ne, %115#1, %58#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %117:7 = fork [7] %116 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %117#6, %115#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %118 = buffer %117#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %118, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %117#4, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %117#0, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_24, %falseResult_25 = cond_br %117#3, %58#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %117#2, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %117#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %119 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %120 = constant %119 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 8 : i32} : <>, <i32>
    %121 = addi %falseResult_27, %120 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %122:2 = fork [2] %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %123 = mux %129#1 [%24#0, %122#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = mux %129#2 [%24#1, %121] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = mux %129#3 [%24#2, %122#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %126 = mux %129#4 [%trueResult_8, %falseResult_21] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %127 = mux %129#0 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %128:2 = fork [2] %127 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i3>
    %result_30, %index_31 = control_merge [%trueResult_12, %falseResult_29]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %129:5 = fork [5] %index_31 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i1>
    %130:3 = fork [3] %result_30 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <>
    %131 = constant %130#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i3} : <>, <i3>
    %132 = cmpi ne, %128#1, %131 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %133:7 = fork [7] %132 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %133#1, %124 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink10"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %133#2, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %134 = constant %130#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %133#6, %134 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %135 = extui %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %133#3, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %133#0, %128#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_41 {handshake.name = "sink14"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %133#4, %130#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %133#5, %123 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %136 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i32>
    %138 = mux %157#1 [%trueResult_32, %137] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %139:2 = fork [2] %138 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <i32>
    %140 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %142 = mux %157#2 [%trueResult_34, %141] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %143 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %145 = mux %157#3 [%135, %144] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %148 = mux %157#4 [%trueResult_38, %147] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %149:2 = fork [2] %148 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %150 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i3>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i3>
    %152 = mux %157#0 [%trueResult_40, %151] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %153:2 = fork [2] %152 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i3>
    %154 = extui %153#1 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %155 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <>
    %result_46, %index_47 = control_merge [%trueResult_42, %156]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %157:5 = fork [5] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i1>
    %158 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %159 = constant %158 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %160:2 = fork [2] %159 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %161 = addi %142, %139#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %162 = xori %161, %149#1 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %163 = addi %139#0, %160#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %164 = addi %145, %160#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %165:2 = fork [2] %164 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %166 = cmpi ne, %165#1, %154 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %167:6 = fork [6] %166 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %167#5, %163 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink16"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %167#4, %162 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %167#3, %165#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink17"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %167#2, %149#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %167#0, %153#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink19"} : <i3>
    %trueResult_58, %falseResult_59 = cond_br %167#1, %result_46 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %168 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer40"} : <i32>
    %169 = mux %index_61 [%6, %168, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %170 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer39"} : <>
    %result_60, %index_61 = control_merge [%falseResult_3, %170, %falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_60 {handshake.name = "sink20"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %169, %0#1 : <i32>, <>
  }
}

