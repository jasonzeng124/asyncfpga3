module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.058823528999999999 : f64, "1" = 0.33333332999999998 : f64, "2" = 0.058823528999999999 : f64, "3" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %11:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %19 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %20 = cmpi ult, %19, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %22:5 = fork [5] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %24 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %26 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#4, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %27 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %22#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %22#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %22#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %28 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i3>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %31:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %37 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %38 = subi %37, %30 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %41 = addi %40#1, %36 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %43 = shrui %42, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %44 = shli %43, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %45 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %46 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %48 = mux %62#1 [%45, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %52 = mux %62#2 [%47, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %55:9 = fork [9] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %56 = mux %62#0 [%29#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %57 = mux %62#3 [%40#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %61 = mux %62#4 [%44, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%31#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %62:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %79:9 = fork [9] %78 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %80 = shli %51#1, %79#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %81 = xori %51#0, %80 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %82 = buffer %55#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %83 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %84 = addi %83, %82 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %87 = addi %55#7, %74 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %88 = buffer %79#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %89 = shli %86#1, %88 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %90 = xori %86#0, %89 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %91 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %92 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %93 = addi %92, %91 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %96 = addi %55#6, %72 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %97 = buffer %79#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %98 = shli %95#1, %97 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %99 = xori %95#0, %98 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %100 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %101 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %102 = addi %101, %100 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %104:2 = fork [2] %103 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %105 = addi %55#5, %76 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %106 = buffer %79#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %107 = shli %104#1, %106 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %108 = xori %104#0, %107 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %109 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %110 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %111 = addi %110, %109 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %113:2 = fork [2] %112 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %114 = addi %55#4, %70 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %115 = buffer %79#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %116 = shli %113#1, %115 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %117 = xori %113#0, %116 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %118 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %119 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %120 = addi %119, %118 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %123 = addi %55#3, %68 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %124 = buffer %79#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %125 = shli %122#1, %124 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %126 = xori %122#0, %125 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %127 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %128 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %129 = addi %128, %127 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %132 = addi %55#2, %66 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %133 = buffer %79#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %134 = shli %131#1, %133 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %135 = xori %131#0, %134 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %136 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %137 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %138 = addi %137, %136 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %141 = addi %55#1, %79#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %142 = buffer %79#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %143 = shli %140#1, %142 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %144 = xori %140#0, %143 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %145 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %146 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %147 = addi %146, %145 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %148 = addi %55#0, %64 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %150:2 = fork [2] %149 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %151 = cmpi ne, %150#1, %60#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i1>
    %153:6 = fork [6] %152 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %154 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %153#5, %154 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %155 = buffer %150#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %153#4, %155 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %156 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i3>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %153#0, %157 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %158 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %153#3, %158 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %159 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %153#2, %160 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %161 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_24, %falseResult_25 = cond_br %153#1, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %162 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %163 = constant %162 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %164 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i32>
    %165 = addi %164, %163 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %166 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i32>
    %167:2 = fork [2] %166 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %168 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i32>
    %169 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i3>
    %170 = mux %176#1 [%25#0, %167#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %171 = mux %176#2 [%trueResult_6, %167#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %172 = mux %176#3 [%25#1, %168] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %173 = mux %176#0 [%trueResult_8, %169] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i3>
    %175:2 = fork [2] %174 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %176:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %177:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %178 = constant %177#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %179 = cmpi ne, %175#1, %178 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i1>
    %181:6 = fork [6] %180 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %182 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %181#1, %182 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %183 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %181#2, %183 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %184 = constant %177#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %181#5, %184 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %185 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %181#0, %175#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %181#3, %177#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %186 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %181#4, %186 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %187 = mux %201#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer66"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i32>
    %190:2 = fork [2] %189 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %191 = mux %201#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer68"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <i32>
    %194:2 = fork [2] %193 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %195 = mux %201#3 [%185, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %196 = mux %201#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i3>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i3>
    %199:2 = fork [2] %198 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %200 = extui %199#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %201:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %202 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %203 = constant %202 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %204:2 = fork [2] %203 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %205 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %206 = constant %205 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %207 = shli %190#1, %206 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %208 = xori %190#0, %207 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %209 = buffer %194#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i32>
    %210 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i32>
    %211 = addi %210, %209 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %212 = addi %194#0, %204#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %213 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %215 = addi %214, %204#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i32>
    %217:2 = fork [2] %216 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %218 = cmpi ne, %217#1, %200 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i1>
    %220:5 = fork [5] %219 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %221 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %220#4, %221 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %222 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %220#3, %222 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %223 = buffer %217#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %220#2, %223 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %224 = buffer %199#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %220#0, %224 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %225 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <>
    %trueResult_50, %falseResult_51 = cond_br %220#1, %225 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %226 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer83"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %229 = trunci %228#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %230 = constant %231 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %231 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %232 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %233 = andi %229, %230 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer84"} : <i8>
    %235:2 = fork [2] %234 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %236 = constant %232 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %237 = cmpi ugt, %235#1, %236 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer85"} : <i1>
    %239:3 = fork [3] %238 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %239#1, %228#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %239#0, %235#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %239#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %240 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer87"} : <i8>
    %241:3 = fork [3] %240 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %242 = extui %241#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %243 = constant %249 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %244 = trunci %241#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %245 = constant %248#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %246:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %247 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %248:2 = fork [2] %247 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %249 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %250 = addi %242, %243 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %251 = andi %244, %245 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %252 = constant %248#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %253 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer88"} : <i10>
    %254 = cmpi ult, %253, %252 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer90"} : <i1>
    %256:5 = fork [5] %255 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %257 = constant %246#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %256#3, %257 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %258 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %259 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer86"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %256#1, %259 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %260 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer89"} : <i3>
    %trueResult_64, %falseResult_65 = cond_br %256#4, %260 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %256#2, %246#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %256#0, %241#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %261 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer92"} : <i8>
    %262 = extui %261 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %263 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer93"} : <i3>
    %264:2 = fork [2] %263 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %265 = extui %264#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %266:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %267 = subi %262, %265 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %268 = constant %266#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %269 = extui %268 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %270 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer91"} : <i32>
    %271 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer94"} : <i9>
    %272 = mux %283#2 [%269, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %273 = mux %283#3 [%270, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer97"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer98"} : <i32>
    %276:2 = fork [2] %275 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %277 = mux %283#1 [%264#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %278 = mux %283#0 [%271, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer101"} : <i9>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer102"} : <i9>
    %281:2 = fork [2] %280 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %282 = extsi %281#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%266#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %283:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %284 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %285 = constant %284 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %286:8 = fork [8] %285 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %287 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %288 = constant %287 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %289 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %290 = constant %289 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %291:8 = fork [8] %290 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %292 = shrui %276#1, %291#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %293 = xori %276#0, %292 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer119"} : <i32>
    %295 = addi %294, %286#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer120"} : <i32>
    %297:2 = fork [2] %296 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %298 = buffer %291#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer118"} : <i32>
    %299 = shrui %297#1, %298 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %300 = xori %297#0, %299 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %301 = buffer %286#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer111"} : <i32>
    %302 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer121"} : <i32>
    %303 = addi %302, %301 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer122"} : <i32>
    %305:2 = fork [2] %304 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %306 = buffer %291#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer117"} : <i32>
    %307 = shrui %305#1, %306 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %308 = xori %305#0, %307 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %309 = buffer %286#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer110"} : <i32>
    %310 = buffer %308, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer123"} : <i32>
    %311 = addi %310, %309 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer124"} : <i32>
    %313:2 = fork [2] %312 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %314 = buffer %291#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer116"} : <i32>
    %315 = shrui %313#1, %314 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %316 = xori %313#0, %315 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %317 = buffer %286#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer109"} : <i32>
    %318 = buffer %316, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer125"} : <i32>
    %319 = addi %318, %317 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer126"} : <i32>
    %321:2 = fork [2] %320 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %322 = buffer %291#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer115"} : <i32>
    %323 = shrui %321#1, %322 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %324 = xori %321#0, %323 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %325 = buffer %286#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer108"} : <i32>
    %326 = buffer %324, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer127"} : <i32>
    %327 = addi %326, %325 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer128"} : <i32>
    %329:2 = fork [2] %328 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %330 = buffer %291#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer114"} : <i32>
    %331 = shrui %329#1, %330 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %332 = xori %329#0, %331 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %333 = buffer %286#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer107"} : <i32>
    %334 = buffer %332, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer129"} : <i32>
    %335 = addi %334, %333 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %336 = buffer %335, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer130"} : <i32>
    %337:2 = fork [2] %336 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %338 = buffer %291#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer113"} : <i32>
    %339 = shrui %337#1, %338 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %340 = xori %337#0, %339 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %341 = buffer %286#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer106"} : <i32>
    %342 = buffer %340, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer131"} : <i32>
    %343 = addi %342, %341 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %344 = buffer %343, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer132"} : <i32>
    %345:2 = fork [2] %344 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %346 = buffer %291#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer112"} : <i32>
    %347 = shrui %345#1, %346 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %348 = xori %345#0, %347 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %349 = buffer %286#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer105"} : <i32>
    %350 = buffer %348, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer133"} : <i32>
    %351 = addi %350, %349 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %352 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer95"} : <i32>
    %353 = buffer %352, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer96"} : <i32>
    %354 = addi %353, %288 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer135"} : <i32>
    %356:2 = fork [2] %355 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %357 = cmpi ne, %356#1, %282 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %358 = buffer %357, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer137"} : <i1>
    %359:5 = fork [5] %358 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %360 = buffer %356#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer136"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %359#4, %360 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %361 = buffer %351, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer134"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %359#3, %361 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %362:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %363 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer99"} : <i3>
    %364 = buffer %363, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer100"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %359#1, %364 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %365 = buffer %281#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer103"} : <i9>
    %trueResult_78, %falseResult_79 = cond_br %359#0, %365 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %366 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer104"} : <>
    %trueResult_80, %falseResult_81 = cond_br %359#2, %366 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %367 = mux %372#1 [%258, %362#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %368 = mux %372#2 [%trueResult_62, %362#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %369 = mux %372#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %370 = buffer %369, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer140"} : <i3>
    %371:2 = fork [2] %370 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %372:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %373:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %374 = constant %373#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %375 = cmpi ne, %371#1, %374 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %376 = buffer %375, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer141"} : <i1>
    %377:5 = fork [5] %376 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %378 = buffer %368, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer139"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %377#1, %378 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %379 = constant %373#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %377#4, %379 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %380 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %377#0, %371#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %377#2, %373#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %381 = buffer %367, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer138"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %377#3, %381 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %382 = mux %392#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %383 = buffer %382, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer142"} : <i32>
    %384 = buffer %383, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer143"} : <i32>
    %385:2 = fork [2] %384 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %386 = mux %392#2 [%380, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %387 = mux %392#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %388 = buffer %387, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer146"} : <i3>
    %389 = buffer %388, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer147"} : <i3>
    %390:2 = fork [2] %389 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %391 = extui %390#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %392:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %393 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %394 = constant %393 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %395 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %396 = constant %395 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %397 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %398 = constant %397 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %399 = shrui %385#1, %398 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %400 = xori %385#0, %399 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %401 = buffer %400, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer150"} : <i32>
    %402 = addi %401, %394 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %403 = buffer %386, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer144"} : <i32>
    %404 = buffer %403, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer145"} : <i32>
    %405 = addi %404, %396 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %406 = buffer %405, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer152"} : <i32>
    %407:2 = fork [2] %406 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %408 = cmpi ne, %407#1, %391 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %409 = buffer %408, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer154"} : <i1>
    %410:4 = fork [4] %409 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %411 = buffer %402, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer151"} : <i32>
    %trueResult_96, %falseResult_97 = cond_br %410#3, %411 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %412 = buffer %407#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer153"} : <i32>
    %trueResult_98, %falseResult_99 = cond_br %410#2, %412 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %413 = buffer %390#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer148"} : <i3>
    %trueResult_100, %falseResult_101 = cond_br %410#0, %413 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %414 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer149"} : <>
    %trueResult_102, %falseResult_103 = cond_br %410#1, %414 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %415 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %415, %0#0 : <i32>, <>
  }
}

