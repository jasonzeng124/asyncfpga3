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
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %11:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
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
    %trueResult_12, %falseResult_13 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %20#4, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %20#3, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %26:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %28:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -4 : i32} : <>, <i32>
    %34 = subi %falseResult_17, %27 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = addi %35#1, %33 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %37 = shrui %36, %31#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = shli %37, %31#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %39 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %41 = constant %28#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %43 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %45 = mux %67#1 [%40, %44] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %46:5 = fork [5] %45 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %47 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %49 = mux %67#2 [%42, %48] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %50:3 = fork [3] %49 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %51 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %53 = mux %67#3 [%falseResult_11, %52] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %54:5 = fork [5] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i2>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i2>
    %57 = mux %67#0 [%26#0, %56] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %58 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %60 = mux %67#4 [%35#0, %59] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %62 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %64 = mux %67#5 [%38, %63] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <>
    %result, %index = control_merge [%28#2, %66]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %67:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 31 : i32} : <>, <i32>
    %74:4 = fork [4] %73 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %76:4 = fork [4] %75 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 27 : i32} : <>, <i32>
    %79:4 = fork [4] %78 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %84 = shrui %50#2, %79#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %85:3 = fork [3] %84 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %86 = trunci %85#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %87 = constant %76#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %88 = andi %86, %87 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %89 = extui %88 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %90 = shli %50#1, %89 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %91 = shrui %54#4, %85#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %92 = xori %90, %91 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %93 = xori %85#1, %74#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %94 = shrsi %50#0, %93 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %95 = xori %92, %94 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %96 = xori %95, %46#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %97:3 = fork [3] %96 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %98 = addi %46#3, %71 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %99 = shrui %97#2, %79#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %100:3 = fork [3] %99 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %101 = trunci %100#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %102 = constant %76#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %103 = andi %101, %102 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %104 = extui %103 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %105 = shli %97#1, %104 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %106 = shrui %54#3, %100#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %107 = xori %105, %106 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %108 = xori %100#1, %74#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %109 = shrsi %97#0, %108 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %110 = xori %107, %109 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %111 = xori %110, %98 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %112:3 = fork [3] %111 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %113 = addi %46#2, %81 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %114 = shrui %112#2, %79#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %115:3 = fork [3] %114 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %116 = trunci %115#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %117 = constant %76#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %118 = andi %116, %117 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %119 = extui %118 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %120 = shli %112#1, %119 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %121 = shrui %54#2, %115#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %122 = xori %120, %121 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %123 = xori %115#1, %74#1 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %124 = shrsi %112#0, %123 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %125 = xori %122, %124 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %126 = xori %125, %113 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %127:3 = fork [3] %126 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %128 = addi %46#1, %83 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %129 = shrui %127#2, %79#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %130:3 = fork [3] %129 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %131 = trunci %130#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %132 = constant %76#3 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = -1 : i3} : <>, <i3>
    %133 = andi %131, %132 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %134 = extui %133 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %135 = shli %127#1, %134 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %136 = shrui %54#1, %130#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %137 = xori %135, %136 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %138 = xori %130#1, %74#0 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %139 = shrsi %127#0, %138 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %140 = xori %137, %139 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %141 = xori %140, %128 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %142 = addi %46#0, %69 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %144 = cmpi ne, %143#1, %61#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %145:7 = fork [7] %144 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %145#6, %143#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %145#5, %141 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %145#4, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %145#0, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %145#3, %61#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %145#2, %64 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %145#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %146 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %147 = constant %146 {handshake.bb = 4 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %148 = addi %falseResult_29, %147 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %149:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i32>
    %150 = mux %156#1 [%23#0, %149#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %151 = mux %156#2 [%23#1, %148] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %152 = mux %156#3 [%25, %149#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = mux %156#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = mux %156#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %155:2 = fork [2] %154 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i2>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %156:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %157:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <>
    %158 = constant %157#0 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 0 : i2} : <>, <i2>
    %159 = cmpi ne, %155#1, %158 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %160:7 = fork [7] %159 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %160#1, %151 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %160#2, %152 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %161 = constant %157#1 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %160#6, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %162 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %160#3, %153 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %160#0, %155#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink15"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %160#4, %157#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %160#5, %150 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %163 = mux %175#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %164:2 = fork [2] %163 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i32>
    %165 = mux %175#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %166:3 = fork [3] %165 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %167 = mux %175#3 [%162, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = mux %175#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %169:2 = fork [2] %168 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %170 = mux %175#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i2>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i2>
    %173:2 = fork [2] %172 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i2>
    %174 = extui %173#1 {handshake.bb = 6 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %175:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %176 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %177 = constant %176 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %178:2 = fork [2] %177 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %179 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %180 = constant %179 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 31 : i32} : <>, <i32>
    %181 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %182 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %183 = constant %182 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 27 : i32} : <>, <i32>
    %184 = shrui %166#2, %183 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %185:3 = fork [3] %184 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %186 = trunci %185#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %187 = constant %181 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = -1 : i3} : <>, <i3>
    %188 = andi %186, %187 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i3>
    %189 = extui %188 {handshake.bb = 6 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %190 = shli %166#1, %189 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %191 = shrui %169#1, %185#2 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i32>
    %192 = xori %190, %191 {handshake.bb = 6 : ui32, handshake.name = "xori16"} : <i32>
    %193 = xori %185#1, %180 {handshake.bb = 6 : ui32, handshake.name = "xori17"} : <i32>
    %194 = shrsi %166#0, %193 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %195 = xori %192, %194 {handshake.bb = 6 : ui32, handshake.name = "xori18"} : <i32>
    %196 = xori %195, %164#1 {handshake.bb = 6 : ui32, handshake.name = "xori19"} : <i32>
    %197 = addi %164#0, %178#1 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %198 = addi %167, %178#0 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i32>
    %202 = cmpi ne, %201#1, %174 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %203:6 = fork [6] %202 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i1>
    %204 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %203#5, %205 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %206 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %203#4, %207 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %203#3, %201#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %208 = buffer %169#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %203#2, %209 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %203#0, %173#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_59 {handshake.name = "sink20"} : <i2>
    %210 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_60, %falseResult_61 = cond_br %203#1, %211 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %212 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %212, %0#1 : <i32>, <>
  }
}

