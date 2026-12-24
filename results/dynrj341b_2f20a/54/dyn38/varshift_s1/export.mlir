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
    %43 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %44 = mux %64#1 [%40, %43] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %46:9 = fork [9] %45 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %47 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %48 = mux %64#2 [%42, %47] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %50:3 = fork [3] %49 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %51 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %52 = mux %64#3 [%falseResult_11, %51] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %54:9 = fork [9] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i3>
    %56 = mux %64#0 [%26#0, %55] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %57 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %58 = mux %64#4 [%35#0, %57] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %61 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %62 = mux %64#5 [%38, %61] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %result, %index = control_merge [%28#2, %63]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %64:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %79:8 = fork [8] %78 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %82:8 = fork [8] %81 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %86:9 = fork [9] %85 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %87 = constant %86#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %88 = shrui %50#2, %82#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %89:3 = fork [3] %88 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %90 = trunci %89#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %91 = constant %86#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %92 = andi %90, %91 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %93 = extui %92 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %94 = shli %50#1, %93 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %95 = shrui %54#8, %89#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %96 = xori %94, %95 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %97 = xori %89#1, %79#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %98 = shrsi %50#0, %97 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %99 = xori %96, %98 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %100 = xori %99, %46#8 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %102 = addi %46#7, %76 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %103 = shrui %101#2, %82#6 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %105 = trunci %104#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %106 = constant %86#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %107 = andi %105, %106 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %108 = extui %107 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %109 = shli %101#1, %108 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %110 = shrui %54#7, %104#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %111 = xori %109, %110 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %112 = xori %104#1, %79#6 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %113 = shrsi %101#0, %112 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %114 = xori %111, %113 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %115 = xori %114, %102 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %116:3 = fork [3] %115 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %117 = addi %46#6, %74 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %118 = shrui %116#2, %82#5 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %119:3 = fork [3] %118 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %120 = trunci %119#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %121 = constant %86#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %122 = andi %120, %121 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %123 = extui %122 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %124 = shli %116#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %125 = shrui %54#6, %119#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %126 = xori %124, %125 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %127 = xori %119#1, %79#5 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %128 = shrsi %116#0, %127 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %129 = xori %126, %128 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %130 = xori %129, %117 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %131:3 = fork [3] %130 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %132 = addi %46#5, %84 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %133 = shrui %131#2, %82#4 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %134:3 = fork [3] %133 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %135 = trunci %134#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %136 = constant %86#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %137 = andi %135, %136 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %138 = extui %137 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %139 = shli %131#1, %138 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %140 = shrui %54#5, %134#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %141 = xori %139, %140 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %142 = xori %134#1, %79#4 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %143 = shrsi %131#0, %142 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %144 = xori %141, %143 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %145 = xori %144, %132 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %146:3 = fork [3] %145 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %147 = addi %46#4, %72 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %148 = shrui %146#2, %82#3 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %149:3 = fork [3] %148 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %150 = trunci %149#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %151 = constant %86#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %152 = andi %150, %151 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %153 = extui %152 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %154 = shli %146#1, %153 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %155 = shrui %54#4, %149#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %156 = xori %154, %155 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %157 = xori %149#1, %79#3 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %158 = shrsi %146#0, %157 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %159 = xori %156, %158 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %160 = xori %159, %147 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %161:3 = fork [3] %160 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %162 = addi %46#3, %70 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %163 = shrui %161#2, %82#2 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %164:3 = fork [3] %163 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %165 = trunci %164#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %166 = constant %86#5 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %167 = andi %165, %166 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %168 = extui %167 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %169 = shli %161#1, %168 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %170 = shrui %54#3, %164#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %171 = xori %169, %170 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %172 = xori %164#1, %79#2 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %173 = shrsi %161#0, %172 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %174 = xori %171, %173 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %175 = xori %174, %162 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %176:3 = fork [3] %175 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %177 = addi %46#2, %68 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %178 = shrui %176#2, %82#1 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %179:3 = fork [3] %178 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %180 = trunci %179#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %181 = constant %86#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %182 = andi %180, %181 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %183 = extui %182 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %184 = shli %176#1, %183 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %185 = shrui %54#2, %179#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %186 = xori %184, %185 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %187 = xori %179#1, %79#1 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %188 = shrsi %176#0, %187 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %189 = xori %186, %188 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %190 = xori %189, %177 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %191:3 = fork [3] %190 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %192 = addi %46#1, %87 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %193 = shrui %191#2, %82#0 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %194:3 = fork [3] %193 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %195 = trunci %194#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %196 = constant %86#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %197 = andi %195, %196 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %198 = extui %197 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %199 = shli %191#1, %198 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %200 = shrui %54#1, %194#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %201 = xori %199, %200 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %202 = xori %194#1, %79#0 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %203 = shrsi %191#0, %202 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %204 = xori %201, %203 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %205 = xori %204, %192 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %206 = addi %46#0, %66 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %208 = cmpi ne, %207#1, %60#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %209:7 = fork [7] %208 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %209#6, %207#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %209#5, %205 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %209#4, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %210 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %209#0, %210 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_26, %falseResult_27 = cond_br %209#3, %60#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %211 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %209#2, %211 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %209#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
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
    %229 = mux %244#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %231:2 = fork [2] %230 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %232 = mux %244#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i32>
    %234:3 = fork [3] %233 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %235 = mux %244#3 [%228, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %236 = mux %244#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %239 = mux %244#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i3>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i3>
    %242:2 = fork [2] %241 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %243 = extui %242#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %244:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %245 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %246 = constant %245 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %247:2 = fork [2] %246 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %248 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %249 = constant %248 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %250 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %251 = constant %250 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %252 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %253 = shrui %234#2, %251 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %254:3 = fork [3] %253 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %255 = trunci %254#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %256 = constant %252 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %257 = andi %255, %256 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %258 = extui %257 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %259 = shli %234#1, %258 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %260 = shrui %238#1, %254#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %261 = xori %259, %260 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %262 = xori %254#1, %249 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %263 = shrsi %234#0, %262 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %264 = xori %261, %263 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %265 = xori %264, %231#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %266 = buffer %231#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %267 = addi %266, %247#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %268 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i32>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i32>
    %270 = addi %269, %247#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %271:2 = fork [2] %270 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %272 = cmpi ne, %271#1, %243 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %273:6 = fork [6] %272 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %273#5, %267 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %274 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %273#4, %274 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %273#3, %271#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %275 = buffer %238#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %273#2, %275 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %273#0, %242#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %276 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <>
    %trueResult_60, %falseResult_61 = cond_br %273#1, %276 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %277 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %277, %0#1 : <i32>, <>
  }
}

