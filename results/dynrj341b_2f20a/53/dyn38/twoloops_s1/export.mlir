module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64, "1" = 1.000000e+00 : f64, "2" = 0.000000e+00 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %6 = buffer %5#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %6, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %7:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %16 = addi %7#2, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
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
    %trueResult_12, %falseResult_13 = cond_br %20#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %24:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %26 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %33 = subi %falseResult_13, %25 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = addi %34#1, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %36 = shrui %35, %30#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = shli %36, %30#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %38 = constant %27#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %40 = mux %54#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %43 = mux %54#2 [%39, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %45:9 = fork [9] %44 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %46 = mux %54#0 [%24#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %47 = mux %54#3 [%34#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %51 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %52 = mux %54#4 [%51, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <>
    %result, %index = control_merge [%27#1, %53]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %54:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %71:9 = fork [9] %70 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %72 = shli %42#1, %71#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %73 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %74 = xori %73, %72 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %75 = addi %74, %45#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %78 = addi %45#7, %66 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %79 = shli %77#1, %71#7 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %80 = xori %77#0, %79 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %81 = addi %80, %78 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %83 = addi %45#6, %64 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %84 = shli %82#1, %71#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %85 = xori %82#0, %84 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %86 = addi %85, %83 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %88 = addi %45#5, %68 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %89 = buffer %87#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %90 = shli %89, %71#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %91 = buffer %87#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %92 = xori %91, %90 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %93 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %94 = addi %92, %93 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %96 = addi %45#4, %62 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %97 = shli %95#1, %71#4 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %98 = xori %95#0, %97 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %99 = addi %98, %96 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %101 = addi %45#3, %60 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %102 = buffer %71#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %103 = shli %100#1, %102 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %104 = xori %100#0, %103 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %106 = addi %105, %101 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %109 = addi %45#2, %58 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %110 = buffer %71#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %111 = shli %108#1, %110 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %112 = xori %108#0, %111 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %113 = addi %112, %109 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %115 = addi %45#1, %71#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %116 = buffer %71#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %117 = shli %114#1, %116 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %118 = buffer %114#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %119 = xori %118, %117 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %120 = addi %119, %115 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %121 = addi %45#0, %56 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %124 = cmpi ne, %123#1, %50#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %126:6 = fork [6] %125 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %127 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %126#5, %127 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %126#4, %123#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %128 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i3>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %126#0, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %126#3, %50#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %130 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %132 = buffer %126#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %132, %131 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %133 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %trueResult_24, %falseResult_25 = cond_br %126#1, %133 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %134 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %135 = constant %134 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %136 = addi %falseResult_23, %135 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %137:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %138 = mux %146#1 [%23#0, %137#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %139 = mux %146#2 [%trueResult_6, %137#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %140 = mux %146#3 [%23#1, %136] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %141 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer2"} : <i3>
    %142 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i3>
    %143 = mux %146#0 [%141, %142] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %144:2 = fork [2] %143 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %145 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i1>
    %146:4 = fork [4] %145 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %147:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %148 = constant %147#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %149 = cmpi ne, %144#1, %148 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %150:6 = fork [6] %149 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %150#1, %139 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %150#2, %140 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %151 = constant %147#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %150#5, %151 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %152 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %150#0, %144#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %150#3, %147#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %150#4, %138 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %153 = mux %165#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %156 = mux %165#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %159 = buffer %trueResult_46, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i32>
    %160 = mux %165#3 [%152, %159] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %161 = mux %165#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i3>
    %163:2 = fork [2] %162 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %164 = extui %163#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %165:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %166 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %167 = constant %166 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %168:2 = fork [2] %167 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %169 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %170 = constant %169 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %171 = shli %155#1, %170 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %172 = xori %155#0, %171 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %173 = addi %172, %158#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %174 = buffer %158#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i32>
    %175 = buffer %168#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i32>
    %176 = addi %174, %175 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %177 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %178 = addi %177, %168#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %180 = cmpi ne, %179#1, %164 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i1>
    %182:5 = fork [5] %181 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %183 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %182#4, %183 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %182#3, %176 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %184 = buffer %179#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %182#2, %184 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %185 = buffer %163#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %182#0, %185 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %186 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <>
    %trueResult_50, %falseResult_51 = cond_br %182#1, %186 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %187 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %188:2 = fork [2] %187 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %189 = trunci %188#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %190 = constant %191 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %191 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %192 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %193 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer44"} : <i8>
    %194 = andi %193, %190 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %195:2 = fork [2] %194 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %196 = constant %192 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %197 = cmpi ugt, %195#1, %196 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %198:3 = fork [3] %197 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %198#1, %188#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %198#0, %195#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %198#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %199 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer45"} : <i32>
    %200 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer46"} : <i8>
    %201:3 = fork [3] %200 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %202 = extui %201#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %203 = constant %209 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %204 = trunci %201#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %205 = constant %208#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %206:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %207 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %208:2 = fork [2] %207 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %209 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %210 = addi %202, %203 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %211 = andi %204, %205 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %212 = constant %208#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %213 = cmpi ult, %210, %212 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %214:5 = fork [5] %213 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %215 = constant %206#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %214#3, %215 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %216 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %214#1, %199 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %217 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer47"} : <i3>
    %218 = buffer %214#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %218, %217 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %214#2, %206#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %214#0, %201#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %219 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer49"} : <i8>
    %220 = extui %219 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %221:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %222 = extui %221#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %223:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %224 = subi %220, %222 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %225 = constant %223#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %226 = extui %225 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %227 = buffer %242#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <i1>
    %228 = mux %227 [%226, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %229 = mux %242#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer52"} : <i32>
    %231:2 = fork [2] %230 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %232 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer84"} : <i3>
    %233 = buffer %232, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer85"} : <i3>
    %234 = mux %242#1 [%221#1, %233] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %235 = buffer %242#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i1>
    %236 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer86"} : <i9>
    %237 = mux %235 [%224, %236] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer56"} : <i9>
    %239:2 = fork [2] %238 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %240 = extsi %239#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %241 = buffer %trueResult_80, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer87"} : <>
    %result_70, %index_71 = control_merge [%223#1, %241]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %242:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %243 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %244 = constant %243 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %245:8 = fork [8] %244 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %246 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %247 = constant %246 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %248 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %249 = constant %248 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %250:8 = fork [8] %249 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %251 = shrui %231#1, %250#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %252 = buffer %231#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer53"} : <i32>
    %253 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer74"} : <i32>
    %254 = xori %252, %253 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %255 = addi %254, %245#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer75"} : <i32>
    %257:2 = fork [2] %256 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %258 = buffer %250#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer73"} : <i32>
    %259 = shrui %257#1, %258 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %260 = xori %257#0, %259 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %261 = buffer %245#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer66"} : <i32>
    %262 = addi %260, %261 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %263:2 = fork [2] %262 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %264 = buffer %250#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer72"} : <i32>
    %265 = shrui %263#1, %264 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %266 = xori %263#0, %265 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %267 = buffer %245#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer65"} : <i32>
    %268 = addi %266, %267 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %270 = buffer %250#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer71"} : <i32>
    %271 = shrui %269#1, %270 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %272 = xori %269#0, %271 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %273 = buffer %245#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer64"} : <i32>
    %274 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer76"} : <i32>
    %275 = addi %274, %273 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %276:2 = fork [2] %275 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %277 = buffer %250#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer70"} : <i32>
    %278 = buffer %276#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer78"} : <i32>
    %279 = shrui %278, %277 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %280 = buffer %276#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer77"} : <i32>
    %281 = xori %280, %279 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %282 = buffer %245#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer63"} : <i32>
    %283 = addi %281, %282 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %284:2 = fork [2] %283 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %285 = buffer %250#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer69"} : <i32>
    %286 = shrui %284#1, %285 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %287 = xori %284#0, %286 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %288 = buffer %245#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer62"} : <i32>
    %289 = addi %287, %288 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %290:2 = fork [2] %289 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %291 = buffer %250#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer68"} : <i32>
    %292 = shrui %290#1, %291 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %293 = xori %290#0, %292 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %294 = buffer %245#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i32>
    %295 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer79"} : <i32>
    %296 = addi %295, %294 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %297:2 = fork [2] %296 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %298 = buffer %250#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer67"} : <i32>
    %299 = shrui %297#1, %298 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %300 = xori %297#0, %299 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %301 = buffer %245#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i32>
    %302 = addi %300, %301 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %303 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer50"} : <i32>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer51"} : <i32>
    %305 = addi %304, %247 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %306:2 = fork [2] %305 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %307 = cmpi ne, %306#1, %240 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %308:5 = fork [5] %307 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %309 = buffer %306#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer80"} : <i32>
    %310 = buffer %308#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %310, %309 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %311 = buffer %308#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer82"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %311, %302 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %312:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %313 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer54"} : <i3>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer55"} : <i3>
    %315 = buffer %308#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer81"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %315, %314 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %308#0, %239#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %316 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <>
    %trueResult_80, %falseResult_81 = cond_br %308#2, %316 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %317 = mux %321#1 [%216, %312#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %318 = mux %321#2 [%trueResult_62, %312#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %319 = mux %321#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %320:2 = fork [2] %319 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %321:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %322:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %323 = constant %322#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %324 = cmpi ne, %320#1, %323 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer88"} : <i1>
    %326:5 = fork [5] %325 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %326#1, %318 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %327 = constant %322#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %326#4, %327 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %328 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %326#0, %320#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %326#2, %322#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %326#3, %317 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %329 = mux %338#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer89"} : <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer90"} : <i32>
    %332:2 = fork [2] %331 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %333 = mux %338#2 [%328, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %334 = mux %338#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer93"} : <i3>
    %336:2 = fork [2] %335 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %337 = extui %336#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %338:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %339 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %340 = constant %339 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %341 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %342 = constant %341 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %343 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %344 = constant %343 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %345 = shrui %332#1, %344 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %346 = xori %332#0, %345 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %347 = addi %346, %340 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %348 = buffer %333, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer91"} : <i32>
    %349 = buffer %348, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer92"} : <i32>
    %350 = addi %349, %342 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %351:2 = fork [2] %350 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %352 = buffer %337, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer95"} : <i32>
    %353 = cmpi ne, %351#1, %352 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %354:4 = fork [4] %353 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %354#3, %347 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %354#2, %351#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %355 = buffer %336#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer94"} : <i3>
    %trueResult_100, %falseResult_101 = cond_br %354#0, %355 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %356 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer96"} : <>
    %trueResult_102, %falseResult_103 = cond_br %354#1, %356 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %357 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %357, %0#0 : <i32>, <>
  }
}

