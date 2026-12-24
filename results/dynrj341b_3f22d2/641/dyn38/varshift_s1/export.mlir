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
    %7 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer68"} : <i31>
    %8 = extui %7 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %9 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %13 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %14 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %19 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %22 = addi %11#2, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %23 = andi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %24 = cmpi ult, %22, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i1>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i1>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %28 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %29 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %31 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %27#2, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %32 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %33 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %27#5, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %35 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i2>
    %trueResult_12, %falseResult_13 = cond_br %27#0, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %27#4, %16#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %27#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %36 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i2>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %38 = extui %37#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %39:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -4 : i32} : <>, <i32>
    %45 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i32>
    %46 = subi %45, %38 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %49 = addi %48#1, %44 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %50 = shrui %49, %42#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %51 = shli %50, %42#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %52 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %53 = extui %52 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %54 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %55 = extui %54 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %56 = mux %74#1 [%53, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %59:5 = fork [5] %58 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %60 = mux %74#2 [%55, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %63:3 = fork [3] %62 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %64 = mux %74#3 [%falseResult_11, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %67:5 = fork [5] %66 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %68 = mux %74#0 [%37#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %69 = mux %74#4 [%48#0, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %73 = mux %74#5 [%51, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%39#2, %trueResult_30]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %74:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 31 : i32} : <>, <i32>
    %81:4 = fork [4] %80 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %83:4 = fork [4] %82 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 27 : i32} : <>, <i32>
    %86:4 = fork [4] %85 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %91 = shrui %63#2, %86#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %94:3 = fork [3] %93 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %95 = trunci %94#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %96 = constant %83#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %97 = andi %95, %96 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %98 = extui %97 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %99 = shli %63#1, %98 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %100 = shrui %67#4, %94#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %101 = xori %99, %100 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %102 = xori %94#1, %81#3 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %103 = shrsi %63#0, %102 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %104 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %106 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %107 = xori %105, %106 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %108 = xori %107, %59#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %111:3 = fork [3] %110 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %112 = addi %59#3, %78 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %113 = shrui %111#2, %86#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %114:3 = fork [3] %113 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %115 = trunci %114#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %116 = constant %83#1 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %117 = andi %115, %116 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %118 = extui %117 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %119 = shli %111#1, %118 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %120 = shrui %67#3, %114#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %121 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %122 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %123 = xori %121, %122 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %124 = xori %114#1, %81#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %125 = shrsi %111#0, %124 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %126 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %128 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %130 = xori %127, %129 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %131 = xori %130, %112 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %133:3 = fork [3] %132 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %134 = addi %59#2, %88 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %135 = shrui %133#2, %86#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %138:3 = fork [3] %137 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %139 = trunci %138#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %140 = constant %83#2 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i3} : <>, <i3>
    %141 = andi %139, %140 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i3>
    %142 = extui %141 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %143 = shli %133#1, %142 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %144 = shrui %67#2, %138#2 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %146 = xori %143, %145 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %147 = xori %138#1, %81#1 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %148 = shrsi %133#0, %147 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %149 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %151 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %153 = xori %150, %152 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %154 = xori %153, %134 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %157:3 = fork [3] %156 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %158 = addi %59#1, %90 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %159 = shrui %157#2, %86#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %160:3 = fork [3] %159 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %161 = trunci %160#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i3>
    %162 = constant %83#3 {handshake.bb = 3 : ui32, handshake.name = "constant32", value = -1 : i3} : <>, <i3>
    %163 = andi %161, %162 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i3>
    %164 = extui %163 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i3> to <i32>
    %165 = shli %157#1, %164 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %166 = shrui %67#1, %160#2 {handshake.bb = 3 : ui32, handshake.name = "shrui8"} : <i32>
    %167 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %168 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %169 = xori %167, %168 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %170 = xori %160#1, %81#0 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %171 = shrsi %157#0, %170 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %172 = buffer %169, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %174 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %176 = xori %173, %175 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %177 = xori %176, %158 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %178 = addi %59#0, %76 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %180 = cmpi ne, %179#1, %72#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i1>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i1>
    %183:7 = fork [7] %182 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %183#6, %179#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %184 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %183#5, %184 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %183#4, %67#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %185 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i2>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %183#0, %186 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %183#3, %72#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink9"} : <i32>
    %187 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %183#2, %188 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %189 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <>
    %trueResult_30, %falseResult_31 = cond_br %183#1, %190 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %191 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %192 = constant %191 {handshake.bb = 4 : ui32, handshake.name = "constant26", value = 4 : i32} : <>, <i32>
    %193 = addi %falseResult_29, %192 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %194:2 = fork [2] %falseResult_21 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i32>
    %195 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer81"} : <i32>
    %196 = mux %202#1 [%30#0, %194#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %197 = mux %202#2 [%30#1, %195] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %198 = mux %202#3 [%32, %194#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %199 = mux %202#4 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = mux %202#0 [%trueResult_12, %falseResult_25] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %201:2 = fork [2] %200 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i2>
    %result_32, %index_33 = control_merge [%trueResult_14, %falseResult_31]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %202:5 = fork [5] %index_33 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %203:3 = fork [3] %result_32 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <>
    %204 = buffer %203#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <>
    %205 = constant %204 {handshake.bb = 5 : ui32, handshake.name = "constant33", value = 0 : i2} : <>, <i2>
    %206 = buffer %201#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <i2>
    %207 = cmpi ne, %206, %205 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i1>
    %209:7 = fork [7] %208 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %209#1, %197 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %209#2, %198 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink12"} : <i32>
    %210 = constant %203#1 {handshake.bb = 5 : ui32, handshake.name = "constant34", value = false} : <>, <i1>
    %trueResult_38, %falseResult_39 = cond_br %209#6, %210 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    sink %falseResult_39 {handshake.name = "sink13"} : <i1>
    %211 = extui %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_40, %falseResult_41 = cond_br %209#3, %199 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %209#0, %201#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink15"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %209#4, %203#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_46, %falseResult_47 = cond_br %209#5, %196 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %212 = mux %227#1 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i32>
    %215:2 = fork [2] %214 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i32>
    %216 = mux %227#2 [%trueResult_36, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %219:3 = fork [3] %218 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %220 = mux %227#3 [%211, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %221 = mux %227#4 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %223:2 = fork [2] %222 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %224 = mux %227#0 [%trueResult_42, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %225:2 = fork [2] %224 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i2>
    %226 = extui %225#1 {handshake.bb = 6 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_48, %index_49 = control_merge [%trueResult_44, %trueResult_60]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %227:5 = fork [5] %index_49 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %228 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %229 = constant %228 {handshake.bb = 6 : ui32, handshake.name = "constant28", value = 1 : i32} : <>, <i32>
    %230:2 = fork [2] %229 {handshake.bb = 6 : ui32, handshake.name = "fork39"} : <i32>
    %231 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %232 = constant %231 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 31 : i32} : <>, <i32>
    %233 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %234 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %235 = constant %234 {handshake.bb = 6 : ui32, handshake.name = "constant31", value = 27 : i32} : <>, <i32>
    %236 = shrui %219#2, %235 {handshake.bb = 6 : ui32, handshake.name = "shrui9"} : <i32>
    %237:3 = fork [3] %236 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i32>
    %238 = trunci %237#0 {handshake.bb = 6 : ui32, handshake.name = "trunci5"} : <i32> to <i3>
    %239 = constant %233 {handshake.bb = 6 : ui32, handshake.name = "constant35", value = -1 : i3} : <>, <i3>
    %240 = andi %238, %239 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i3>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i3>
    %242 = extui %241 {handshake.bb = 6 : ui32, handshake.name = "extui12"} : <i3> to <i32>
    %243 = shli %219#1, %242 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %244 = shrui %223#1, %237#2 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i32>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %246 = xori %243, %245 {handshake.bb = 6 : ui32, handshake.name = "xori16"} : <i32>
    %247 = xori %237#1, %232 {handshake.bb = 6 : ui32, handshake.name = "xori17"} : <i32>
    %248 = shrsi %219#0, %247 {handshake.bb = 6 : ui32, handshake.name = "shrsi4"} : <i32>
    %249 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i32>
    %251 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <i32>
    %253 = xori %250, %252 {handshake.bb = 6 : ui32, handshake.name = "xori18"} : <i32>
    %254 = xori %253, %215#1 {handshake.bb = 6 : ui32, handshake.name = "xori19"} : <i32>
    %255 = buffer %230#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %256 = addi %215#0, %255 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %257 = addi %220, %230#0 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer64"} : <i32>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer65"} : <i32>
    %260:2 = fork [2] %259 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i32>
    %261 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %262 = cmpi ne, %260#1, %261 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i1>
    %264:6 = fork [6] %263 {handshake.bb = 6 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %264#5, %256 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink17"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %264#4, %254 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %265 = buffer %260#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer66"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %264#3, %265 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %266 = buffer %223#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %264#2, %266 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_57 {handshake.name = "sink19"} : <i32>
    %267 = buffer %225#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i2>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i2>
    %trueResult_58, %falseResult_59 = cond_br %264#0, %268 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_59 {handshake.name = "sink20"} : <i2>
    %269 = buffer %result_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <>
    %trueResult_60, %falseResult_61 = cond_br %264#1, %270 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %271 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer85"} : <i32>
    %272 = buffer %index_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer86"} : <i2>
    %273 = mux %272 [%8, %271, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_62, %index_63 = control_merge [%falseResult_3, %falseResult_45, %falseResult_61]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_62 {handshake.name = "sink21"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %273, %0#1 : <i32>, <>
  }
}

