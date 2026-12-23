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
    %20:6 = fork [6] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %22 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %24 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %20#2, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %25 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %20#5, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %20#4, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %20#3, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %26:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %28:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %34 = subi %falseResult_17, %27 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = addi %35#1, %33 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %37 = shrui %36, %31#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = shli %37, %31#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %39 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %41 = constant %28#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %43 = mux %62#1 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44:9 = fork [9] %43 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %45 = buffer %62#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %46 = mux %45 [%42, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %47:3 = fork [3] %46 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %48 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %49 = mux %62#3 [%falseResult_11, %48] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %50:9 = fork [9] %49 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %51 = buffer %62#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %52 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i3>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i3>
    %54 = mux %51 [%26#0, %53] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %55 = buffer %trueResult_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %56 = mux %62#4 [%35#0, %55] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %59 = mux %62#5 [%38, %58] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%28#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %62:6 = fork [6] %61 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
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
    %86 = shrui %47#2, %80#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %87:3 = fork [3] %86 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %88 = trunci %87#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %89 = constant %84#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %90 = andi %88, %89 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %91 = extui %90 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %92 = shli %47#1, %91 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %93 = shrui %50#8, %87#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %94 = xori %92, %93 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %95 = xori %87#1, %77#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %96 = shrsi %47#0, %95 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %97 = xori %94, %96 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %98 = xori %97, %44#8 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %100:3 = fork [3] %99 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %101 = addi %44#7, %74 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %102 = buffer %80#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %103 = shrui %100#2, %102 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %105 = trunci %104#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %106 = constant %84#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %107 = andi %105, %106 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %108 = extui %107 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %109 = shli %100#1, %108 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %110 = buffer %50#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %111 = shrui %110, %104#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %112 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %113 = xori %112, %111 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %114 = xori %104#1, %77#6 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %115 = shrsi %100#0, %114 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %116 = xori %113, %115 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %117 = xori %116, %101 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %118:3 = fork [3] %117 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %119 = buffer %44#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %120 = addi %119, %72 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %121 = buffer %80#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %122 = shrui %118#2, %121 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %123:3 = fork [3] %122 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %124 = trunci %123#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %125 = constant %84#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %126 = andi %124, %125 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %127 = extui %126 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %128 = shli %118#1, %127 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %129 = buffer %50#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %130 = shrui %129, %123#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %131 = buffer %128, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %132 = xori %131, %130 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %133 = xori %123#1, %77#5 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %135 = shrsi %118#0, %134 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %136 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %137 = buffer %135, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %138 = xori %136, %137 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %139 = xori %138, %120 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %141:3 = fork [3] %140 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %142 = addi %44#5, %82 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %143 = buffer %80#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %144 = buffer %141#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %145 = shrui %144, %143 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %146:3 = fork [3] %145 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %147 = trunci %146#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %148 = buffer %84#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <>
    %149 = constant %148 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %150 = andi %147, %149 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %151 = extui %150 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %152 = buffer %141#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %153 = shli %152, %151 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %154 = buffer %50#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %155 = shrui %154, %146#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %156 = xori %153, %155 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %157 = buffer %77#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %158 = xori %146#1, %157 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %159 = buffer %141#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %160 = shrsi %159, %158 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %161 = buffer %160, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %162 = xori %156, %161 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %163 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %164 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %165 = xori %164, %163 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %166:3 = fork [3] %165 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %167 = addi %44#4, %70 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %168 = buffer %80#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %169 = shrui %166#2, %168 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %170:3 = fork [3] %169 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %171 = trunci %170#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %172 = constant %84#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i3>
    %174 = andi %171, %173 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %175 = extui %174 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %176 = shli %166#1, %175 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %177 = buffer %50#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %178 = shrui %177, %170#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %179 = buffer %176, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %180 = xori %179, %178 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %181 = buffer %77#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %182 = xori %170#1, %181 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %183 = shrsi %166#0, %182 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %184 = xori %180, %183 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %185 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %186 = xori %184, %185 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %188:3 = fork [3] %187 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %189 = buffer %44#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %190 = addi %189, %68 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %191 = buffer %80#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %192 = shrui %188#2, %191 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %193:3 = fork [3] %192 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %194 = trunci %193#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %195 = buffer %84#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <>
    %196 = constant %195 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %197 = andi %194, %196 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %198 = extui %197 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %199 = shli %188#1, %198 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %200 = buffer %50#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %201 = shrui %200, %193#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %202 = xori %199, %201 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %203 = buffer %77#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %204 = buffer %193#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %205 = xori %204, %203 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %206 = buffer %188#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %207 = shrsi %206, %205 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %208 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %209 = xori %208, %207 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %210 = xori %209, %190 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %211:3 = fork [3] %210 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %212 = buffer %44#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %213 = addi %212, %66 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %214 = buffer %80#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %215 = shrui %211#2, %214 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %216:3 = fork [3] %215 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %217 = trunci %216#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %218 = constant %84#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %219 = buffer %218, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i3>
    %220 = andi %217, %219 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %221 = extui %220 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %222 = shli %211#1, %221 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %223 = buffer %50#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %224 = shrui %223, %216#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %225 = xori %222, %224 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %226 = buffer %77#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %227 = xori %216#1, %226 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %228 = shrsi %211#0, %227 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %229 = xori %225, %228 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %230 = xori %229, %213 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %232:3 = fork [3] %231 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %233 = buffer %44#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %234 = buffer %85, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %235 = addi %233, %234 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %236 = buffer %80#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %237 = shrui %232#2, %236 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %238:3 = fork [3] %237 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %239 = trunci %238#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %240 = buffer %84#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <>
    %241 = constant %240 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %242 = andi %239, %241 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %243 = extui %242 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %244 = shli %232#1, %243 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %245 = buffer %50#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %246 = shrui %245, %238#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %247 = xori %244, %246 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %248 = buffer %77#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %249 = xori %238#1, %248 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %250 = shrsi %232#0, %249 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %251 = xori %247, %250 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %252 = xori %251, %235 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %253 = addi %44#0, %64 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %254:2 = fork [2] %253 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %255 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %257 = buffer %254#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %258 = cmpi ne, %257, %256 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %259:7 = fork [7] %258 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %260 = buffer %254#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %262 = buffer %259#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i1>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %263, %261 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %264 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %265 = buffer %259#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %265, %264 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %266 = buffer %50#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %259#4, %266 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %259#0, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %267 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %259#3, %268 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %269 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %259#2, %270 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %271 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_30, %falseResult_31 = cond_br %259#1, %272 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %273 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %274 = constant %273 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %275 = addi %falseResult_29, %274 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %276:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %277 = mux %283#1 [%23#0, %276#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %278 = mux %283#2 [%23#1, %275] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %279 = mux %283#3 [%25, %276#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %280 = mux %283#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %281 = mux %283#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %282:2 = fork [2] %281 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %283:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %284:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %285 = constant %284#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %286 = cmpi ne, %282#1, %285 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %287:7 = fork [7] %286 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %287#1, %278 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %287#2, %279 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %288 = constant %284#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %287#6, %288 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %289 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %287#3, %280 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %287#0, %282#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %287#4, %284#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %287#5, %277 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %290 = mux %308#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i32>
    %292 = buffer %291, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i32>
    %293:2 = fork [2] %292 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %294 = mux %308#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i32>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i32>
    %297:3 = fork [3] %296 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %298 = mux %308#3 [%289, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %299 = mux %308#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i32>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i32>
    %302:2 = fork [2] %301 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %303 = mux %308#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i3>
    %305 = buffer %304, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer83"} : <i3>
    %306:2 = fork [2] %305 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %307 = extui %306#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %308:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %309 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %310 = constant %309 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %311:2 = fork [2] %310 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %312 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %313 = constant %312 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %314 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %315 = constant %314 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %316 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %317 = shrui %297#2, %315 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %318:3 = fork [3] %317 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %319 = trunci %318#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %320 = constant %316 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %321 = andi %319, %320 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %322 = extui %321 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %323 = shli %297#1, %322 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %324 = shrui %302#1, %318#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %325 = xori %323, %324 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %326 = xori %318#1, %313 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %327 = shrsi %297#0, %326 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %328 = xori %325, %327 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %329 = xori %328, %293#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %330 = addi %293#0, %311#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %331 = buffer %298, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <i32>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i32>
    %333 = addi %332, %311#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %334:2 = fork [2] %333 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %335 = cmpi ne, %334#1, %307 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %336:6 = fork [6] %335 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %336#5, %330 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %336#4, %329 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %336#3, %334#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %336#2, %302#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %336#0, %306#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %337 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer84"} : <>
    %338 = buffer %337, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer85"} : <>
    %trueResult_60, %falseResult_61 = cond_br %336#1, %338 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %339 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %339, %0#1 : <i32>, <>
  }
}

