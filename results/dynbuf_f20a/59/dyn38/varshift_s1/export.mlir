module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-02 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:4 = fork [4] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %8 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %9 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %12 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %13:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %19 = addi %10#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %21 = cmpi ult, %19, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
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
    %trueResult_12, %falseResult_13 = cond_br %23#0, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %23#4, %13#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %23#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %29:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %31:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %37 = subi %falseResult_17, %30 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %39 = addi %38#1, %36 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %40 = shrui %39, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %41 = shli %40, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %42 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %44 = constant %31#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %46 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %47 = buffer %trueResult_18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i32>
    %48 = mux %68#1 [%43, %47] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %51:9 = fork [9] %50 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %52 = buffer %68#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %53 = mux %52 [%45, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %56 = mux %68#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %59:9 = fork [9] %58 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %60 = buffer %trueResult_24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i3>
    %61 = mux %68#0 [%29#0, %60] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %62 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i32>
    %63 = mux %68#4 [%38#0, %62] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %66 = mux %68#5 [%46, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <>
    %result, %index = control_merge [%31#2, %67]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %68:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %83:8 = fork [8] %82 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %86:8 = fork [8] %85 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %90:9 = fork [9] %89 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %91 = constant %90#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %92 = shrui %55#2, %86#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %93:3 = fork [3] %92 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %94 = trunci %93#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %95 = constant %90#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %96 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i3>
    %97 = andi %96, %95 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %98 = buffer %97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i3>
    %99 = extui %98 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %100 = buffer %55#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %101 = shli %100, %99 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %102 = buffer %93#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %103 = shrui %59#8, %102 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %104 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %106 = xori %104, %105 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %107 = xori %93#1, %83#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %108 = buffer %55#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %109 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %110 = shrsi %108, %109 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %111 = buffer %110, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %112 = xori %106, %111 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %113 = buffer %51#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %114 = xori %112, %113 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %116:3 = fork [3] %115 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %117 = addi %51#7, %80 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %118 = buffer %86#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %119 = shrui %116#2, %118 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %122 = trunci %121#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %123 = constant %90#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %124 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i3>
    %125 = andi %122, %124 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %126 = extui %125 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %127 = buffer %116#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %128 = shli %127, %126 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %129 = buffer %59#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %130 = shrui %129, %121#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %131 = xori %128, %130 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %132 = buffer %83#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %133 = xori %121#1, %132 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %134 = buffer %116#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %135 = shrsi %134, %133 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %136 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %137 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %138 = xori %136, %137 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %139 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %140 = buffer %138, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %141 = xori %140, %139 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %142:3 = fork [3] %141 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %143 = addi %51#6, %78 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %144 = buffer %86#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %145 = buffer %142#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %146 = shrui %145, %144 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %147:3 = fork [3] %146 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %148 = trunci %147#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %149 = buffer %90#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <>
    %150 = constant %149 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %151 = andi %148, %150 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %152 = extui %151 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %153 = buffer %142#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %154 = shli %153, %152 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %155 = buffer %59#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %156 = shrui %155, %147#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %157 = xori %154, %156 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %158 = buffer %83#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %159 = xori %147#1, %158 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %160 = buffer %142#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %161 = shrsi %160, %159 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %162 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %163 = buffer %161, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %164 = xori %162, %163 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %165 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %166 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %167 = xori %166, %165 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %168:3 = fork [3] %167 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %169 = addi %51#5, %88 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %170 = buffer %86#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %171 = shrui %168#2, %170 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %172:3 = fork [3] %171 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %173 = trunci %172#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %174 = constant %90#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %175 = buffer %174, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i3>
    %176 = andi %173, %175 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %177 = extui %176 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %178 = shli %168#1, %177 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %179 = buffer %59#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %180 = shrui %179, %172#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %181 = xori %178, %180 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %182 = buffer %83#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %183 = xori %172#1, %182 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %184 = shrsi %168#0, %183 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %185 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %186 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %187 = xori %185, %186 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %188 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %189 = xori %187, %188 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %190:3 = fork [3] %189 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %191 = buffer %51#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %192 = addi %191, %76 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %193 = buffer %86#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %194 = shrui %190#2, %193 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %196:3 = fork [3] %195 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %197 = trunci %196#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %198 = constant %90#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %199 = buffer %198, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i3>
    %200 = andi %197, %199 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %201 = extui %200 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %202 = buffer %190#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %203 = shli %202, %201 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %204 = buffer %59#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %205 = shrui %204, %196#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %206 = xori %203, %205 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %207 = buffer %83#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %208 = xori %196#1, %207 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %209 = buffer %190#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %210 = shrsi %209, %208 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %211 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %212 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %213 = xori %211, %212 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %214 = xori %213, %192 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %215:3 = fork [3] %214 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %216 = addi %51#3, %74 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %217 = buffer %86#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %218 = shrui %215#2, %217 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %219:3 = fork [3] %218 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %220 = trunci %219#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %221 = buffer %90#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <>
    %222 = constant %221 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %223 = andi %220, %222 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %224 = extui %223 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %225 = buffer %215#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %226 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %227 = shli %225, %226 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %228 = buffer %59#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %229 = shrui %228, %219#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %230 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %231 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %232 = xori %230, %231 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %233 = buffer %83#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %234 = xori %219#1, %233 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %235 = buffer %215#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %236 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %237 = shrsi %235, %236 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %238 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %239 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %240 = xori %238, %239 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %241 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %242 = xori %240, %241 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %243:3 = fork [3] %242 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %244 = addi %51#2, %72 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %245 = buffer %86#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %246 = buffer %243#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %247 = shrui %246, %245 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %248:3 = fork [3] %247 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %249 = trunci %248#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %250 = buffer %90#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <>
    %251 = constant %250 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %252 = andi %249, %251 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %253 = extui %252 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %254 = buffer %243#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %255 = shli %254, %253 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %256 = buffer %59#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %257 = buffer %248#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %258 = shrui %256, %257 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %259 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %260 = xori %259, %258 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %261 = buffer %83#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %262 = xori %248#1, %261 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %263 = buffer %243#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %264 = shrsi %263, %262 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %266 = xori %260, %265 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %267 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %268 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %269 = xori %268, %267 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %270:3 = fork [3] %269 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %271 = addi %51#1, %91 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %272 = buffer %86#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %273 = shrui %270#2, %272 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %274:3 = fork [3] %273 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %275 = trunci %274#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %276 = constant %90#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %277 = buffer %276, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i3>
    %278 = andi %275, %277 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %279 = extui %278 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %280 = shli %270#1, %279 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %281 = buffer %59#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %282 = shrui %281, %274#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %283 = xori %280, %282 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %284 = buffer %83#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %285 = xori %274#1, %284 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %286 = shrsi %270#0, %285 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %287 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %288 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %289 = xori %287, %288 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %290 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %291 = xori %289, %290 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %292 = addi %51#0, %70 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %293:2 = fork [2] %292 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %294 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %295 = buffer %293#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i32>
    %296 = cmpi ne, %295, %294 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %297:7 = fork [7] %296 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %298 = buffer %293#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %297#6, %298 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %299 = buffer %297#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %299, %291 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %300 = buffer %297#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %300, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %301 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i3>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %297#0, %302 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %303 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %297#3, %303 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %304 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %306 = buffer %297#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %306, %305 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %307 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_30, %falseResult_31 = cond_br %297#1, %307 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %308 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %309 = constant %308 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %310 = addi %falseResult_29, %309 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %311:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %312 = mux %319#1 [%26#0, %311#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %313 = buffer %310, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer109"} : <i32>
    %314 = mux %319#2 [%26#1, %313] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %315 = mux %319#3 [%28, %311#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %316 = mux %319#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %317 = mux %319#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %318:2 = fork [2] %317 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %319:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %320:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %321 = constant %320#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %322 = cmpi ne, %318#1, %321 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %323 = buffer %322, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer110"} : <i1>
    %324:7 = fork [7] %323 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %324#1, %314 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %324#2, %315 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %325 = constant %320#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %324#6, %325 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %326 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %324#3, %316 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %324#0, %318#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %324#4, %320#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %324#5, %312 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %327 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer138"} : <i32>
    %328 = mux %348#1 [%trueResult_34, %327] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer111"} : <i32>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer112"} : <i32>
    %331:2 = fork [2] %330 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %332 = buffer %348#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer125"} : <i1>
    %333 = mux %332 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %334 = buffer %333, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer114"} : <i32>
    %335:3 = fork [3] %334 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %336 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer139"} : <i32>
    %337 = mux %348#3 [%326, %336] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %338 = mux %348#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer119"} : <i32>
    %340 = buffer %339, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer120"} : <i32>
    %341:2 = fork [2] %340 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %342 = mux %348#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %343 = buffer %342, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer121"} : <i3>
    %344 = buffer %343, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer122"} : <i3>
    %345:2 = fork [2] %344 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %346 = extui %345#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %347 = buffer %trueResult_60, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer140"} : <>
    %result_48, %index_49 = control_merge [%trueResult_44, %347]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %348:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %349 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %350 = constant %349 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %351:2 = fork [2] %350 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %352 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %353 = constant %352 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %354 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %355 = constant %354 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %356 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %357 = shrui %335#2, %355 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %358 = buffer %357, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer127"} : <i32>
    %359:3 = fork [3] %358 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %360 = trunci %359#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %361 = constant %356 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %362 = andi %360, %361 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %363 = extui %362 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %364 = buffer %335#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer116"} : <i32>
    %365 = shli %364, %363 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %366 = buffer %359#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer128"} : <i32>
    %367 = shrui %341#1, %366 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %368 = buffer %365, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer129"} : <i32>
    %369 = xori %368, %367 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %370 = xori %359#1, %353 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %371 = buffer %335#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer115"} : <i32>
    %372 = buffer %370, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer131"} : <i32>
    %373 = shrsi %371, %372 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %374 = buffer %369, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer130"} : <i32>
    %375 = buffer %373, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer132"} : <i32>
    %376 = xori %374, %375 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %377 = buffer %331#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer113"} : <i32>
    %378 = xori %376, %377 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %379 = buffer %351#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer126"} : <i32>
    %380 = addi %331#0, %379 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %381 = buffer %337, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer117"} : <i32>
    %382 = buffer %381, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer118"} : <i32>
    %383 = addi %382, %351#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %384 = buffer %383, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer134"} : <i32>
    %385:2 = fork [2] %384 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %386 = cmpi ne, %385#1, %346 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %387:6 = fork [6] %386 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %388 = buffer %380, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer133"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %387#5, %388 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %389 = buffer %387#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer137"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %389, %378 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %387#3, %385#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %390 = buffer %387#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer136"} : <i1>
    %trueResult_56, %falseResult_57 = cond_br %390, %341#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %391 = buffer %345#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer123"} : <i3>
    %392 = buffer %387#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer135"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %392, %391 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %393 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer124"} : <>
    %trueResult_60, %falseResult_61 = cond_br %387#1, %393 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %394 = mux %index_63 [%8, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %394, %0#1 : <i32>, <>
  }
}

