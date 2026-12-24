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
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %11 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %12:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %18 = addi %9#2, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = andi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %20 = cmpi ult, %18, %15 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i1>
    %22:6 = fork [6] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %24 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %26 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %27 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %22#5, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %22#0, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %22#4, %12#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %22#3, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %28:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %30:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -4 : i32} : <>, <i32>
    %36 = subi %falseResult_17, %29 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %38 = addi %37#1, %35 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %39 = shrui %38, %33#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %40 = shli %39, %33#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %41 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %43 = constant %30#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %45 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %47 = mux %69#1 [%42, %46] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %49:5 = fork [5] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = mux %69#2 [%44, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %51:3 = fork [3] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %54 = mux %69#3 [%falseResult_11, %53] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %56:5 = fork [5] %55 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %57 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i2>
    %58 = mux %69#0 [%28#0, %57] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %59 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %61 = mux %69#4 [%37#0, %60] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %64 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %66 = mux %69#5 [%40, %65] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <>
    %result, %index = control_merge [%30#2, %68]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %69:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 31 : i32} : <>, <i32>
    %76:4 = fork [4] %75 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %78:4 = fork [4] %77 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 27 : i32} : <>, <i32>
    %81:4 = fork [4] %80 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %86 = buffer %51#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %87 = shrui %86, %81#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %89 = trunci %88#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %90 = constant %78#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %91 = andi %89, %90 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %92 = extui %91 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %93 = buffer %51#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %94 = shli %93, %92 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %95 = shrui %56#4, %88#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %96 = xori %94, %95 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %97 = xori %88#1, %76#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %98 = buffer %51#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %99 = shrsi %98, %97 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %100 = xori %96, %99 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %101 = xori %100, %49#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %103:3 = fork [3] %102 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %104 = buffer %49#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %105 = addi %104, %73 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %106 = shrui %103#2, %81#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %107:3 = fork [3] %106 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %108 = trunci %107#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %109 = constant %78#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %110 = andi %108, %109 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %111 = extui %110 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %112 = shli %103#1, %111 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %113 = shrui %56#3, %107#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %114 = xori %112, %113 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %115 = xori %107#1, %76#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %116 = shrsi %103#0, %115 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %117 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %118 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %119 = xori %117, %118 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %120 = xori %119, %105 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %121:3 = fork [3] %120 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %122 = addi %49#2, %83 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %123 = shrui %121#2, %81#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %126 = trunci %125#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %127 = constant %78#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %128 = buffer %127, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i3>
    %129 = andi %126, %128 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %130 = extui %129 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %131 = buffer %121#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %132 = shli %131, %130 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %133 = buffer %56#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %134 = shrui %133, %125#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %135 = xori %132, %134 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %136 = buffer %76#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %137 = xori %125#1, %136 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %138 = buffer %121#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %139 = shrsi %138, %137 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %140 = xori %135, %139 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %141 = buffer %122, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %142 = xori %140, %141 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %145 = addi %49#1, %85 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %146 = buffer %81#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %147 = shrui %144#2, %146 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %148:3 = fork [3] %147 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %149 = trunci %148#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %150 = constant %78#3 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = -1 : i3} : <>, <i3>
    %151 = buffer %150, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i3>
    %152 = andi %149, %151 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %153 = extui %152 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %154 = shli %144#1, %153 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %155 = buffer %56#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %156 = shrui %155, %148#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %157 = xori %154, %156 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %158 = buffer %76#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %159 = xori %148#1, %158 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %160 = shrsi %144#0, %159 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %161 = xori %157, %160 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %162 = buffer %145, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %163 = xori %161, %162 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %164 = addi %49#0, %71 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %165:2 = fork [2] %164 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %166 = cmpi ne, %165#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %167:7 = fork [7] %166 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %167#6, %165#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %168 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %170 = buffer %167#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %170, %169 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %167#4, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %171 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %167#0, %171 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %167#3, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %172 = buffer %66, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %167#2, %172 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %173 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_30, %falseResult_31 = cond_br %167#1, %173 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %174 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %175 = constant %174 {handshake.bb = 4 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %176 = addi %falseResult_29, %175 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %177:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i32>
    %178 = mux %185#1 [%25#0, %177#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %179 = mux %185#2 [%25#1, %176] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %180 = mux %185#3 [%27, %177#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %181 = mux %185#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %182 = mux %185#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %183:2 = fork [2] %182 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i2>
    %184 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <>
    %result_32, %index_33 = control_merge [%184, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %185:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %186:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <>
    %187 = constant %186#0 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 0 : i2} : <>, <i2>
    %188 = cmpi ne, %183#1, %187 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i1>
    %190:7 = fork [7] %189 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %190#1, %179 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %190#2, %180 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %191 = constant %186#1 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %190#6, %191 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %192 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %190#3, %181 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %190#0, %183#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink15"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %190#4, %186#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %190#5, %178 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %193 = mux %211#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i32>
    %197 = mux %211#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i32>
    %200:3 = fork [3] %199 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %201 = mux %211#3 [%192, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %202 = mux %211#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i32>
    %205:2 = fork [2] %204 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %206 = mux %211#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i2>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i2>
    %209:2 = fork [2] %208 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i2>
    %210 = extui %209#1 {handshake.bb = 6 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %211:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %212 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %213 = constant %212 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %214:2 = fork [2] %213 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %215 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %216 = constant %215 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 31 : i32} : <>, <i32>
    %217 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %218 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %219 = constant %218 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 27 : i32} : <>, <i32>
    %220 = shrui %200#2, %219 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %221:3 = fork [3] %220 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %222 = trunci %221#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %223 = constant %217 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = -1 : i3} : <>, <i3>
    %224 = andi %222, %223 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i3>
    %225 = extui %224 {handshake.bb = 6 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %226 = shli %200#1, %225 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %227 = shrui %205#1, %221#2 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i32>
    %228 = xori %226, %227 {handshake.bb = 6 : ui32, handshake.name = "xori16"} : <i32>
    %229 = xori %221#1, %216 {handshake.bb = 6 : ui32, handshake.name = "xori17"} : <i32>
    %230 = shrsi %200#0, %229 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %231 = xori %228, %230 {handshake.bb = 6 : ui32, handshake.name = "xori18"} : <i32>
    %232 = xori %231, %196#1 {handshake.bb = 6 : ui32, handshake.name = "xori19"} : <i32>
    %233 = addi %196#0, %214#1 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %234 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i32>
    %236 = addi %235, %214#0 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i32>
    %238 = cmpi ne, %237#1, %210 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %239:6 = fork [6] %238 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %239#5, %233 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %239#4, %232 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %239#3, %237#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %239#2, %205#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %239#0, %209#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_59 {handshake.name = "sink20"} : <i2>
    %240 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <>
    %trueResult_60, %falseResult_61 = cond_br %239#1, %241 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %242 = mux %index_63 [%7, %falseResult_47, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %242, %0#1 : <i32>, <>
  }
}

