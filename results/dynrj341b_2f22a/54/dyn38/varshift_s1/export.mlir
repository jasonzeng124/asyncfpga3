module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i1>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i1>
    %22:6 = fork [6] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %24 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %26 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %27 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %22#5, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %22#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %22#4, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %22#3, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %28:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %30:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %36 = subi %falseResult_17, %29 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %38 = addi %37#1, %35 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %39 = shrui %38, %33#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %40 = shli %39, %33#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %41 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %43 = constant %30#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %45 = mux %62#1 [%42, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %46:9 = fork [9] %45 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %47 = mux %62#2 [%44, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %49:3 = fork [3] %48 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %50 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %51 = mux %62#3 [%falseResult_11, %50] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %53:9 = fork [9] %52 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %54 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i3>
    %55 = mux %62#0 [%28#0, %54] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %56 = buffer %62#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %57 = mux %56 [%37#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %59 = buffer %trueResult_28, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %60 = mux %62#5 [%40, %59] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <>
    %result, %index = control_merge [%30#2, %61]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %62:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %77:8 = fork [8] %76 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %80:8 = fork [8] %79 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %84:9 = fork [9] %83 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %85 = constant %84#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %86 = shrui %49#2, %80#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %87:3 = fork [3] %86 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %88 = buffer %87#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %89 = trunci %88 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %90 = constant %84#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %91 = andi %89, %90 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %92 = extui %91 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %93 = buffer %49#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %94 = shli %93, %92 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %95 = buffer %87#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %96 = shrui %53#8, %95 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %97 = xori %94, %96 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %98 = xori %87#1, %77#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %99 = shrsi %49#0, %98 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %100 = buffer %99, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %101 = xori %97, %100 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %102 = buffer %46#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %103 = xori %101, %102 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %105:3 = fork [3] %104 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %106 = buffer %46#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %107 = addi %106, %74 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %108 = buffer %80#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %109 = shrui %105#2, %108 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %110:3 = fork [3] %109 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %111 = trunci %110#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %112 = constant %84#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %113 = andi %111, %112 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %114 = extui %113 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %115 = shli %105#1, %114 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %116 = buffer %53#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %117 = shrui %116, %110#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %118 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %120 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %121 = xori %119, %120 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %122 = buffer %77#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %123 = xori %110#1, %122 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %125 = shrsi %105#0, %124 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %126 = buffer %125, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %127 = xori %121, %126 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %129 = xori %128, %107 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %131:3 = fork [3] %130 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %132 = buffer %46#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %133 = addi %132, %72 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %134 = buffer %80#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %135 = shrui %131#2, %134 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %136:3 = fork [3] %135 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %137 = trunci %136#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %138 = buffer %84#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <>
    %139 = constant %138 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %140 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i3>
    %141 = andi %140, %139 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %142 = extui %141 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %143 = shli %131#1, %142 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %144 = buffer %53#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %145 = shrui %144, %136#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %146 = xori %143, %145 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %147 = buffer %77#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %148 = xori %136#1, %147 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %149 = shrsi %131#0, %148 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %150 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %151 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %152 = buffer %151, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %153 = xori %150, %152 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %154 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %155 = xori %153, %154 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %156:3 = fork [3] %155 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %157 = addi %46#5, %82 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %158 = buffer %80#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %159 = shrui %156#2, %158 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %160:3 = fork [3] %159 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %161 = trunci %160#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %162 = buffer %84#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <>
    %163 = constant %162 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %164 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i3>
    %165 = andi %164, %163 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %166 = extui %165 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %167 = buffer %156#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %168 = shli %167, %166 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %169 = buffer %53#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %170 = buffer %160#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %171 = shrui %169, %170 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %172 = xori %168, %171 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %173 = buffer %77#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %174 = xori %160#1, %173 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %175 = shrsi %156#0, %174 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %177 = xori %172, %176 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %178 = buffer %157, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %179 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %180 = xori %179, %178 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %182:3 = fork [3] %181 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %183 = addi %46#4, %70 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %184 = buffer %80#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %185 = shrui %182#2, %184 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %187:3 = fork [3] %186 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %188 = trunci %187#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %189 = buffer %84#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <>
    %190 = constant %189 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %191 = andi %188, %190 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %192 = extui %191 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %193 = buffer %182#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %194 = shli %193, %192 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %195 = buffer %53#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %196 = buffer %187#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %197 = shrui %195, %196 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %198 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %199 = xori %198, %197 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %200 = buffer %77#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %201 = xori %187#1, %200 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %202 = buffer %182#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %203 = shrsi %202, %201 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %204 = buffer %203, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %205 = xori %199, %204 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %206 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %207 = xori %205, %206 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %209:3 = fork [3] %208 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %210 = addi %46#3, %68 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %211 = buffer %80#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %212 = buffer %209#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %213 = shrui %212, %211 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %214:3 = fork [3] %213 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %215 = trunci %214#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %216 = buffer %84#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <>
    %217 = constant %216 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %218 = andi %215, %217 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %219 = extui %218 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %220 = buffer %209#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %221 = shli %220, %219 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %222 = buffer %53#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %223 = buffer %214#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %224 = shrui %222, %223 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %225 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %226 = xori %225, %224 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %227 = buffer %77#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %228 = xori %214#1, %227 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %229 = buffer %209#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %230 = buffer %228, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %231 = shrsi %229, %230 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %232 = xori %226, %231 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %233 = buffer %210, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %234 = xori %232, %233 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %236:3 = fork [3] %235 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %237 = buffer %46#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %238 = addi %237, %66 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %239 = buffer %80#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %240 = shrui %236#2, %239 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %241:3 = fork [3] %240 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %242 = trunci %241#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %243 = constant %84#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %244 = buffer %243, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i3>
    %245 = andi %242, %244 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %246 = extui %245 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %247 = shli %236#1, %246 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %248 = buffer %53#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %249 = shrui %248, %241#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %250 = xori %247, %249 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %251 = buffer %77#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %252 = buffer %241#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %253 = xori %252, %251 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %254 = buffer %236#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %255 = buffer %254, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %256 = shrsi %255, %253 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %257 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %258 = xori %257, %256 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %259 = xori %258, %238 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %261:3 = fork [3] %260 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %262 = buffer %46#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %263 = addi %262, %85 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %264 = buffer %80#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %265 = shrui %261#2, %264 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %266:3 = fork [3] %265 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %267 = trunci %266#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %268 = buffer %84#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <>
    %269 = constant %268 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %270 = andi %267, %269 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %271 = extui %270 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %272 = shli %261#1, %271 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %273 = buffer %53#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %274 = shrui %273, %266#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %275 = xori %272, %274 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %276 = buffer %77#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %277 = xori %266#1, %276 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %278 = shrsi %261#0, %277 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %279 = xori %275, %278 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %280 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %281 = buffer %279, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %282 = buffer %281, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %283 = xori %282, %280 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %284 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %286 = addi %285, %64 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %287:2 = fork [2] %286 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %288 = cmpi ne, %287#1, %58#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %289:7 = fork [7] %288 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %290 = buffer %287#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %291 = buffer %289#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %291, %290 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %292 = buffer %289#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %292, %283 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %289#4, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %293 = buffer %55, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i3>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %289#0, %294 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %295 = buffer %58#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %297 = buffer %289#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i1>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %298, %296 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %299 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %289#2, %300 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %301 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_30, %falseResult_31 = cond_br %289#1, %301 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %302 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %303 = constant %302 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %304 = addi %falseResult_29, %303 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %305:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %306 = mux %313#1 [%25#0, %305#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %307 = mux %313#2 [%25#1, %304] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %308 = mux %313#3 [%27, %305#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %309 = mux %313#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %310 = mux %313#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer115"} : <i3>
    %312:2 = fork [2] %311 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %313:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %314:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %315 = constant %314#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %316 = cmpi ne, %312#1, %315 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer116"} : <i1>
    %318:7 = fork [7] %317 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %318#1, %307 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %318#2, %308 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %319 = constant %314#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %318#6, %319 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %320 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %318#3, %309 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %318#0, %312#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %318#4, %314#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %318#5, %306 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %321 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer101"} : <i32>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer102"} : <i32>
    %323 = mux %343#1 [%trueResult_34, %322] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %324:2 = fork [2] %323 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %325 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer103"} : <i32>
    %326 = buffer %325, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer104"} : <i32>
    %327 = mux %343#2 [%trueResult_36, %326] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %328:3 = fork [3] %327 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %329 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer105"} : <i32>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer106"} : <i32>
    %331 = mux %343#3 [%320, %330] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %332 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer107"} : <i32>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer108"} : <i32>
    %334 = mux %343#4 [%trueResult_40, %333] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %335:2 = fork [2] %334 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %336 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer109"} : <i3>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer110"} : <i3>
    %338 = mux %343#0 [%trueResult_42, %337] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %339:2 = fork [2] %338 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %340 = extui %339#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %341 = buffer %trueResult_60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer111"} : <>
    %342 = buffer %341, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer112"} : <>
    %result_48, %index_49 = control_merge [%trueResult_44, %342]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %343:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %344 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %345 = constant %344 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %346:2 = fork [2] %345 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %347 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %348 = constant %347 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %349 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %350 = constant %349 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %351 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %352 = shrui %328#2, %350 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %353:3 = fork [3] %352 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %354 = trunci %353#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %355 = constant %351 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %356 = andi %354, %355 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %357 = extui %356 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %358 = shli %328#1, %357 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %359 = shrui %335#1, %353#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %360 = xori %358, %359 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %361 = xori %353#1, %348 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %362 = shrsi %328#0, %361 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %363 = xori %360, %362 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %364 = xori %363, %324#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %365 = addi %324#0, %346#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %366 = addi %331, %346#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %367:2 = fork [2] %366 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %368 = cmpi ne, %367#1, %340 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %369:6 = fork [6] %368 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %369#5, %365 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %369#4, %364 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %369#3, %367#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %369#2, %335#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %369#0, %339#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %trueResult_60, %falseResult_61 = cond_br %369#1, %result_48 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %370 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %370, %0#1 : <i32>, <>
  }
}

