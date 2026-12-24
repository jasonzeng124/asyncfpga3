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
    %43 = mux %63#1 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %46:9 = fork [9] %45 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %47 = buffer %63#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i1>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i1>
    %49 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %51 = mux %48 [%42, %50] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %52:3 = fork [3] %51 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %53 = mux %63#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %56:9 = fork [9] %55 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %57 = mux %63#0 [%26#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %58 = mux %63#4 [%35#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %62 = mux %63#5 [%38, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%28#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %63:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %78:8 = fork [8] %77 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %81:8 = fork [8] %80 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %85:9 = fork [9] %84 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %86 = constant %85#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %87 = shrui %52#2, %81#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %90 = constant %85#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %91 = andi %89, %90 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %92 = extui %91 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %93 = shli %52#1, %92 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %94 = shrui %56#8, %88#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %95 = xori %93, %94 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %96 = xori %88#1, %78#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %97 = shrsi %52#0, %96 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %98 = xori %95, %97 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %99 = xori %98, %46#8 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %100:3 = fork [3] %99 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %101 = addi %46#7, %75 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %102 = shrui %100#2, %81#6 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %103:3 = fork [3] %102 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %104 = trunci %103#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %105 = constant %85#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %106 = andi %104, %105 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %107 = extui %106 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %108 = shli %100#1, %107 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %109 = shrui %56#7, %103#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %110 = xori %108, %109 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %111 = xori %103#1, %78#6 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %112 = shrsi %100#0, %111 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %113 = xori %110, %112 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %114 = xori %113, %101 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %116:3 = fork [3] %115 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %117 = addi %46#6, %73 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %118 = shrui %116#2, %81#5 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %119:3 = fork [3] %118 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %120 = trunci %119#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %121 = constant %85#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %122 = andi %120, %121 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %123 = extui %122 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %124 = shli %116#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %125 = shrui %56#6, %119#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %126 = xori %124, %125 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %127 = xori %119#1, %78#5 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %128 = shrsi %116#0, %127 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %129 = xori %126, %128 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %130 = xori %129, %117 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %131:3 = fork [3] %130 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %132 = addi %46#5, %83 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %133 = shrui %131#2, %81#4 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %134:3 = fork [3] %133 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %135 = trunci %134#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %136 = constant %85#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %137 = andi %135, %136 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %138 = extui %137 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %139 = shli %131#1, %138 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %140 = shrui %56#5, %134#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %141 = xori %139, %140 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %142 = xori %134#1, %78#4 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %143 = shrsi %131#0, %142 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %144 = xori %141, %143 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %145 = xori %144, %132 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %146:3 = fork [3] %145 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %147 = addi %46#4, %71 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %148 = shrui %146#2, %81#3 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %149:3 = fork [3] %148 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %150 = trunci %149#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %151 = constant %85#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %152 = andi %150, %151 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %153 = extui %152 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %154 = shli %146#1, %153 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %155 = shrui %56#4, %149#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %156 = xori %154, %155 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %157 = xori %149#1, %78#3 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %158 = shrsi %146#0, %157 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %159 = xori %156, %158 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %161 = xori %160, %147 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %162:3 = fork [3] %161 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %163 = addi %46#3, %69 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %164 = shrui %162#2, %81#2 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %165:3 = fork [3] %164 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %166 = trunci %165#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %167 = constant %85#5 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %168 = andi %166, %167 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %169 = extui %168 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %170 = shli %162#1, %169 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %171 = shrui %56#3, %165#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %172 = xori %170, %171 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %173 = xori %165#1, %78#2 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %174 = shrsi %162#0, %173 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %175 = xori %172, %174 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %176 = xori %175, %163 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %177:3 = fork [3] %176 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %178 = addi %46#2, %67 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %179 = shrui %177#2, %81#1 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %180:3 = fork [3] %179 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %181 = trunci %180#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %182 = constant %85#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %183 = andi %181, %182 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %184 = extui %183 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %185 = shli %177#1, %184 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %186 = shrui %56#2, %180#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %187 = xori %185, %186 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %188 = xori %180#1, %78#1 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %189 = shrsi %177#0, %188 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %190 = xori %187, %189 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %192 = xori %191, %178 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %193:3 = fork [3] %192 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %194 = addi %46#1, %86 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %195 = shrui %193#2, %81#0 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %196:3 = fork [3] %195 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %197 = trunci %196#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %198 = constant %85#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %199 = andi %197, %198 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %200 = extui %199 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %201 = shli %193#1, %200 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %202 = shrui %56#1, %196#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %203 = xori %201, %202 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %204 = xori %196#1, %78#0 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %205 = shrsi %193#0, %204 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %206 = xori %203, %205 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %207 = xori %206, %194 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %208 = addi %46#0, %65 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %209:2 = fork [2] %208 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %210 = cmpi ne, %209#1, %61#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %211:7 = fork [7] %210 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %211#6, %209#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %211#5, %207 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %211#4, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %212 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i3>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %211#0, %213 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_26, %falseResult_27 = cond_br %211#3, %61#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %214 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %211#2, %215 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %216 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_30, %falseResult_31 = cond_br %211#1, %217 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %218 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %219 = constant %218 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %220 = addi %falseResult_29, %219 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %221:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %222 = mux %228#1 [%23#0, %221#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %223 = mux %228#2 [%23#1, %220] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %224 = mux %228#3 [%25, %221#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %225 = mux %228#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %226 = mux %228#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %227:2 = fork [2] %226 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %228:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %229:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %230 = constant %229#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %231 = cmpi ne, %227#1, %230 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %232:7 = fork [7] %231 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %232#1, %223 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %232#2, %224 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %233 = constant %229#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %232#6, %233 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %234 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %232#3, %225 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %232#0, %227#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %232#4, %229#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %232#5, %222 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %235 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %237 = mux %257#1 [%trueResult_34, %236] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %238:2 = fork [2] %237 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %239 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %241 = mux %257#2 [%trueResult_36, %240] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %242:3 = fork [3] %241 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %243 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %245 = mux %257#3 [%234, %244] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %246 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i32>
    %248 = mux %257#4 [%trueResult_40, %247] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %249:2 = fork [2] %248 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %250 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i3>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i3>
    %252 = mux %257#0 [%trueResult_42, %251] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %253:2 = fork [2] %252 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %254 = extui %253#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %255 = buffer %trueResult_60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <>
    %result_48, %index_49 = control_merge [%trueResult_44, %256]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %257:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %258 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %259 = constant %258 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %260:2 = fork [2] %259 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %261 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %262 = constant %261 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %263 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %264 = constant %263 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %265 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %266 = shrui %242#2, %264 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %267:3 = fork [3] %266 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %268 = trunci %267#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %269 = constant %265 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %270 = andi %268, %269 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %271 = extui %270 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %272 = shli %242#1, %271 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %273 = shrui %249#1, %267#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %274 = xori %272, %273 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %275 = xori %267#1, %262 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %276 = shrsi %242#0, %275 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %277 = xori %274, %276 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %278 = xori %277, %238#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %279 = addi %238#0, %260#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %280 = addi %245, %260#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %281:2 = fork [2] %280 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %282 = cmpi ne, %281#1, %254 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %283:6 = fork [6] %282 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %283#5, %279 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %283#4, %278 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %283#3, %281#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %283#2, %249#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %283#0, %253#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %trueResult_60, %falseResult_61 = cond_br %283#1, %result_48 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %284 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %284, %0#1 : <i32>, <>
  }
}

