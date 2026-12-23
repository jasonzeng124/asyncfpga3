module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer110"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer111"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %8 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = buffer %9#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i32>
    %11 = trunci %10 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %12 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %13 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %20 = addi %9#2, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %21 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %22 = cmpi ult, %20, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i1>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i1>
    %25:5 = fork [5] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %26 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %25#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %27 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %29 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %25#4, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %25#0, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %25#3, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %25#2, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %30:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %31 = buffer %30#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer120"} : <i3>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %33:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %39 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer119"} : <i32>
    %40 = subi %39, %32 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer121"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %43 = addi %42#1, %38 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %44 = shrui %43, %36#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %45 = shli %44, %36#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %46 = constant %33#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %48 = mux %65#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %52 = mux %65#2 [%47, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %55:9 = fork [9] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %56 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i1>
    %57 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i3>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i3>
    %59 = mux %56 [%30#0, %58] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %60 = mux %65#3 [%42#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %64 = mux %65#4 [%45, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%33#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %65:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %82:9 = fork [9] %81 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %83 = shli %51#1, %82#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %84 = xori %51#0, %83 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %85 = addi %84, %55#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %87 = addi %55#7, %77 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %88 = shli %86#1, %82#7 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %89 = buffer %86#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %90 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %92 = xori %89, %91 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %93 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %94 = addi %92, %93 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %97 = addi %55#6, %75 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %98 = buffer %82#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %99 = shli %96#1, %98 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %101 = xori %96#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %102 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %103 = addi %101, %102 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %106 = addi %55#5, %79 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %107 = buffer %82#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %108 = shli %105#1, %107 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %109 = xori %105#0, %108 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %110 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %111 = addi %109, %110 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %113:2 = fork [2] %112 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %114 = addi %55#4, %73 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %115 = buffer %82#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %116 = shli %113#1, %115 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %117 = xori %113#0, %116 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %118 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %120 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %122 = addi %121, %119 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %124 = buffer %55#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %125 = addi %124, %71 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %126 = buffer %82#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %127 = shli %123#1, %126 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %128 = xori %123#0, %127 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %129 = addi %128, %125 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %132 = addi %55#2, %69 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %133 = buffer %82#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %134 = shli %131#1, %133 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %135 = buffer %131#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %136 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %138 = xori %135, %137 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %139 = buffer %132, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %140 = addi %138, %139 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %144 = addi %55#1, %82#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %145 = buffer %82#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %146 = shli %143#1, %145 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %147 = xori %143#0, %146 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %148 = buffer %144, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %149 = addi %147, %148 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %150 = addi %55#0, %67 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %154 = cmpi ne, %153#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %155:6 = fork [6] %154 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %155#5, %149 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %155#4, %153#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %155#0, %59 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %155#3, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %156 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %155#2, %157 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %158 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <>
    %trueResult_24, %falseResult_25 = cond_br %155#1, %159 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %160 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %161 = constant %160 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %162 = addi %falseResult_23, %161 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %163:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %164 = mux %171#1 [%28#0, %163#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %165 = mux %171#2 [%trueResult_6, %163#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %166 = mux %171#3 [%28#1, %162] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %167 = mux %171#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %168:2 = fork [2] %167 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %169 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer118"} : <>
    %result_26, %index_27 = control_merge [%169, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %170 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer123"} : <i1>
    %171:4 = fork [4] %170 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %172 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer122"} : <>
    %173:3 = fork [3] %172 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %174 = constant %173#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %175 = cmpi ne, %168#1, %174 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer124"} : <i1>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer125"} : <i1>
    %178:6 = fork [6] %177 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %178#1, %165 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %178#2, %166 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %179 = constant %173#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %178#5, %179 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %180 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %178#0, %168#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %178#3, %173#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %178#4, %164 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %181 = mux %193#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer97"} : <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer98"} : <i32>
    %184:2 = fork [2] %183 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %185 = mux %193#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer99"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer100"} : <i32>
    %188:2 = fork [2] %187 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %189 = mux %193#3 [%180, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %190 = mux %193#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %191:2 = fork [2] %190 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %192 = extui %191#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %193:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %194 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %195 = constant %194 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %196:2 = fork [2] %195 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %197 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %198 = constant %197 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %199 = shli %184#1, %198 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %200 = xori %184#0, %199 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %201 = addi %200, %188#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %202 = buffer %196#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer106"} : <i32>
    %203 = addi %188#0, %202 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %204 = addi %189, %196#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer107"} : <i32>
    %206:2 = fork [2] %205 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %207 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer103"} : <i32>
    %208 = cmpi ne, %206#1, %207 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer109"} : <i1>
    %210:5 = fork [5] %209 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %210#4, %201 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %210#3, %203 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %211 = buffer %206#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer108"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %210#2, %211 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %212 = buffer %191#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer101"} : <i3>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer102"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %210#0, %213 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %214 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer104"} : <>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer105"} : <>
    %trueResult_50, %falseResult_51 = cond_br %210#1, %215 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %216 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer126"} : <i32>
    %217 = mux %index_53 [%falseResult, %216, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer127"} : <i32>
    %219:2 = fork [2] %218 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %220 = trunci %219#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %221 = constant %222 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %222 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %223 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %224 = andi %220, %221 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer129"} : <i8>
    %226:2 = fork [2] %225 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %227 = constant %223 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %228 = cmpi ugt, %226#1, %227 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer130"} : <i1>
    %230:3 = fork [3] %229 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %230#1, %219#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %230#0, %226#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %231 = buffer %result_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer128"} : <>
    %trueResult_58, %falseResult_59 = cond_br %230#2, %231 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %232 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer132"} : <i8>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer133"} : <i8>
    %234:3 = fork [3] %233 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %235 = extui %234#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %236 = constant %243 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %237 = trunci %234#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %238 = constant %242#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %239 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer134"} : <>
    %240:2 = fork [2] %239 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %241 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %242:2 = fork [2] %241 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %243 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %244 = addi %235, %236 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %245 = andi %237, %238 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %246 = constant %242#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %247 = cmpi ult, %244, %246 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer135"} : <i1>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer136"} : <i1>
    %250:5 = fork [5] %249 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %251 = constant %240#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %250#3, %251 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %252 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %253 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer131"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %250#1, %253 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %250#4, %245 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %250#2, %240#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %250#0, %234#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %254 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %255:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %256 = buffer %255#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer140"} : <i3>
    %257 = extui %256 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %258:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %259 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer139"} : <i9>
    %260 = subi %259, %257 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %261 = constant %258#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %262 = extui %261 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %263 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer33"} : <i32>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer34"} : <i32>
    %265 = mux %281#2 [%262, %264] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %266 = buffer %trueResult_74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer35"} : <i32>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer36"} : <i32>
    %268 = mux %281#3 [%falseResult_63, %267] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %269:2 = fork [2] %268 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %270 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer37"} : <i3>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer38"} : <i3>
    %272 = mux %281#1 [%255#1, %271] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %273 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer39"} : <i9>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer40"} : <i9>
    %275 = mux %281#0 [%260, %274] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %276:2 = fork [2] %275 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %277 = extsi %276#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %278 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer41"} : <>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer42"} : <>
    %result_70, %index_71 = control_merge [%258#1, %279]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %280 = buffer %index_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i1>
    %281:4 = fork [4] %280 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %282 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %283 = constant %282 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %284:8 = fork [8] %283 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %285 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %286 = constant %285 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %287 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %288 = constant %287 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %289:8 = fork [8] %288 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %290 = shrui %269#1, %289#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %291 = xori %269#0, %290 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %292 = addi %291, %284#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %293:2 = fork [2] %292 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %294 = shrui %293#1, %289#6 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %295 = buffer %293#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer17"} : <i32>
    %296 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer18"} : <i32>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer19"} : <i32>
    %298 = xori %295, %297 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %299 = buffer %284#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <i32>
    %300 = buffer %298, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %301 = addi %300, %299 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %302:2 = fork [2] %301 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %303 = buffer %289#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer16"} : <i32>
    %304 = shrui %302#1, %303 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %305 = xori %302#0, %304 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %306 = buffer %284#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %307 = buffer %305, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %309 = addi %308, %306 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %310:2 = fork [2] %309 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %311 = buffer %289#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer15"} : <i32>
    %312 = shrui %310#1, %311 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %313 = xori %310#0, %312 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %314 = buffer %284#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i32>
    %315 = addi %313, %314 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i32>
    %318:2 = fork [2] %317 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %319 = buffer %289#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer14"} : <i32>
    %320 = shrui %318#1, %319 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %321 = xori %318#0, %320 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %322 = buffer %284#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i32>
    %323 = addi %321, %322 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i32>
    %325:2 = fork [2] %324 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %326 = buffer %289#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer13"} : <i32>
    %327 = shrui %325#1, %326 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %328 = xori %325#0, %327 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %329 = buffer %284#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <i32>
    %330 = buffer %329, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <i32>
    %332 = buffer %328, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i32>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i32>
    %334 = addi %333, %331 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %335:2 = fork [2] %334 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %336 = buffer %289#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer12"} : <i32>
    %337 = shrui %335#1, %336 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %338 = xori %335#0, %337 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %339 = buffer %284#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i32>
    %340 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <i32>
    %341 = addi %340, %339 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %342:2 = fork [2] %341 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %343 = buffer %289#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i32>
    %344 = shrui %342#1, %343 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %345 = buffer %342#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer29"} : <i32>
    %346 = buffer %344, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer30"} : <i32>
    %347 = xori %345, %346 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %348 = buffer %284#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i32>
    %349 = addi %347, %348 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %350 = addi %265, %286 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %351:2 = fork [2] %350 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %352 = cmpi ne, %351#1, %277 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %353:5 = fork [5] %352 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %353#4, %351#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %354 = buffer %353#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer31"} : <i1>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %355, %349 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %356:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %353#1, %272 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %353#0, %276#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %357 = buffer %result_70, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <>
    %trueResult_80, %falseResult_81 = cond_br %353#2, %357 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %358 = mux %364#1 [%252, %356#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %359 = mux %364#2 [%trueResult_62, %356#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %360 = mux %364#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %361:2 = fork [2] %360 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %362 = buffer %trueResult_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer137"} : <>
    %363 = buffer %362, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer138"} : <>
    %result_82, %index_83 = control_merge [%363, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %364:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %365:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %366 = constant %365#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %367 = cmpi ne, %361#1, %366 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %368 = buffer %367, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer142"} : <i1>
    %369 = buffer %368, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer143"} : <i1>
    %370:5 = fork [5] %369 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %370#1, %359 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %371 = constant %365#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %370#4, %371 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %372 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %370#0, %361#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %370#2, %365#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %373 = buffer %358, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer141"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %370#3, %373 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %374 = mux %388#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %375 = buffer %374, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer43"} : <i32>
    %376 = buffer %375, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer44"} : <i32>
    %377:2 = fork [2] %376 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %378 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer48"} : <i32>
    %379 = buffer %378, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer49"} : <i32>
    %380 = mux %388#2 [%372, %379] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %381 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer50"} : <i3>
    %382 = mux %388#0 [%trueResult_88, %381] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %383 = buffer %382, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer45"} : <i3>
    %384:2 = fork [2] %383 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %385 = extui %384#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %386 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer51"} : <>
    %387 = buffer %386, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer52"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %387]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %388:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %389 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %390 = constant %389 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %391 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %392 = constant %391 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %393 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %394 = constant %393 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %395 = shrui %377#1, %394 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %396 = xori %377#0, %395 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %397 = addi %396, %390 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %398 = addi %380, %392 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %399:2 = fork [2] %398 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %400 = buffer %399#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer46"} : <i32>
    %401 = cmpi ne, %400, %385 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %402:4 = fork [4] %401 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %403 = buffer %402#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %403, %397 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %402#2, %399#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %402#0, %384#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %trueResult_102, %falseResult_103 = cond_br %402#1, %result_94 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %404 = buffer %index_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer144"} : <i2>
    %405 = mux %404 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %405, %0#0 : <i32>, <>
  }
}

