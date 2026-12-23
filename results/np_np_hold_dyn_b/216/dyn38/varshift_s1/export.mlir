module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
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
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %12 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#1 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 7 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %21 = addi %10#2, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %23 = cmpi ult, %21, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %24:6 = fork [6] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %25 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %24#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %26 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %28 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %24#2, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %29 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %30 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %24#5, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %24#0, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %24#4, %15#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %24#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %32 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i3>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i3>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i3> to <i32>
    %36 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %38:3 = fork [3] %37 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = -8 : i32} : <>, <i32>
    %44 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %46 = subi %45, %35 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %48 = addi %47#1, %43 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %49 = shrui %48, %41#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %50 = shli %49, %41#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %51 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %52 = extui %51 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %53 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %54 = extui %53 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %55 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %57 = mux %75#1 [%52, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %60:9 = fork [9] %59 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %61 = mux %75#2 [%54, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %65 = mux %75#3 [%56, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %68:9 = fork [9] %67 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %69 = mux %75#0 [%34#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %70 = mux %75#4 [%47#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %74 = mux %75#5 [%50, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%38#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %75:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 6 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 5 : i32} : <>, <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 4 : i32} : <>, <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i32} : <>, <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 1 : i32} : <>, <i32>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = 31 : i32} : <>, <i32>
    %90:8 = fork [8] %89 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %92 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 27 : i32} : <>, <i32>
    %93:8 = fork [8] %92 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %94 = source {handshake.bb = 3 : ui32, handshake.name = "source13"} : <>
    %95 = constant %94 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = 3 : i32} : <>, <i32>
    %96 = source {handshake.bb = 3 : ui32, handshake.name = "source14"} : <>
    %97:9 = fork [9] %96 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %98 = constant %97#8 {handshake.bb = 3 : ui32, handshake.name = "constant31", value = 7 : i32} : <>, <i32>
    %99 = shrui %64#2, %93#7 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %100:3 = fork [3] %99 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %101 = trunci %100#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %102 = constant %97#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %103 = andi %101, %102 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %104 = extui %103 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %105 = shli %64#1, %104 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %106 = shrui %68#8, %100#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %107 = xori %105, %106 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %108 = xori %100#1, %90#7 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %109 = shrsi %64#0, %108 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %110 = xori %107, %109 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %111 = xori %110, %60#8 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %112:3 = fork [3] %111 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %113 = addi %60#7, %87 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %114 = shrui %112#2, %93#6 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %115:3 = fork [3] %114 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %116 = trunci %115#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %117 = constant %97#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %118 = andi %116, %117 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %119 = extui %118 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %120 = shli %112#1, %119 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %121 = shrui %68#7, %115#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %122 = xori %120, %121 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %123 = xori %115#1, %90#6 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %124 = shrsi %112#0, %123 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %125 = xori %122, %124 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %126 = xori %125, %113 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %127:3 = fork [3] %126 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %128 = addi %60#6, %85 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %129 = shrui %127#2, %93#5 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %130:3 = fork [3] %129 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %131 = trunci %130#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %132 = constant %97#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %133 = andi %131, %132 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %134 = extui %133 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %135 = shli %127#1, %134 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %136 = shrui %68#6, %130#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %137 = xori %135, %136 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %138 = xori %130#1, %90#5 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %139 = shrsi %127#0, %138 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %140 = xori %137, %139 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %141 = xori %140, %128 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %142:3 = fork [3] %141 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %143 = addi %60#5, %95 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %144 = shrui %142#2, %93#4 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %145:3 = fork [3] %144 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %146 = trunci %145#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %147 = constant %97#3 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i3} : <>, <i3>
    %148 = andi %146, %147 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %149 = extui %148 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %150 = shli %142#1, %149 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %151 = shrui %68#5, %145#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %152 = xori %150, %151 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %153 = xori %145#1, %90#4 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %154 = shrsi %142#0, %153 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %155 = xori %152, %154 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %156 = xori %155, %143 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %157:3 = fork [3] %156 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %158 = addi %60#4, %83 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %159 = shrui %157#2, %93#3 {handshake.bb = 3 : ui32, handshake.name = "shrui9"} : <i32>
    %160:3 = fork [3] %159 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %161 = trunci %160#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %162 = constant %97#4 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i3} : <>, <i3>
    %163 = andi %161, %162 {handshake.bb = 3 : ui32, handshake.name = "andi5"} : <i3>
    %164 = extui %163 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %165 = shli %157#1, %164 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %166 = shrui %68#4, %160#2 {handshake.bb = 3 : ui32, handshake.name = "shrui10"} : <i32>
    %167 = xori %165, %166 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %168 = xori %160#1, %90#3 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %169 = shrsi %157#0, %168 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %170 = xori %167, %169 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %171 = xori %170, %158 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %172:3 = fork [3] %171 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %173 = addi %60#3, %81 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %174 = shrui %172#2, %93#2 {handshake.bb = 3 : ui32, handshake.name = "shrui11"} : <i32>
    %175:3 = fork [3] %174 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %176 = trunci %175#0 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i32> to <i3>
    %177 = constant %97#5 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = -1 : i3} : <>, <i3>
    %178 = andi %176, %177 {handshake.bb = 3 : ui32, handshake.name = "andi6"} : <i3>
    %179 = extui %178 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %180 = shli %172#1, %179 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %181 = shrui %68#3, %175#2 {handshake.bb = 3 : ui32, handshake.name = "shrui12"} : <i32>
    %182 = xori %180, %181 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %183 = xori %175#1, %90#2 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %184 = shrsi %172#0, %183 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %185 = xori %182, %184 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %186 = xori %185, %173 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %187:3 = fork [3] %186 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %188 = addi %60#2, %79 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %189 = shrui %187#2, %93#1 {handshake.bb = 3 : ui32, handshake.name = "shrui13"} : <i32>
    %190:3 = fork [3] %189 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %191 = trunci %190#0 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i32> to <i3>
    %192 = constant %97#6 {handshake.bb = 3 : ui32, handshake.name = "constant38", value = -1 : i3} : <>, <i3>
    %193 = andi %191, %192 {handshake.bb = 3 : ui32, handshake.name = "andi7"} : <i3>
    %194 = extui %193 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %195 = shli %187#1, %194 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %196 = shrui %68#2, %190#2 {handshake.bb = 3 : ui32, handshake.name = "shrui14"} : <i32>
    %197 = xori %195, %196 {handshake.bb = 3 : ui32, handshake.name = "xori24"} : <i32>
    %198 = xori %190#1, %90#1 {handshake.bb = 3 : ui32, handshake.name = "xori25"} : <i32>
    %199 = shrsi %187#0, %198 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %200 = xori %197, %199 {handshake.bb = 3 : ui32, handshake.name = "xori26"} : <i32>
    %201 = xori %200, %188 {handshake.bb = 3 : ui32, handshake.name = "xori27"} : <i32>
    %202:3 = fork [3] %201 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %203 = addi %60#1, %98 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %204 = shrui %202#2, %93#0 {handshake.bb = 3 : ui32, handshake.name = "shrui15"} : <i32>
    %205:3 = fork [3] %204 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %206 = trunci %205#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i32> to <i3>
    %207 = constant %97#7 {handshake.bb = 3 : ui32, handshake.name = "constant39", value = -1 : i3} : <>, <i3>
    %208 = andi %206, %207 {handshake.bb = 3 : ui32, handshake.name = "andi8"} : <i3>
    %209 = extui %208 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i32>
    %210 = shli %202#1, %209 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %211 = shrui %68#1, %205#2 {handshake.bb = 3 : ui32, handshake.name = "shrui16"} : <i32>
    %212 = xori %210, %211 {handshake.bb = 3 : ui32, handshake.name = "xori28"} : <i32>
    %213 = xori %205#1, %90#0 {handshake.bb = 3 : ui32, handshake.name = "xori29"} : <i32>
    %214 = shrsi %202#0, %213 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %215 = xori %212, %214 {handshake.bb = 3 : ui32, handshake.name = "xori30"} : <i32>
    %216 = xori %215, %203 {handshake.bb = 3 : ui32, handshake.name = "xori31"} : <i32>
    %217 = addi %60#0, %77 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %218:2 = fork [2] %217 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %219 = cmpi ne, %218#1, %73#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %220:7 = fork [7] %219 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %220#6, %218#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %220#5, %216 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %220#4, %68#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %221 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i3>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %220#0, %222 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    %trueResult_26, %falseResult_27 = cond_br %220#3, %73#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %223 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %220#2, %224 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %225 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_30, %falseResult_31 = cond_br %220#1, %226 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %227 = source {handshake.bb = 4 : ui32, handshake.name = "source15"} : <>
    %228 = constant %227 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = 8 : i32} : <>, <i32>
    %229 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %231 = addi %230, %228 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %232 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %234:2 = fork [2] %233 {handshake.bb = 4 : ui32, handshake.name = "fork37"} : <i32>
    %235 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %237 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i3>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i3>
    %239 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <>
    %241 = mux %249#1 [%27#0, %234#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %242 = mux %249#2 [%27#1, %231] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %243 = mux %249#3 [%29, %234#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %244 = mux %249#4 [%trueResult_10, %236] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %245 = mux %249#0 [%trueResult_12, %238] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i3>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i3>
    %248:2 = fork [2] %247 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i3>
    %result_32, %index_33 = control_merge [%trueResult_14, %240]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %249:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %250 = buffer %result_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <>
    %252:3 = fork [3] %251 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <>
    %253 = constant %252#0 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = 0 : i3} : <>, <i3>
    %254 = cmpi ne, %248#1, %253 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %255:7 = fork [7] %254 {handshake.bb = 5 : ui32, handshake.name = "fork41"} : <i1>
    %256 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %255#1, %257 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %258 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %255#2, %259 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %260 = constant %252#1 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %255#6, %260 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %261 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i1> to <i32>
    %262 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %255#3, %263 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %255#0, %248#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink15"} : <i3>
    %trueResult_44, %falseResult_45 = cond_br %255#4, %252#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %264 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %255#5, %265 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %266 = mux %284#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i32>
    %270 = mux %284#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %273:3 = fork [3] %272 {handshake.bb = 6 : ui32, handshake.name = "fork43"} : <i32>
    %274 = mux %284#3 [%261, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %275 = mux %284#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %278:2 = fork [2] %277 {handshake.bb = 6 : ui32, handshake.name = "fork44"} : <i32>
    %279 = mux %284#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i3>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i3>
    %282:2 = fork [2] %281 {handshake.bb = 6 : ui32, handshake.name = "fork45"} : <i3>
    %283 = extui %282#1 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i3> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %284:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork46"} : <i1>
    %285 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %286 = constant %285 {handshake.bb = 6 : ui32, handshake.name = "constant34", value = 1 : i32} : <>, <i32>
    %287:2 = fork [2] %286 {handshake.bb = 6 : ui32, handshake.name = "fork47"} : <i32>
    %288 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %289 = constant %288 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = 31 : i32} : <>, <i32>
    %290 = source {handshake.bb = 6 : ui32, handshake.name = "source18"} : <>
    %291 = constant %290 {handshake.bb = 6 : ui32, handshake.name = "constant36", value = 27 : i32} : <>, <i32>
    %292 = source {handshake.bb = 6 : ui32, handshake.name = "source19"} : <>
    %293 = shrui %273#2, %291 {handshake.bb = 6 : ui32, handshake.name = "shrui17"} : <i32>
    %294:3 = fork [3] %293 {handshake.bb = 6 : ui32, handshake.name = "fork48"} : <i32>
    %295 = trunci %294#0 {handshake.bb = 6 : ui32, handshake.name = "trunci9"} : <i32> to <i3>
    %296 = constant %292 {handshake.bb = 6 : ui32, handshake.name = "constant42", value = -1 : i3} : <>, <i3>
    %297 = andi %295, %296 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i3>
    %298 = extui %297 {handshake.bb = 6 : ui32, handshake.name = "extui16"} : <i3> to <i32>
    %299 = shli %273#1, %298 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %300 = shrui %278#1, %294#2 {handshake.bb = 6 : ui32, handshake.name = "shrui18"} : <i32>
    %301 = xori %299, %300 {handshake.bb = 6 : ui32, handshake.name = "xori32"} : <i32>
    %302 = xori %294#1, %289 {handshake.bb = 6 : ui32, handshake.name = "xori33"} : <i32>
    %303 = shrsi %273#0, %302 {handshake.bb = 6 : ui32, handshake.name = "shrsi8"} : <i32>
    %304 = xori %301, %303 {handshake.bb = 6 : ui32, handshake.name = "xori34"} : <i32>
    %305 = xori %304, %269#1 {handshake.bb = 6 : ui32, handshake.name = "xori35"} : <i32>
    %306 = addi %269#0, %287#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %307 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %309 = addi %308, %287#0 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %310:2 = fork [2] %309 {handshake.bb = 6 : ui32, handshake.name = "fork49"} : <i32>
    %311 = cmpi ne, %310#1, %283 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %312:6 = fork [6] %311 {handshake.bb = 6 : ui32, handshake.name = "fork50"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %312#5, %306 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %312#4, %305 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %312#3, %310#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %312#2, %278#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %312#0, %282#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_59 {handshake.name = "sink20"} : <i3>
    %313 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <>
    %trueResult_60, %falseResult_61 = cond_br %312#1, %314 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %315 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %316 = buffer %result_62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer64"} : <>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer65"} : <>
    sink %317 {handshake.name = "sink21"} : <>
    %318 = buffer %315, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer62"} : <i32>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer63"} : <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %319, %0#1 : <i32>, <>
  }
}

