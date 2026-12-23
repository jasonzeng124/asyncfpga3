module {
  handshake.func @horner(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %6 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer64"} : <i1>
    %7 = extui %6 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %9 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %13 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %14 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %19 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 7 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %22 = addi %11#2, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %23 = andi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %24 = cmpi ult, %22, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %28 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %29 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %30:3 = fork [3] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %31 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %27#4, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %27#0, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    %trueResult_12, %falseResult_13 = cond_br %27#3, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %27#2, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %32:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %33 = extui %32#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i3> to <i32>
    %34:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 3 : i32} : <>, <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -8 : i32} : <>, <i32>
    %40 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i32>
    %41 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i32>
    %42 = subi %40, %41 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %45 = addi %44#1, %39 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %46 = shrui %45, %37#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %47 = shli %46, %37#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %48 = constant %34#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %49 = extui %48 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %51 = mux %68#1 [%50#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %54:9 = fork [9] %53 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %55 = buffer %68#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %57 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %59 = mux %56 [%50#1, %58] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = mux %68#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %63:9 = fork [9] %62 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %64 = mux %68#0 [%32#0, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %65 = mux %68#4 [%44#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %67 = mux %68#5 [%47, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%34#1, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %68:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 8 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 90 : i32} : <>, <i32>
    %83:8 = fork [8] %82 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %88 = muli %59, %63#8 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %89 = xori %54#8, %83#7 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %90 = addi %88, %89 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %91 = addi %54#7, %80 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %92 = buffer %63#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %93 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %94 = muli %93, %92 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %95 = xori %91, %83#6 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %97 = addi %94, %96 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %98 = addi %54#6, %78 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %99 = buffer %63#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %100 = muli %97, %99 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %101 = xori %98, %83#5 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %104 = addi %100, %103 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %105 = addi %54#5, %85 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %106 = buffer %63#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %107 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %109 = muli %108, %106 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i32>
    %110 = xori %105, %83#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %111 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %112 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %113 = addi %111, %112 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %114 = addi %54#4, %76 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %115 = buffer %63#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %116 = muli %113, %115 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i32>
    %117 = buffer %83#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %118 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %120 = xori %119, %117 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %121 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %122 = addi %121, %120 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %123 = addi %54#3, %74 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %124 = buffer %63#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %125 = muli %122, %124 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %126 = xori %123, %83#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %129 = addi %125, %128 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %130 = addi %54#2, %72 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %131 = buffer %63#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %132 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %133 = muli %132, %131 {handshake.bb = 3 : ui32, handshake.name = "muli6"} : <i32>
    %134 = xori %130, %83#1 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %136 = addi %133, %135 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %137 = addi %54#1, %87 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %138 = buffer %63#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %139 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %141 = muli %140, %138 {handshake.bb = 3 : ui32, handshake.name = "muli7"} : <i32>
    %142 = xori %137, %83#0 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %143 = buffer %142, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %144 = addi %141, %143 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %145 = addi %54#0, %70 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %146:2 = fork [2] %145 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %147 = buffer %66#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %148 = cmpi ne, %146#1, %147 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i1>
    %151:7 = fork [7] %150 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %152 = buffer %146#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %151#6, %152 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %151#5, %144 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %153 = buffer %63#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %151#4, %153 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %154 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i3>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %151#0, %155 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %156 = buffer %66#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %151#3, %157 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %158 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %151#2, %159 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %160 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_28, %falseResult_29 = cond_br %151#1, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %162 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %163 = constant %162 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %164 = addi %falseResult_27, %163 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %165:2 = fork [2] %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %166 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer76"} : <i32>
    %167 = mux %174#1 [%30#0, %165#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = mux %174#2 [%30#1, %166] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %169 = mux %174#3 [%30#2, %165#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %170 = mux %174#4 [%trueResult_8, %falseResult_21] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %171 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i3>
    %172 = mux %174#0 [%171, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %173:2 = fork [2] %172 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i3>
    %result_30, %index_31 = control_merge [%trueResult_12, %falseResult_29]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %174:5 = fork [5] %index_31 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %175:3 = fork [3] %result_30 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <>
    %176 = constant %175#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i3} : <>, <i3>
    %177 = buffer %173#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i3>
    %178 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i3>
    %179 = cmpi ne, %177, %178 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <i1>
    %181:7 = fork [7] %180 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %181#1, %168 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink10"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %181#2, %169 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %182 = constant %175#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %181#6, %182 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %183 = extui %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %181#3, %170 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %181#0, %173#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_41 {handshake.name = "sink14"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %181#4, %175#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %181#5, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %184 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %185 = mux %205#1 [%trueResult_32, %184] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i32>
    %188:2 = fork [2] %187 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %189 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %191 = mux %205#2 [%trueResult_34, %190] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %192 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %193 = mux %205#3 [%183, %192] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %196 = mux %205#4 [%trueResult_38, %195] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %197:2 = fork [2] %196 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i32>
    %198 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i3>
    %199 = mux %205#0 [%trueResult_40, %198] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i3>
    %201:2 = fork [2] %200 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i3>
    %202 = extui %201#1 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %203 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <>
    %result_46, %index_47 = control_merge [%trueResult_42, %204]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %205:5 = fork [5] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i1>
    %206 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %207 = constant %206 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %208:2 = fork [2] %207 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %209 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %210 = constant %209 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 90 : i32} : <>, <i32>
    %211 = muli %191, %197#1 {handshake.bb = 6 : ui32, handshake.name = "muli8"} : <i32>
    %212 = xori %188#1, %210 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %213 = addi %211, %212 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %214 = addi %188#0, %208#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %215 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %217 = addi %216, %208#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %218:2 = fork [2] %217 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %219 = cmpi ne, %218#1, %202 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %220:6 = fork [6] %219 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %220#5, %214 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink16"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %220#4, %213 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %220#3, %218#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink17"} : <i32>
    %221 = buffer %197#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %220#2, %221 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %220#0, %201#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink19"} : <i3>
    %222 = buffer %result_46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <>
    %trueResult_58, %falseResult_59 = cond_br %220#1, %222 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %223 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer80"} : <i32>
    %224 = buffer %index_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer81"} : <i2>
    %225 = mux %224 [%7, %223, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%falseResult_3, %falseResult_43, %falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_60 {handshake.name = "sink20"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %225, %0#1 : <i32>, <>
  }
}

