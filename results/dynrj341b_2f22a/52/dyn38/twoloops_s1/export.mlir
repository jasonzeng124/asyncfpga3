module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [12 : ui32], "2" = [3 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %6 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %9 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %10 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer101"} : <>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %18 = addi %7#2, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %20 = cmpi ult, %18, %15 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i1>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i1>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %24 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %23#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %25 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %23#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %27 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %23#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %23#3, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %23#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %28:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %29 = buffer %28#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer108"} : <i3>
    %30 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %31:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %37 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer107"} : <i32>
    %38 = subi %37, %30 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %40 = addi %39#1, %36 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %41 = shrui %40, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %42 = shli %41, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %43 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %45 = mux %60#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %47 = mux %60#2 [%44, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %49:9 = fork [9] %48 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %50 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i3>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i3>
    %52 = mux %60#0 [%28#0, %51] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %53 = mux %60#3 [%39#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %57 = mux %60#4 [%42, %56] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <>
    %result, %index = control_merge [%31#1, %59]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %77:9 = fork [9] %76 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %78 = shli %46#1, %77#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %79 = xori %46#0, %78 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %81 = addi %80, %49#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %83 = addi %49#7, %72 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %84 = buffer %77#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %85 = buffer %82#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %86 = shli %85, %84 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %87 = buffer %82#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %89 = xori %88, %86 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %90 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %91 = addi %89, %90 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %94 = buffer %49#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %95 = addi %94, %70 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %96 = buffer %77#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %97 = shli %93#1, %96 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %98 = xori %93#0, %97 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %101 = addi %100, %95 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %103 = buffer %49#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %104 = addi %103, %74 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %105 = buffer %77#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %106 = shli %102#1, %105 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %107 = xori %102#0, %106 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %108 = addi %107, %104 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %112 = buffer %49#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %113 = addi %112, %68 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %114 = buffer %77#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %115 = shli %111#1, %114 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %116 = buffer %115, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %117 = xori %111#0, %116 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %118 = addi %117, %113 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %119:2 = fork [2] %118 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %120 = buffer %49#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %121 = addi %120, %66 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %122 = buffer %77#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %123 = buffer %119#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %124 = shli %123, %122 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %125 = buffer %119#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %126 = xori %125, %124 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %127 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %128 = addi %126, %127 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %131 = addi %49#2, %64 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %132 = buffer %77#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %133 = shli %130#1, %132 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %134 = xori %130#0, %133 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %135 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %136 = addi %134, %135 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %139 = addi %49#1, %77#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %140 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %141 = shli %138#1, %140 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %142 = xori %138#0, %141 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %143 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %144 = addi %142, %143 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %145 = addi %49#0, %62 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %146:2 = fork [2] %145 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %147 = cmpi ne, %146#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %148:6 = fork [6] %147 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %149 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %151 = buffer %148#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i1>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %152, %150 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %153 = buffer %146#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %154 = buffer %148#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %154, %153 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %148#0, %52 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %155 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %157 = buffer %148#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i1>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %158, %156 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %148#2, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %148#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %159 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %160 = constant %159 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %161 = addi %falseResult_23, %160 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %162:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %163 = mux %169#1 [%26#0, %162#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer106"} : <i32>
    %165 = mux %169#2 [%164, %162#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %166 = mux %169#3 [%26#1, %161] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %167 = mux %169#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %168:2 = fork [2] %167 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %169:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %170:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %171 = constant %170#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %172 = cmpi ne, %168#1, %171 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer110"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer111"} : <i1>
    %175:6 = fork [6] %174 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %175#1, %165 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %175#2, %166 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %176 = constant %170#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %175#5, %176 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %177 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %175#0, %168#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %175#3, %170#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %178 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer109"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %175#4, %178 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %179 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer90"} : <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer91"} : <i32>
    %181 = mux %197#1 [%trueResult_28, %180] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %182:2 = fork [2] %181 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %183 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer92"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer93"} : <i32>
    %185 = mux %197#2 [%trueResult_30, %184] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %186:2 = fork [2] %185 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %187 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer94"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer95"} : <i32>
    %189 = mux %197#3 [%177, %188] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %190 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer96"} : <i3>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer97"} : <i3>
    %192 = mux %197#0 [%trueResult_34, %191] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %193:2 = fork [2] %192 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %194 = extui %193#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %195 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer98"} : <>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer99"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %196]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %197:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %198 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %199 = constant %198 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %200:2 = fork [2] %199 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %201 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %202 = constant %201 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %203 = shli %182#1, %202 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %204 = xori %182#0, %203 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %205 = addi %204, %186#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %206 = addi %186#0, %200#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %207 = addi %189, %200#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %208:2 = fork [2] %207 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %209 = cmpi ne, %208#1, %194 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %210:5 = fork [5] %209 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %210#4, %205 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %210#3, %206 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %210#2, %208#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %210#0, %193#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %trueResult_50, %falseResult_51 = cond_br %210#1, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %211 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer113"} : <i32>
    %212 = mux %index_53 [%falseResult, %211, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer114"} : <i32>
    %214:2 = fork [2] %213 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %215 = trunci %214#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %216 = constant %218 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %217 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer112"} : <>
    %result_52, %index_53 = control_merge [%falseResult_3, %217, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %218 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %219 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %220 = andi %215, %216 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer115"} : <i8>
    %222:2 = fork [2] %221 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %223 = constant %219 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %224 = cmpi ugt, %222#1, %223 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer116"} : <i1>
    %226:3 = fork [3] %225 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %226#1, %214#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %226#0, %222#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %226#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %227 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer118"} : <i8>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer119"} : <i8>
    %229:3 = fork [3] %228 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %230 = extui %229#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %231 = constant %239 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %232 = trunci %229#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %233 = constant %238#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %234 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer120"} : <>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer121"} : <>
    %236:2 = fork [2] %235 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %237 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %238:2 = fork [2] %237 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %239 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %240 = addi %230, %231 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %241 = andi %232, %233 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %242 = constant %238#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %243 = cmpi ult, %240, %242 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer122"} : <i1>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer123"} : <i1>
    %246:5 = fork [5] %245 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %247 = constant %236#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %246#3, %247 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %248 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %249 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer117"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %246#1, %249 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %246#4, %241 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %246#2, %236#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %246#0, %229#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %250 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %251:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %252 = extui %251#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %253:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %254 = subi %250, %252 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %255 = constant %253#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %256 = extui %255 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %257 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer28"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer29"} : <i32>
    %259 = mux %273#2 [%256, %258] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %260 = mux %273#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i32>
    %262:2 = fork [2] %261 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %263 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer30"} : <i3>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer31"} : <i3>
    %265 = mux %273#1 [%251#1, %264] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %266 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer32"} : <i9>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer33"} : <i9>
    %268 = mux %273#0 [%254, %267] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %269:2 = fork [2] %268 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %270 = extsi %269#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %271 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer34"} : <>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer35"} : <>
    %result_70, %index_71 = control_merge [%253#1, %272]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %273:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %274 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %275 = constant %274 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %276:8 = fork [8] %275 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %277 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %278 = constant %277 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %279 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %280 = constant %279 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %281:8 = fork [8] %280 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %282 = shrui %262#1, %281#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %283 = xori %262#0, %282 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %284 = addi %283, %276#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %285:2 = fork [2] %284 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %286 = buffer %281#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer14"} : <i32>
    %287 = buffer %285#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer16"} : <i32>
    %288 = shrui %287, %286 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %289 = buffer %285#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer15"} : <i32>
    %290 = xori %289, %288 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %291 = buffer %276#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i32>
    %292 = addi %290, %291 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer17"} : <i32>
    %294:2 = fork [2] %293 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %295 = buffer %281#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer13"} : <i32>
    %296 = shrui %294#1, %295 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %297 = xori %294#0, %296 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %298 = buffer %276#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <i32>
    %299 = addi %297, %298 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer18"} : <i32>
    %301:2 = fork [2] %300 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %302 = buffer %281#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer12"} : <i32>
    %303 = shrui %301#1, %302 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %304 = xori %301#0, %303 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %305 = buffer %276#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <i32>
    %306 = addi %304, %305 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %307 = buffer %306, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer19"} : <i32>
    %308:2 = fork [2] %307 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %309 = buffer %281#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i32>
    %310 = shrui %308#1, %309 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %311 = xori %308#0, %310 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %312 = buffer %276#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <i32>
    %313 = addi %311, %312 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %315:2 = fork [2] %314 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %316 = buffer %281#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <i32>
    %317 = buffer %315#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %318 = shrui %317, %316 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %319 = xori %315#0, %318 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %320 = buffer %276#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i32>
    %321 = addi %319, %320 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %323:2 = fork [2] %322 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %324 = buffer %281#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %325 = shrui %323#1, %324 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %326 = xori %323#0, %325 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %327 = buffer %276#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i32>
    %328 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i32>
    %330 = addi %329, %327 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %331:2 = fork [2] %330 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %332 = buffer %281#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i32>
    %333 = shrui %331#1, %332 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %334 = xori %331#0, %333 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %335 = buffer %276#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i32>
    %336 = buffer %334, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i32>
    %337 = addi %336, %335 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %338 = addi %259, %278 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %339:2 = fork [2] %338 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %340 = cmpi ne, %339#1, %270 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %341:5 = fork [5] %340 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %341#4, %339#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %342 = buffer %341#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer27"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %342, %337 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %343:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %341#1, %265 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %344 = buffer %341#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_78, %falseResult_79 = cond_br %344, %269#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %trueResult_80, %falseResult_81 = cond_br %341#2, %result_70 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %345 = mux %349#1 [%248, %343#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %346 = mux %349#2 [%trueResult_62, %343#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %347 = mux %349#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %348:2 = fork [2] %347 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %349:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %350:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %351 = constant %350#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %352 = cmpi ne, %348#1, %351 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %353 = buffer %352, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer125"} : <i1>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer126"} : <i1>
    %355:5 = fork [5] %354 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %355#1, %346 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %356 = constant %350#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %355#4, %356 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %357 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %355#0, %348#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %355#2, %350#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %358 = buffer %345, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer124"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %355#3, %358 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %359 = mux %369#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer36"} : <i32>
    %361 = buffer %360, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer37"} : <i32>
    %362:2 = fork [2] %361 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %363 = mux %369#2 [%357, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %364 = mux %369#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %365 = buffer %364, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer38"} : <i3>
    %366 = buffer %365, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer39"} : <i3>
    %367:2 = fork [2] %366 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %368 = extui %367#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %369:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %370 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %371 = constant %370 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %372 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %373 = constant %372 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %374 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %375 = constant %374 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %376 = shrui %362#1, %375 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %377 = xori %362#0, %376 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %378 = addi %377, %371 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %379 = addi %363, %373 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %380 = buffer %379, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer42"} : <i32>
    %381 = buffer %380, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer43"} : <i32>
    %382:2 = fork [2] %381 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %383 = cmpi ne, %382#1, %368 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %384:4 = fork [4] %383 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %384#3, %378 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %384#2, %382#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %384#0, %367#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %385 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer40"} : <>
    %386 = buffer %385, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer41"} : <>
    %trueResult_102, %falseResult_103 = cond_br %384#1, %386 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %387 = buffer %index_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer127"} : <i2>
    %388 = mux %387 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %388, %0#0 : <i32>, <>
  }
}

