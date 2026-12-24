module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer43"} : <i1>
    %6:4 = fork [4] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %8 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %9 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %10 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %13 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %14 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %19 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %22 = addi %11#2, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %23 = andi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %24 = cmpi ult, %22, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %28 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %29 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %31 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %27#2, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %32 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %33 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %27#5, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %34 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %27#0, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %27#4, %16#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %27#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %35:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %36 = extui %35#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %37:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -2 : i32} : <>, <i32>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %43 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %44 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %45 = subi %43, %44 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %48 = addi %47#1, %39 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %49 = shrui %48, %42#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %50 = shli %49, %42#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %51 = constant %37#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %52 = extui %51 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %53 = constant %37#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %54 = extui %53 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %55 = mux %72#1 [%52, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %58:3 = fork [3] %57 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %59 = buffer %72#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %60 = mux %59 [%54, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %62:3 = fork [3] %61 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %63 = mux %72#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %65:3 = fork [3] %64 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %66 = mux %72#0 [%35#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %67 = mux %72#4 [%47#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %71 = mux %72#5 [%50, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%37#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %72:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 31 : i32} : <>, <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 27 : i32} : <>, <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %85 = shrui %62#2, %82#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %86:3 = fork [3] %85 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %87 = trunci %86#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %88 = constant %79#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %89 = andi %87, %88 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %90 = extui %89 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %91 = buffer %62#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %92 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %93 = shli %91, %92 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %94 = shrui %65#2, %86#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %95 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %96 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %97 = buffer %96, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %98 = xori %95, %97 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %99 = xori %86#1, %77#1 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %100 = buffer %62#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %102 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %104 = shrsi %101, %103 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %105 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %106 = xori %105, %104 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %107 = xori %106, %58#2 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %109:3 = fork [3] %108 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %110 = addi %58#1, %84 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %111 = buffer %82#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %112 = shrui %109#2, %111 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %114:3 = fork [3] %113 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %115 = buffer %114#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %116 = trunci %115 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %117 = buffer %79#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <>
    %118 = constant %117 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = -1 : i3} : <>, <i3>
    %119 = andi %116, %118 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %120 = extui %119 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %121 = buffer %109#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %122 = shli %121, %120 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %123 = buffer %65#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %124 = buffer %114#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %125 = shrui %123, %124 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %126 = xori %122, %125 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %127 = buffer %77#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %128 = buffer %114#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %129 = xori %128, %127 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %130 = buffer %109#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %131 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %132 = shrsi %130, %131 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %133 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %134 = xori %133, %132 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %135 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %136 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %137 = xori %136, %135 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %138 = addi %58#0, %74 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %141:2 = fork [2] %140 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %142 = cmpi ne, %141#1, %70#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i1>
    %144:7 = fork [7] %143 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %144#6, %141#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %145 = buffer %144#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %145, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %146 = buffer %65#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %144#4, %146 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %147 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i1>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %144#0, %148 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_26, %falseResult_27 = cond_br %144#3, %70#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %149 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %144#2, %150 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %151 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_30, %falseResult_31 = cond_br %144#1, %152 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %153 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %154 = constant %153 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %155 = addi %falseResult_29, %154 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %156:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %157 = mux %162#1 [%30#0, %156#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %158 = mux %162#2 [%30#1, %155] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %159 = mux %162#3 [%32, %156#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %160 = mux %162#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %161 = mux %162#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i1>, <i1>] to <i1>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %162:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %163 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %164 = constant %163 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %165 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i1>
    %166 = cmpi ne, %165, %164 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i1>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i1>
    %168:5 = fork [5] %167 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %168#0, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %169 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %168#1, %169 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %168#2, %159 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %168#3, %result_32 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %168#4, %157 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink14"} : <i32>
    %170 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i32>
    %172:3 = fork [3] %171 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %173 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %174 = constant %173 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 31 : i32} : <>, <i32>
    %175 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %176 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %177 = constant %176 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 27 : i32} : <>, <i32>
    %178 = shrui %172#2, %177 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i32>
    %179:3 = fork [3] %178 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %180 = trunci %179#0 {handshake.bb = 6 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %181 = constant %175 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = -1 : i3} : <>, <i3>
    %182 = andi %180, %181 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i3>
    %183 = extui %182 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %184 = shli %172#1, %183 {handshake.bb = 6 : ui32, handshake.name = "shli3"} : <i32>
    %185 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %186 = shrui %185, %179#2 {handshake.bb = 6 : ui32, handshake.name = "shrui6"} : <i32>
    %187 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <i32>
    %188 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer64"} : <i32>
    %189 = xori %187, %188 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %190 = xori %179#1, %174 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %191 = shrsi %172#0, %190 {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer65"} : <i32>
    %193 = xori %189, %192 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %194 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i32>
    %195 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer66"} : <i32>
    %196 = xori %195, %194 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    %197 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer58"} : <i32>
    %198 = buffer %index_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer67"} : <i2>
    %199 = mux %198 [%8, %197, %196] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_44, %index_45 = control_merge [%falseResult_3, %falseResult_41, %trueResult_40]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_44 {handshake.name = "sink16"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %199, %0#1 : <i32>, <>
  }
}

