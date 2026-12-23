module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %43 = mux %61#1 [%40, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %46:9 = fork [9] %45 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %47 = mux %61#2 [%42, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %50:3 = fork [3] %49 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %51 = mux %61#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %54:9 = fork [9] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = mux %61#0 [%26#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %56 = mux %61#4 [%35#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %60 = mux %61#5 [%38, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%28#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %61:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %76:8 = fork [8] %75 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %79:8 = fork [8] %78 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %83:9 = fork [9] %82 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %84 = constant %83#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %85 = shrui %50#2, %79#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %86:3 = fork [3] %85 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %87 = trunci %86#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %88 = constant %83#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %89 = andi %87, %88 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %90 = extui %89 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %91 = shli %50#1, %90 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %92 = shrui %54#8, %86#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %93 = xori %91, %92 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %94 = xori %86#1, %76#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %95 = shrsi %50#0, %94 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %96 = xori %93, %95 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %97 = xori %96, %46#8 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %98:3 = fork [3] %97 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %99 = addi %46#7, %73 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %100 = shrui %98#2, %79#6 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %102 = trunci %101#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %103 = constant %83#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %104 = andi %102, %103 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %105 = extui %104 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %106 = shli %98#1, %105 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %107 = shrui %54#7, %101#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %108 = xori %106, %107 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %109 = xori %101#1, %76#6 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %110 = shrsi %98#0, %109 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %111 = xori %108, %110 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %112 = xori %111, %99 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %113:3 = fork [3] %112 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %114 = addi %46#6, %71 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %115 = shrui %113#2, %79#5 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %116:3 = fork [3] %115 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %117 = trunci %116#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %118 = constant %83#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %119 = andi %117, %118 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %120 = extui %119 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %121 = shli %113#1, %120 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %122 = shrui %54#6, %116#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %123 = xori %121, %122 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %124 = xori %116#1, %76#5 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %125 = shrsi %113#0, %124 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %126 = xori %123, %125 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %127 = xori %126, %114 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %128:3 = fork [3] %127 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %129 = addi %46#5, %81 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %130 = shrui %128#2, %79#4 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %131:3 = fork [3] %130 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %132 = trunci %131#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %133 = constant %83#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %134 = andi %132, %133 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %135 = extui %134 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %136 = shli %128#1, %135 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %137 = shrui %54#5, %131#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %138 = xori %136, %137 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %139 = xori %131#1, %76#4 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %140 = shrsi %128#0, %139 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %141 = xori %138, %140 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %142 = xori %141, %129 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %143:3 = fork [3] %142 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %144 = addi %46#4, %69 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %145 = shrui %143#2, %79#3 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %146:3 = fork [3] %145 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %147 = trunci %146#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %148 = constant %83#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %149 = andi %147, %148 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %150 = extui %149 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %151 = shli %143#1, %150 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %152 = shrui %54#4, %146#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %153 = xori %151, %152 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %154 = xori %146#1, %76#3 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %155 = shrsi %143#0, %154 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %156 = xori %153, %155 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %157 = xori %156, %144 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %158:3 = fork [3] %157 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %159 = addi %46#3, %67 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %160 = shrui %158#2, %79#2 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %161:3 = fork [3] %160 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %162 = trunci %161#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %163 = constant %83#5 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %164 = andi %162, %163 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %165 = extui %164 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %166 = shli %158#1, %165 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %167 = shrui %54#3, %161#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %168 = xori %166, %167 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %169 = xori %161#1, %76#2 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %170 = shrsi %158#0, %169 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %171 = xori %168, %170 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %172 = xori %171, %159 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %173:3 = fork [3] %172 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %174 = addi %46#2, %65 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %175 = shrui %173#2, %79#1 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %176:3 = fork [3] %175 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %177 = trunci %176#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %178 = constant %83#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %179 = andi %177, %178 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %180 = extui %179 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %181 = shli %173#1, %180 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %182 = shrui %54#2, %176#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %183 = xori %181, %182 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %184 = xori %176#1, %76#1 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %185 = shrsi %173#0, %184 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %186 = xori %183, %185 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %187 = xori %186, %174 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %188:3 = fork [3] %187 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %189 = addi %46#1, %84 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %190 = shrui %188#2, %79#0 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %191:3 = fork [3] %190 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %192 = trunci %191#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %193 = constant %83#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %194 = andi %192, %193 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %195 = extui %194 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %196 = shli %188#1, %195 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %197 = shrui %54#1, %191#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %198 = xori %196, %197 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %199 = xori %191#1, %76#0 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %200 = shrsi %188#0, %199 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %201 = xori %198, %200 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %202 = xori %201, %189 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %203 = addi %46#0, %63 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %204:2 = fork [2] %203 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %205 = cmpi ne, %204#1, %59#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %206:7 = fork [7] %205 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %206#6, %204#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %206#5, %202 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %206#4, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %207 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i3>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %206#0, %208 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_26, %falseResult_27 = cond_br %206#3, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %209 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %206#2, %210 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %211 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_30, %falseResult_31 = cond_br %206#1, %211 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %212 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %213 = constant %212 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %214 = addi %falseResult_29, %213 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %215:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %216 = mux %222#1 [%23#0, %215#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %217 = mux %222#2 [%23#1, %214] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %218 = mux %222#3 [%25, %215#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %219 = mux %222#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %220 = mux %222#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %221:2 = fork [2] %220 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %222:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %223:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %224 = constant %223#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %225 = cmpi ne, %221#1, %224 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %226:7 = fork [7] %225 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %226#1, %217 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %226#2, %218 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %227 = constant %223#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %226#6, %227 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %228 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %226#3, %219 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %226#0, %221#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %226#4, %223#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %226#5, %216 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %229 = mux %247#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %232:2 = fork [2] %231 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %233 = mux %247#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i32>
    %236:3 = fork [3] %235 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %237 = mux %247#3 [%228, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %238 = mux %247#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %241:2 = fork [2] %240 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %242 = mux %247#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i3>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i3>
    %245:2 = fork [2] %244 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %246 = extui %245#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %247:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %248 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %249 = constant %248 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %250:2 = fork [2] %249 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %251 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %252 = constant %251 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %253 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %254 = constant %253 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %255 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %256 = shrui %236#2, %254 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %257:3 = fork [3] %256 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %258 = trunci %257#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %259 = constant %255 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %260 = andi %258, %259 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %261 = extui %260 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %262 = shli %236#1, %261 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %263 = shrui %241#1, %257#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %264 = xori %262, %263 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %265 = xori %257#1, %252 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %266 = shrsi %236#0, %265 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %267 = xori %264, %266 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %268 = xori %267, %232#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %269 = addi %232#0, %250#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %270 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i32>
    %272 = addi %271, %250#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %273:2 = fork [2] %272 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %274 = cmpi ne, %273#1, %246 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %275:6 = fork [6] %274 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %275#5, %269 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %275#4, %268 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %275#3, %273#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %275#2, %241#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %275#0, %245#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %276 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_60, %falseResult_61 = cond_br %275#1, %276 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %277 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %277, %0#1 : <i32>, <>
  }
}

