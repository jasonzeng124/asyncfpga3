module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %43 = buffer %trueResult_18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %44 = mux %67#1 [%40, %43] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %47:9 = fork [9] %46 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %48 = buffer %67#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %49 = mux %48 [%42, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %51:3 = fork [3] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = buffer %trueResult_22, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %53 = mux %67#3 [%falseResult_11, %52] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %56:9 = fork [9] %55 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %57 = buffer %trueResult_24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i3>
    %58 = mux %67#0 [%26#0, %57] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %59 = buffer %trueResult_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %60 = mux %67#4 [%35#0, %59] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %64 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %65 = mux %67#5 [%38, %64] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = buffer %trueResult_30, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <>
    %result, %index = control_merge [%28#2, %66]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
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
    %90 = constant %89#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %91 = shrui %51#2, %85#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %92:3 = fork [3] %91 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %93 = trunci %92#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %94 = constant %89#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %95 = andi %93, %94 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %96 = extui %95 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %97 = shli %51#1, %96 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %98 = shrui %56#8, %92#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %99 = xori %97, %98 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %100 = xori %92#1, %82#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %101 = shrsi %51#0, %100 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %102 = xori %99, %101 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %103 = xori %102, %47#8 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %105 = addi %47#7, %79 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %106 = shrui %104#2, %85#6 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %107:3 = fork [3] %106 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %108 = trunci %107#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %109 = constant %89#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %110 = andi %108, %109 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %111 = extui %110 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %112 = shli %104#1, %111 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %113 = shrui %56#7, %107#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %114 = xori %112, %113 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %115 = xori %107#1, %82#6 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %116 = shrsi %104#0, %115 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %117 = xori %114, %116 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %118 = xori %117, %105 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %119:3 = fork [3] %118 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %120 = addi %47#6, %77 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %121 = shrui %119#2, %85#5 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %122:3 = fork [3] %121 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %123 = trunci %122#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %124 = constant %89#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %125 = andi %123, %124 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %126 = extui %125 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %127 = shli %119#1, %126 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %128 = shrui %56#6, %122#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %129 = xori %127, %128 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %130 = xori %122#1, %82#5 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %131 = shrsi %119#0, %130 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %132 = xori %129, %131 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %133 = xori %132, %120 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %135:3 = fork [3] %134 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %136 = buffer %47#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %137 = addi %136, %87 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %138 = buffer %85#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %139 = shrui %135#2, %138 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %140:3 = fork [3] %139 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %141 = trunci %140#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %142 = buffer %89#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <>
    %143 = constant %142 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %144 = andi %141, %143 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %145 = extui %144 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %146 = shli %135#1, %145 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %147 = buffer %56#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %148 = shrui %147, %140#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %149 = xori %146, %148 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %150 = buffer %82#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %151 = xori %140#1, %150 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %152 = shrsi %135#0, %151 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %153 = xori %149, %152 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %154 = xori %153, %137 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %155:3 = fork [3] %154 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %156 = buffer %47#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %157 = addi %156, %75 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %158 = buffer %85#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %159 = shrui %155#2, %158 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %160:3 = fork [3] %159 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %161 = trunci %160#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %162 = constant %89#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %163 = buffer %162, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i3>
    %164 = andi %161, %163 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %165 = extui %164 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %166 = shli %155#1, %165 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %167 = buffer %56#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %168 = shrui %167, %160#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %169 = xori %166, %168 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %170 = buffer %82#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %171 = xori %160#1, %170 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %172 = shrsi %155#0, %171 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %173 = xori %169, %172 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %174 = xori %173, %157 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %175:3 = fork [3] %174 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %176 = buffer %47#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %177 = addi %176, %73 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %178 = buffer %85#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %179 = shrui %175#2, %178 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %180:3 = fork [3] %179 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %181 = trunci %180#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %182 = buffer %89#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <>
    %183 = constant %182 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %184 = andi %181, %183 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %185 = extui %184 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %186 = shli %175#1, %185 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %187 = buffer %56#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %188 = shrui %187, %180#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %189 = xori %186, %188 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %190 = buffer %82#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %191 = xori %180#1, %190 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %192 = shrsi %175#0, %191 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %193 = xori %189, %192 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %194 = xori %193, %177 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %195:3 = fork [3] %194 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %196 = addi %47#2, %71 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %197 = buffer %85#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %198 = shrui %195#2, %197 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %199:3 = fork [3] %198 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %200 = trunci %199#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %201 = constant %89#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %202 = buffer %201, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i3>
    %203 = andi %200, %202 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %204 = extui %203 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %205 = shli %195#1, %204 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %206 = buffer %56#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %207 = shrui %206, %199#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %208 = xori %205, %207 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %209 = buffer %82#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %210 = xori %199#1, %209 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %211 = shrsi %195#0, %210 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %212 = xori %208, %211 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %213 = buffer %196, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %214 = xori %212, %213 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %216:3 = fork [3] %215 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %217 = addi %47#1, %90 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %218 = buffer %85#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %219 = shrui %216#2, %218 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %220:3 = fork [3] %219 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %221 = trunci %220#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %222 = constant %89#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %223 = buffer %222, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i3>
    %224 = andi %221, %223 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %225 = extui %224 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %226 = shli %216#1, %225 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %227 = buffer %56#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %228 = shrui %227, %220#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %229 = xori %226, %228 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %230 = buffer %82#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %231 = xori %220#1, %230 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %232 = shrsi %216#0, %231 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %233 = xori %229, %232 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %234 = buffer %217, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %235 = xori %233, %234 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %236 = addi %47#0, %69 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %238 = cmpi ne, %237#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %239:7 = fork [7] %238 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %239#6, %237#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %240 = buffer %239#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %240, %235 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %239#4, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %241 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i3>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %239#0, %242 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_26, %falseResult_27 = cond_br %239#3, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %243 = buffer %65, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %239#2, %244 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %245 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_30, %falseResult_31 = cond_br %239#1, %245 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %246 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %247 = constant %246 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %248 = addi %falseResult_29, %247 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %249:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %250 = mux %256#1 [%23#0, %249#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %251 = mux %256#2 [%23#1, %248] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %252 = mux %256#3 [%25, %249#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %253 = mux %256#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %254 = mux %256#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %255:2 = fork [2] %254 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %256:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %257:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %258 = constant %257#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %259 = cmpi ne, %255#1, %258 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %260:7 = fork [7] %259 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %260#1, %251 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %260#2, %252 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %261 = constant %257#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %260#6, %261 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %262 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %260#3, %253 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %260#0, %255#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %260#4, %257#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %260#5, %250 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %263 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %264 = mux %283#1 [%trueResult_34, %263] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i32>
    %266:2 = fork [2] %265 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %267 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %268 = mux %283#2 [%trueResult_36, %267] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i32>
    %270:3 = fork [3] %269 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %271 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %272 = mux %283#3 [%262, %271] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %273 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %274 = mux %283#4 [%trueResult_40, %273] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %276:2 = fork [2] %275 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %277 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i3>
    %278 = mux %283#0 [%trueResult_42, %277] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i3>
    %280:2 = fork [2] %279 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %281 = extui %280#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %282 = buffer %trueResult_60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <>
    %result_48, %index_49 = control_merge [%trueResult_44, %282]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %283:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %284 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %285 = constant %284 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %286:2 = fork [2] %285 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %287 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %288 = constant %287 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %289 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %290 = constant %289 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %291 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %292 = shrui %270#2, %290 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %293:3 = fork [3] %292 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %294 = trunci %293#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %295 = constant %291 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %296 = andi %294, %295 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %297 = extui %296 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %298 = shli %270#1, %297 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %299 = shrui %276#1, %293#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %300 = xori %298, %299 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %301 = xori %293#1, %288 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %302 = shrsi %270#0, %301 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %303 = xori %300, %302 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %304 = xori %303, %266#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %305 = addi %266#0, %286#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %306 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %307 = addi %306, %286#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %308:2 = fork [2] %307 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %309 = cmpi ne, %308#1, %281 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %310:6 = fork [6] %309 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %310#5, %305 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %310#4, %304 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %310#3, %308#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %310#2, %276#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %310#0, %280#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %trueResult_60, %falseResult_61 = cond_br %310#1, %result_48 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %311 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %311, %0#1 : <i32>, <>
  }
}

