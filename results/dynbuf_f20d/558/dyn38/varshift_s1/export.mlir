module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %7 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %11 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %12 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %19 = addi %9#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %21 = cmpi ult, %19, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %23:6 = fork [6] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %24 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %23#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %25 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %27 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %23#2, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %28 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %23#5, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %29 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i2>
    %trueResult_12, %falseResult_13 = cond_br %23#0, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %23#4, %13#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %30 = buffer %9#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %23#3, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %31:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %33:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -4 : i32} : <>, <i32>
    %39 = subi %falseResult_17, %32 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %41 = addi %40#1, %38 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %42 = shrui %41, %36#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %43 = shli %42, %36#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %44 = constant %33#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %46 = constant %33#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %48 = buffer %70#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %49 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %50 = mux %48 [%45, %49] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %52:5 = fork [5] %51 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %53 = mux %70#2 [%47, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %57 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %58 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %59 = mux %70#3 [%57, %58] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %61:5 = fork [5] %60 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %62 = mux %70#0 [%31#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %63 = buffer %70#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %64 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %65 = mux %63 [%40#0, %64] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %68 = mux %70#5 [%43, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <>
    %result, %index = control_merge [%33#2, %69]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %70:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 31 : i32} : <>, <i32>
    %77:4 = fork [4] %76 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %79:4 = fork [4] %78 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 27 : i32} : <>, <i32>
    %82:4 = fork [4] %81 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %87 = shrui %56#2, %82#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %90 = constant %79#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %91 = andi %89, %90 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %92 = extui %91 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %93 = buffer %56#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %94 = shli %93, %92 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %95 = buffer %61#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %96 = shrui %95, %88#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %97 = xori %94, %96 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %98 = xori %88#1, %77#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %99 = shrsi %56#0, %98 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %100 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %101 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %102 = xori %100, %101 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %103 = xori %102, %52#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %105 = addi %52#3, %74 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %106 = buffer %82#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %107 = shrui %104#2, %106 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %108:3 = fork [3] %107 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %109 = trunci %108#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %110 = buffer %79#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %111 = constant %110 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %112 = andi %109, %111 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i3>
    %114 = extui %113 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %115 = buffer %104#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %116 = shli %115, %114 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %117 = buffer %61#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %118 = shrui %117, %108#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %120 = xori %116, %119 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %121 = buffer %77#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %122 = xori %108#1, %121 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %123 = buffer %104#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %125 = shrsi %123, %124 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %126 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %127 = xori %126, %125 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %128 = buffer %105, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %129 = xori %127, %128 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %130:3 = fork [3] %129 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %131 = addi %52#2, %84 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %132 = buffer %82#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %133 = shrui %130#2, %132 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %135:3 = fork [3] %134 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %136 = trunci %135#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %137 = constant %79#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %138 = buffer %137, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i3>
    %139 = andi %136, %138 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %140 = extui %139 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %141 = buffer %130#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %142 = shli %141, %140 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %143 = buffer %61#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %144 = shrui %143, %135#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %145 = xori %142, %144 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %146 = buffer %77#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %147 = xori %135#1, %146 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %148 = buffer %130#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %149 = shrsi %148, %147 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %150 = xori %145, %149 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %151 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %152 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %153 = xori %152, %151 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %154:3 = fork [3] %153 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %155 = addi %52#1, %86 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %156 = buffer %82#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %157 = shrui %154#2, %156 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %158:3 = fork [3] %157 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %159 = trunci %158#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %160 = constant %79#3 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = -1 : i3} : <>, <i3>
    %161 = buffer %160, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i3>
    %162 = andi %159, %161 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %163 = extui %162 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %164 = shli %154#1, %163 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %165 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %166 = shrui %165, %158#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %167 = xori %164, %166 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %168 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %169 = xori %158#1, %168 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %170 = shrsi %154#0, %169 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %171 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %172 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %173 = xori %171, %172 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %174 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %175 = xori %173, %174 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %176 = addi %52#0, %72 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %177:2 = fork [2] %176 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %178 = cmpi ne, %177#1, %67#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %179:7 = fork [7] %178 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %180 = buffer %177#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %179#6, %180 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %181 = buffer %179#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %181, %175 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %182 = buffer %61#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %179#4, %182 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %183 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i2>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i2>
    %185 = buffer %179#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %185, %184 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %179#3, %67#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %186 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %188 = buffer %179#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %188, %187 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %189 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <>
    %trueResult_30, %falseResult_31 = cond_br %179#1, %189 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %190 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i32>
    %191 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %192 = constant %191 {handshake.bb = 4 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %193 = addi %falseResult_29, %192 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %194:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i32>
    %195 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <>
    %196 = mux %202#1 [%26#0, %194#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %197 = mux %202#2 [%26#1, %193] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %198 = mux %202#3 [%28, %194#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %199 = mux %202#4 [%trueResult_10, %190] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = mux %202#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %201:2 = fork [2] %200 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i2>
    %result_32, %index_33 = control_merge [%trueResult_14, %195]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %202:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %203:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <>
    %204 = constant %203#0 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 0 : i2} : <>, <i2>
    %205 = cmpi ne, %201#1, %204 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %206:7 = fork [7] %205 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %206#1, %197 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %206#2, %198 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %207 = constant %203#1 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %206#6, %207 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %208 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %206#3, %199 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %206#0, %201#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink15"} : <i2>
    %209 = buffer %206#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %209, %203#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %206#5, %196 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %210 = mux %228#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i32>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i32>
    %213:2 = fork [2] %212 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i32>
    %214 = mux %228#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer64"} : <i32>
    %217:3 = fork [3] %216 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %218 = mux %228#3 [%208, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %219 = mux %228#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer68"} : <i32>
    %222:2 = fork [2] %221 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %223 = mux %228#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i2>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i2>
    %226:2 = fork [2] %225 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i2>
    %227 = extui %226#1 {handshake.bb = 6 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %228:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %229 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %230 = constant %229 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %231:2 = fork [2] %230 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %232 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %233 = constant %232 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 31 : i32} : <>, <i32>
    %234 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %235 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %236 = constant %235 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 27 : i32} : <>, <i32>
    %237 = shrui %217#2, %236 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %238:3 = fork [3] %237 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %239 = trunci %238#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %240 = constant %234 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = -1 : i3} : <>, <i3>
    %241 = andi %239, %240 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i3>
    %242 = extui %241 {handshake.bb = 6 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %243 = shli %217#1, %242 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %244 = buffer %222#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i32>
    %245 = shrui %244, %238#2 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i32>
    %246 = xori %243, %245 {handshake.bb = 6 : ui32, handshake.name = "xori16"} : <i32>
    %247 = xori %238#1, %233 {handshake.bb = 6 : ui32, handshake.name = "xori17"} : <i32>
    %248 = shrsi %217#0, %247 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %249 = xori %246, %248 {handshake.bb = 6 : ui32, handshake.name = "xori18"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i32>
    %251 = xori %250, %213#1 {handshake.bb = 6 : ui32, handshake.name = "xori19"} : <i32>
    %252 = addi %213#0, %231#1 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %253 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer65"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer66"} : <i32>
    %255 = addi %254, %231#0 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %256:2 = fork [2] %255 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i32>
    %257 = cmpi ne, %256#1, %227 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %258:6 = fork [6] %257 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %258#5, %252 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %258#4, %251 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %258#3, %256#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %259 = buffer %222#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %258#2, %259 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %258#0, %226#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_59 {handshake.name = "sink20"} : <i2>
    %260 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <>
    %trueResult_60, %falseResult_61 = cond_br %258#1, %260 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %261 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %261, %0#1 : <i32>, <>
  }
}

