module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64, "1" = 1.000000e+00 : f64, "2" = 1.250000e-01 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %6:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %7 = buffer %6#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %8 = trunci %7 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %16 = addi %6#2, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %18 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %19 = cmpi ult, %18, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %6#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %24:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %26:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %32 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %33 = subi %32, %25 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = addi %35#1, %31 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %37 = shrui %36, %29#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = shli %37, %29#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %39 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %40 = constant %26#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %42 = buffer %55#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %43 = mux %42 [%39, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %46 = mux %55#2 [%41, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %48:9 = fork [9] %47 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %49 = mux %55#0 [%24#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %50 = buffer %55#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %51 = mux %50 [%35#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %54 = mux %55#4 [%38, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%26#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %72:9 = fork [9] %71 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %73 = shli %45#1, %72#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %74 = xori %45#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %75 = buffer %48#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %76 = addi %74, %75 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %78 = addi %48#7, %67 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %79 = buffer %72#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %80 = buffer %77#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %81 = shli %80, %79 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %82 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %83 = xori %82, %81 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %84 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %85 = addi %83, %84 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %87 = buffer %48#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %88 = addi %87, %65 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %89 = buffer %72#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %90 = shli %86#1, %89 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %91 = buffer %86#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %92 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %93 = xori %91, %92 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %94 = addi %93, %88 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %97 = addi %48#5, %69 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %98 = buffer %72#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %99 = shli %96#1, %98 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %100 = xori %96#0, %99 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %101 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %102 = addi %100, %101 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %103:2 = fork [2] %102 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %104 = buffer %48#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %105 = addi %104, %63 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %106 = buffer %72#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %107 = shli %103#1, %106 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %108 = xori %103#0, %107 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %110 = addi %109, %105 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %111 = buffer %110, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %112:2 = fork [2] %111 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %113 = addi %48#3, %61 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %114 = buffer %72#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %115 = buffer %112#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %116 = shli %115, %114 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %117 = buffer %112#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %118 = xori %117, %116 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %119 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %120 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %121 = addi %120, %119 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %123 = addi %48#2, %59 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %124 = buffer %72#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %125 = shli %122#1, %124 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %126 = xori %122#0, %125 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %127 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %128 = addi %126, %127 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %130 = buffer %48#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %131 = buffer %72#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %132 = addi %130, %131 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %133 = buffer %72#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %134 = buffer %129#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %135 = shli %134, %133 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %136 = buffer %129#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %137 = xori %136, %135 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %138 = addi %137, %132 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %139 = addi %48#0, %57 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %141:2 = fork [2] %140 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %142 = buffer %53#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %143 = cmpi ne, %141#1, %142 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %144:6 = fork [6] %143 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %145 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %146 = buffer %144#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %146, %145 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %147 = buffer %144#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %147, %141#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %148 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i3>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %144#0, %149 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %150 = buffer %53#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %151 = buffer %144#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %151, %150 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %152 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %144#2, %153 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %154 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_24, %falseResult_25 = cond_br %144#1, %154 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %155 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i3>
    %156 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %157 = constant %156 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %158 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i32>
    %159 = addi %158, %157 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %160:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %161 = mux %167#1 [%23#0, %160#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %162 = mux %167#2 [%trueResult_6, %160#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %163 = mux %167#3 [%23#1, %159] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = buffer %167#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i1>
    %165 = mux %164 [%trueResult_8, %155] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %166:2 = fork [2] %165 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %167:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %168:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %169 = constant %168#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %170 = buffer %166#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i3>
    %171 = cmpi ne, %170, %169 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %172:6 = fork [6] %171 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %172#1, %162 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %172#2, %163 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %173 = constant %168#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %172#5, %173 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %174 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %172#0, %166#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %172#3, %168#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %172#4, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %175 = mux %188#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %177:2 = fork [2] %176 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %178 = mux %188#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %182 = mux %188#3 [%174, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %183 = mux %188#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i3>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i3>
    %186:2 = fork [2] %185 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %187 = extui %186#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %188:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %189 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %190 = constant %189 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %191:2 = fork [2] %190 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %192 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %193 = constant %192 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %194 = buffer %177#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %195 = shli %194, %193 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %196 = buffer %177#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %197 = xori %196, %195 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %198 = addi %197, %181#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %199 = addi %181#0, %191#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %200 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i32>
    %202 = addi %201, %191#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %204 = cmpi ne, %203#1, %187 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %205:5 = fork [5] %204 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %205#4, %198 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %205#3, %199 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %205#2, %203#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %205#0, %186#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %206 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <>
    %trueResult_50, %falseResult_51 = cond_br %205#1, %206 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %207 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer65"} : <i32>
    %209:2 = fork [2] %208 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %210 = trunci %209#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %211 = constant %213 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %212 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer64"} : <>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %212]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %213 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %214 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %215 = andi %210, %211 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %216:2 = fork [2] %215 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %217 = constant %214 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %218 = cmpi ugt, %216#1, %217 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %219:3 = fork [3] %218 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %219#1, %209#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %220 = buffer %216#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer66"} : <i8>
    %221 = buffer %219#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer67"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %221, %220 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %219#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %222 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer68"} : <i32>
    %223:3 = fork [3] %trueResult_56 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %224 = extui %223#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %225 = constant %232 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %226 = buffer %223#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer69"} : <i8>
    %227 = trunci %226 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %228 = constant %231#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %229:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %230 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %231:2 = fork [2] %230 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %232 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %233 = addi %224, %225 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %234 = andi %227, %228 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %235 = constant %231#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %236 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer70"} : <i10>
    %237 = cmpi ult, %236, %235 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %238:5 = fork [5] %237 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %239 = constant %229#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %238#3, %239 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %240 = buffer %trueResult_60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer72"} : <i1>
    %241 = extui %240 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %242 = buffer %238#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer71"} : <i1>
    %trueResult_62, %falseResult_63 = cond_br %242, %222 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %238#4, %234 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %238#2, %229#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %238#0, %223#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %243 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer74"} : <i8>
    %244 = extui %243 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %245:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %246 = extui %245#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %247:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %248 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer75"} : <i9>
    %249 = subi %244, %248 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %250 = constant %247#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer76"} : <i1>
    %252 = extui %251 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %253 = mux %264#2 [%252, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %254 = mux %264#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer79"} : <i32>
    %256:2 = fork [2] %255 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %257 = mux %264#1 [%245#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %258 = mux %264#0 [%249, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer82"} : <i9>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer83"} : <i9>
    %261:2 = fork [2] %260 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %262 = extsi %261#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %263 = buffer %247#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer77"} : <>
    %result_70, %index_71 = control_merge [%263, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %264:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %265 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %266 = constant %265 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %267:8 = fork [8] %266 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %268 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %269 = constant %268 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %270 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %271 = constant %270 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %272:8 = fork [8] %271 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %273 = shrui %256#1, %272#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %274 = xori %256#0, %273 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer98"} : <i32>
    %276 = addi %275, %267#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %277:2 = fork [2] %276 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %278 = buffer %272#6, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer97"} : <i32>
    %279 = shrui %277#1, %278 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %280 = xori %277#0, %279 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %281 = addi %280, %267#6 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer99"} : <i32>
    %283:2 = fork [2] %282 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %284 = buffer %272#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer96"} : <i32>
    %285 = shrui %283#1, %284 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %286 = xori %283#0, %285 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %287 = buffer %267#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer90"} : <i32>
    %288 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer100"} : <i32>
    %289 = addi %288, %287 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %290:2 = fork [2] %289 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %291 = buffer %272#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer95"} : <i32>
    %292 = shrui %290#1, %291 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %293 = xori %290#0, %292 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %294 = buffer %267#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer89"} : <i32>
    %295 = addi %293, %294 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %296:2 = fork [2] %295 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %297 = buffer %272#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer94"} : <i32>
    %298 = buffer %296#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer102"} : <i32>
    %299 = shrui %298, %297 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %300 = buffer %296#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer101"} : <i32>
    %301 = xori %300, %299 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %302 = buffer %267#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer88"} : <i32>
    %303 = addi %301, %302 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %304:2 = fork [2] %303 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %305 = buffer %272#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer93"} : <i32>
    %306 = shrui %304#1, %305 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %307 = xori %304#0, %306 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %308 = buffer %267#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer87"} : <i32>
    %309 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer103"} : <i32>
    %310 = addi %309, %308 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %311:2 = fork [2] %310 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %312 = buffer %272#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer92"} : <i32>
    %313 = shrui %311#1, %312 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %314 = xori %311#0, %313 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %315 = buffer %267#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer86"} : <i32>
    %316 = addi %314, %315 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer104"} : <i32>
    %318:2 = fork [2] %317 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %319 = buffer %272#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer91"} : <i32>
    %320 = shrui %318#1, %319 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %321 = xori %318#0, %320 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %322 = buffer %267#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer85"} : <i32>
    %323 = buffer %321, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer105"} : <i32>
    %324 = addi %323, %322 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %325 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer78"} : <i32>
    %326 = addi %325, %269 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer106"} : <i32>
    %328:2 = fork [2] %327 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %329 = cmpi ne, %328#1, %262 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %330 = buffer %329, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer107"} : <i1>
    %331:5 = fork [5] %330 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %331#4, %328#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %331#3, %324 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %332:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %333 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer80"} : <i3>
    %334 = buffer %333, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer81"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %331#1, %334 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %331#0, %261#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %335 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer84"} : <>
    %trueResult_80, %falseResult_81 = cond_br %331#2, %335 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %336 = mux %341#1 [%241, %332#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %337 = mux %341#2 [%trueResult_62, %332#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %338 = mux %341#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %339:2 = fork [2] %338 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %340 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer73"} : <>
    %result_82, %index_83 = control_merge [%340, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %341:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %342:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %343 = constant %342#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %344 = cmpi ne, %339#1, %343 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %345 = buffer %344, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer108"} : <i1>
    %346:5 = fork [5] %345 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %346#1, %337 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %347 = constant %342#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %346#4, %347 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %348 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %346#0, %339#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %346#2, %342#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %346#3, %336 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %349 = mux %358#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %350 = buffer %349, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer109"} : <i32>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer110"} : <i32>
    %352:2 = fork [2] %351 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %353 = mux %358#2 [%348, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %354 = mux %358#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer113"} : <i3>
    %356:2 = fork [2] %355 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %357 = extui %356#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %358:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %359 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %360 = constant %359 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %361 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %362 = constant %361 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %363 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %364 = constant %363 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %365 = shrui %352#1, %364 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %366 = xori %352#0, %365 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %367 = addi %366, %360 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %368 = buffer %353, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer111"} : <i32>
    %369 = buffer %368, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer112"} : <i32>
    %370 = addi %369, %362 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %371:2 = fork [2] %370 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %372 = buffer %357, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer115"} : <i32>
    %373 = cmpi ne, %371#1, %372 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %374:4 = fork [4] %373 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %374#3, %367 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %374#2, %371#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %375 = buffer %356#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer114"} : <i3>
    %trueResult_100, %falseResult_101 = cond_br %374#0, %375 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %376 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer116"} : <>
    %trueResult_102, %falseResult_103 = cond_br %374#1, %376 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %377 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %377, %0#0 : <i32>, <>
  }
}

