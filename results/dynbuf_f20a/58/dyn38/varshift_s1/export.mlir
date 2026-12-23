module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.058823528999999999 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %11:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %17 = buffer %8#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %18 = addi %17, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %20 = cmpi ult, %18, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21:6 = fork [6] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %23 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %24 = extui %23 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %26 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %21#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %27 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %28 = buffer %21#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %28, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %21#0, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %29 = buffer %11#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <>
    %30 = buffer %21#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %30, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %21#3, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %31 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %32:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %33 = buffer %32#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i3>
    %34 = extui %33 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %35:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %41 = subi %31, %34 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %44 = addi %43#1, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %45 = shrui %44, %38#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %46 = shli %45, %38#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %47 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %49 = constant %35#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %51 = buffer %32#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i3>
    %52 = mux %67#1 [%48, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %54:9 = fork [9] %53 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %55 = mux %67#2 [%50, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %58 = mux %67#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %60:9 = fork [9] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %61 = mux %67#0 [%51, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %62 = mux %67#4 [%43#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %66 = mux %67#5 [%46, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%35#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %67:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %82:8 = fork [8] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %85:8 = fork [8] %84 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %89:9 = fork [9] %88 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %90 = buffer %89#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <>
    %91 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %92 = shrui %57#2, %85#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %94:3 = fork [3] %93 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %95 = trunci %94#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %96 = constant %89#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %97 = andi %95, %96 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %98 = extui %97 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %99 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %100 = shli %99, %98 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %101 = buffer %60#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %102 = buffer %94#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %103 = shrui %101, %102 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %104 = xori %100, %103 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %105 = xori %94#1, %82#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %106 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %107 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %108 = shrsi %106, %107 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %109 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %110 = xori %109, %108 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %111 = buffer %54#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %112 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %113 = xori %112, %111 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %114:3 = fork [3] %113 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %115 = addi %54#7, %79 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %116 = buffer %85#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %117 = buffer %114#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %118 = shrui %117, %116 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %119:3 = fork [3] %118 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %120 = trunci %119#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %121 = constant %89#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %122 = buffer %121, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i3>
    %123 = andi %120, %122 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %124 = extui %123 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %125 = buffer %114#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %126 = shli %125, %124 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %127 = buffer %60#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %128 = shrui %127, %119#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %129 = xori %126, %128 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %130 = buffer %82#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %131 = buffer %119#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %132 = xori %131, %130 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %133 = buffer %114#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %134 = shrsi %133, %132 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %135 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %136 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %137 = xori %135, %136 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %138 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %139 = xori %137, %138 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %140:3 = fork [3] %139 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %141 = addi %54#6, %77 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %142 = buffer %85#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %143 = shrui %140#2, %142 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %145 = trunci %144#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %146 = buffer %89#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <>
    %147 = constant %146 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %148 = andi %145, %147 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %149 = extui %148 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %150 = buffer %140#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %151 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %152 = shli %150, %151 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %153 = buffer %60#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %154 = buffer %144#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %155 = shrui %153, %154 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %156 = xori %152, %155 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %157 = buffer %82#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %158 = xori %144#1, %157 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %159 = buffer %140#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %160 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %161 = shrsi %159, %160 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %162 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %163 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %164 = xori %162, %163 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %165 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %166 = xori %164, %165 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %167:3 = fork [3] %166 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %168 = buffer %54#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %169 = addi %168, %87 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %170 = buffer %85#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %171 = shrui %167#2, %170 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %172:3 = fork [3] %171 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %173 = trunci %172#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %174 = constant %89#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %175 = buffer %174, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i3>
    %176 = andi %173, %175 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %177 = extui %176 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %178 = buffer %167#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %179 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %180 = shli %178, %179 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %181 = buffer %60#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %182 = buffer %172#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %183 = shrui %181, %182 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %184 = xori %180, %183 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %185 = buffer %82#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %186 = xori %172#1, %185 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %187 = buffer %167#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %188 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %189 = shrsi %187, %188 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %190 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %191 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %192 = xori %190, %191 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %193 = xori %192, %169 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %194:3 = fork [3] %193 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %195 = buffer %54#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %196 = addi %195, %75 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %197 = buffer %85#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %198 = shrui %194#2, %197 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %199:3 = fork [3] %198 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %200 = trunci %199#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %201 = buffer %89#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <>
    %202 = constant %201 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %203 = andi %200, %202 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %204 = extui %203 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %205 = buffer %194#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %206 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %207 = shli %205, %206 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %208 = buffer %60#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %209 = buffer %199#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %210 = shrui %208, %209 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %211 = xori %207, %210 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %212 = buffer %82#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %213 = xori %199#1, %212 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %214 = buffer %194#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %215 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %216 = shrsi %214, %215 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %217 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %218 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %219 = xori %217, %218 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %220 = xori %219, %196 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %222:3 = fork [3] %221 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %223 = addi %54#3, %73 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %224 = buffer %85#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %225 = shrui %222#2, %224 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %226:3 = fork [3] %225 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %227 = trunci %226#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %228 = buffer %89#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <>
    %229 = constant %228 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %230 = andi %227, %229 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %231 = extui %230 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %232 = shli %222#1, %231 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %233 = buffer %60#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %234 = shrui %233, %226#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %235 = xori %232, %234 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %236 = buffer %82#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %237 = xori %226#1, %236 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %238 = shrsi %222#0, %237 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %239 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %240 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %241 = xori %239, %240 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %242 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %243 = xori %241, %242 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %245:3 = fork [3] %244 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %246 = buffer %54#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %247 = addi %246, %71 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %248 = buffer %85#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %249 = shrui %245#2, %248 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %250:3 = fork [3] %249 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %251 = trunci %250#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %252 = constant %89#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %253 = buffer %252, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i3>
    %254 = andi %251, %253 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %255 = extui %254 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %256 = shli %245#1, %255 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %257 = buffer %60#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %258 = shrui %257, %250#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %259 = xori %256, %258 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %260 = buffer %82#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %261 = xori %250#1, %260 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %262 = shrsi %245#0, %261 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %263 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %264 = buffer %262, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %265 = xori %263, %264 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %266 = xori %265, %247 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %268:3 = fork [3] %267 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %269 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %270 = addi %269, %91 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %271 = buffer %85#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %272 = shrui %268#2, %271 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %273:3 = fork [3] %272 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %274 = trunci %273#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %275 = constant %89#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %276 = buffer %275, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i3>
    %277 = andi %274, %276 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %278 = extui %277 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %279 = shli %268#1, %278 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %280 = buffer %60#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %281 = shrui %280, %273#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %282 = xori %279, %281 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %283 = buffer %82#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %284 = xori %273#1, %283 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %285 = shrsi %268#0, %284 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %286 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i32>
    %287 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i32>
    %288 = xori %286, %287 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %289 = xori %288, %270 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %290 = addi %54#0, %69 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i32>
    %292:2 = fork [2] %291 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %293 = cmpi ne, %292#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %294:7 = fork [7] %293 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %295 = buffer %292#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %294#6, %295 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %294#5, %289 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %296 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %294#4, %296 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %297 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i3>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %294#0, %298 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %299 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %294#3, %299 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %300 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %294#2, %301 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %302 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <>
    %trueResult_30, %falseResult_31 = cond_br %294#1, %302 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %303 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %304 = constant %303 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %305 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer105"} : <i32>
    %306 = addi %305, %304 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %307 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer106"} : <i32>
    %308:2 = fork [2] %307 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %309 = mux %318#1 [%25#0, %308#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %310 = mux %318#2 [%25#1, %306] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %311 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer5"} : <i32>
    %312 = mux %318#3 [%311, %308#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %313 = mux %318#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %314 = mux %318#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %315 = buffer %314, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer108"} : <i3>
    %316:2 = fork [2] %315 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %317 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer107"} : <>
    %result_32, %index_33 = control_merge [%trueResult_14, %317]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %318:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %319:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %320 = constant %319#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %321 = cmpi ne, %316#1, %320 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %322:7 = fork [7] %321 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %322#1, %310 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %322#2, %312 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %323 = constant %319#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %322#6, %323 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %324 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %322#3, %313 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %325 = buffer %322#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer109"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %325, %316#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %322#4, %319#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %322#5, %309 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %326 = mux %346#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer110"} : <i32>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer111"} : <i32>
    %329:2 = fork [2] %328 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %330 = buffer %346#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer125"} : <i1>
    %331 = mux %330 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer113"} : <i32>
    %333:3 = fork [3] %332 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %334 = mux %346#3 [%324, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %335 = mux %346#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %336 = buffer %335, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer119"} : <i32>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer120"} : <i32>
    %338:2 = fork [2] %337 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %339 = buffer %346#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer124"} : <i1>
    %340 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer132"} : <i3>
    %341 = mux %339 [%trueResult_42, %340] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %342 = buffer %341, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer121"} : <i3>
    %343:2 = fork [2] %342 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %344 = buffer %343#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer122"} : <i3>
    %345 = extui %344 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %346:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %347 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %348 = constant %347 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %349:2 = fork [2] %348 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %350 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %351 = constant %350 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %352 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %353 = constant %352 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %354 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %355 = shrui %333#2, %353 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %356:3 = fork [3] %355 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %357 = trunci %356#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %358 = constant %354 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %359 = andi %357, %358 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer127"} : <i3>
    %361 = extui %360 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %362 = buffer %333#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer115"} : <i32>
    %363 = shli %362, %361 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %364 = buffer %356#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer126"} : <i32>
    %365 = shrui %338#1, %364 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %366 = xori %363, %365 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %367 = xori %356#1, %351 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %368 = buffer %333#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer114"} : <i32>
    %369 = buffer %367, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer129"} : <i32>
    %370 = shrsi %368, %369 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %371 = buffer %366, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer128"} : <i32>
    %372 = buffer %370, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer130"} : <i32>
    %373 = xori %371, %372 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %374 = buffer %329#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer112"} : <i32>
    %375 = xori %373, %374 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %376 = addi %329#0, %349#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %377 = buffer %334, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer116"} : <i32>
    %378 = buffer %377, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer117"} : <i32>
    %379 = buffer %378, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer118"} : <i32>
    %380 = addi %379, %349#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %381:2 = fork [2] %380 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %382 = cmpi ne, %381#1, %345 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %383:6 = fork [6] %382 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %383#5, %376 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %384 = buffer %383#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer131"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %384, %375 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %383#3, %381#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %383#2, %338#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %383#0, %343#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %385 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer123"} : <>
    %trueResult_60, %falseResult_61 = cond_br %383#1, %385 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %386 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %386, %0#1 : <i32>, <>
  }
}

