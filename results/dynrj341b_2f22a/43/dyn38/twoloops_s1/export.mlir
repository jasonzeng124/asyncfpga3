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
    %6 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %16 = buffer %7#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %17 = addi %16, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %19 = cmpi ult, %17, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %24:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %26:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %32 = subi %falseResult_13, %25 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %34 = addi %33#1, %31 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %35 = shrui %34, %29#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %36 = shli %35, %29#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %37 = constant %26#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %39 = mux %55#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %43 = mux %55#2 [%38, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %46:9 = fork [9] %45 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %47 = mux %55#0 [%24#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %48 = mux %55#3 [%33#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %52 = mux %55#4 [%36, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %trueResult_24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <>
    %result, %index = control_merge [%26#1, %54]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %72:9 = fork [9] %71 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %73 = shli %42#1, %72#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %74 = xori %42#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %75 = addi %74, %46#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %77 = addi %46#7, %67 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %78 = shli %76#1, %72#7 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %79 = xori %76#0, %78 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %80 = addi %79, %77 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %82 = addi %46#6, %65 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %83 = buffer %72#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %84 = shli %81#1, %83 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %85 = buffer %81#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %86 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %87 = xori %85, %86 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %88 = addi %87, %82 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %91 = addi %46#5, %69 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %92 = buffer %72#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %93 = shli %90#1, %92 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %94 = xori %90#0, %93 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %95 = addi %94, %91 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %97 = addi %46#4, %63 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %98 = buffer %72#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %99 = shli %96#1, %98 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %100 = buffer %96#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %102 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %104 = xori %101, %103 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %105 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %106 = addi %104, %105 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %108 = addi %46#3, %61 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %109 = buffer %72#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %110 = shli %107#1, %109 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %111 = xori %107#0, %110 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %112 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %113 = addi %111, %112 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %115 = addi %46#2, %59 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %116 = buffer %72#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %117 = shli %114#1, %116 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %118 = xori %114#0, %117 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %119 = buffer %115, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %120 = addi %118, %119 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %123 = addi %46#1, %72#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %124 = buffer %72#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %125 = shli %122#1, %124 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %126 = buffer %122#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %127 = xori %126, %125 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %128 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %129 = addi %127, %128 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %130 = addi %46#0, %57 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %132 = buffer %131#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %133 = cmpi ne, %132, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %134:6 = fork [6] %133 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %135 = buffer %134#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %135, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %136 = buffer %131#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %134#4, %136 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %137 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i3>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %134#0, %138 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %134#3, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %139 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %134#2, %140 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %141 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_24, %falseResult_25 = cond_br %134#1, %142 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %143 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %144 = constant %143 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %145 = addi %falseResult_23, %144 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %146:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %147 = mux %152#1 [%23#0, %146#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %148 = mux %152#2 [%trueResult_6, %146#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = mux %152#3 [%23#1, %145] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = mux %152#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %151:2 = fork [2] %150 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %152:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %153:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %154 = constant %153#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %155 = cmpi ne, %151#1, %154 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %156:6 = fork [6] %155 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %156#1, %148 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %156#2, %149 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %157 = constant %153#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %156#5, %157 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %158 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %156#0, %151#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %156#3, %153#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %156#4, %147 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %159 = mux %173#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i32>
    %162:2 = fork [2] %161 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %163 = mux %173#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %167 = mux %173#3 [%158, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = mux %173#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i3>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i3>
    %171:2 = fork [2] %170 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %172 = extui %171#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %173:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %174 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %175 = constant %174 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %176:2 = fork [2] %175 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %177 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %178 = constant %177 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %179 = shli %162#1, %178 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %180 = xori %162#0, %179 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %181 = addi %180, %166#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %182 = addi %166#0, %176#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %183 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i32>
    %185 = addi %184, %176#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %186:2 = fork [2] %185 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %187 = cmpi ne, %186#1, %172 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %188:5 = fork [5] %187 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %188#4, %181 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %188#3, %182 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %188#2, %186#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %188#0, %171#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %189 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <>
    %trueResult_50, %falseResult_51 = cond_br %188#1, %190 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %191 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer83"} : <i32>
    %192 = mux %index_53 [%falseResult, %191, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer84"} : <i32>
    %194:2 = fork [2] %193 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %195 = trunci %194#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %196 = constant %198 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %197 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer82"} : <>
    %result_52, %index_53 = control_merge [%falseResult_3, %197, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %198 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %199 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %200 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer85"} : <i8>
    %201 = andi %200, %196 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %202:2 = fork [2] %201 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %203 = constant %199 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %204 = cmpi ugt, %202#1, %203 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %205:3 = fork [3] %204 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %205#1, %194#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %205#0, %202#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %206 = buffer %result_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer86"} : <>
    %trueResult_58, %falseResult_59 = cond_br %205#2, %206 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %207 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer87"} : <i8>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer88"} : <i8>
    %209:3 = fork [3] %208 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %210 = extui %209#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %211 = constant %218 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %212 = trunci %209#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %213 = constant %217#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %214 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer89"} : <>
    %215:2 = fork [2] %214 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %216 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %217:2 = fork [2] %216 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %218 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %219 = addi %210, %211 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %220 = andi %212, %213 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %221 = constant %217#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %222 = cmpi ult, %219, %221 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer90"} : <i1>
    %224:5 = fork [5] %223 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %225 = constant %215#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %224#3, %225 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %226 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %224#1, %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %224#4, %220 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %224#2, %215#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %224#0, %209#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %227 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %228:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %229 = extui %228#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %230:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %231 = subi %227, %229 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %232 = constant %230#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %233 = extui %232 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %234 = mux %244#2 [%233, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %235 = mux %244#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer0"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %238 = mux %244#1 [%228#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %239 = mux %244#0 [%231, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer3"} : <i9>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer4"} : <i9>
    %242:2 = fork [2] %241 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %243 = extsi %242#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%230#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %244:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %245 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %246 = constant %245 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %247:8 = fork [8] %246 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %248 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %249 = constant %248 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %250 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %251 = constant %250 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %252:8 = fork [8] %251 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %253 = shrui %237#1, %252#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %254 = xori %237#0, %253 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer17"} : <i32>
    %256 = addi %255, %247#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %257:2 = fork [2] %256 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %258 = buffer %252#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer16"} : <i32>
    %259 = shrui %257#1, %258 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %260 = xori %257#0, %259 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %261 = addi %260, %247#6 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %262:2 = fork [2] %261 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %263 = buffer %252#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer15"} : <i32>
    %264 = shrui %262#1, %263 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %265 = xori %262#0, %264 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer18"} : <i32>
    %267 = addi %266, %247#5 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %268:2 = fork [2] %267 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %269 = buffer %252#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer14"} : <i32>
    %270 = shrui %268#1, %269 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %271 = xori %268#0, %270 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer19"} : <i32>
    %273 = addi %272, %247#4 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %274:2 = fork [2] %273 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %275 = buffer %252#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer13"} : <i32>
    %276 = shrui %274#1, %275 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %277 = xori %274#0, %276 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %278 = addi %277, %247#3 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer20"} : <i32>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer21"} : <i32>
    %281:2 = fork [2] %280 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %282 = buffer %252#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer12"} : <i32>
    %283 = shrui %281#1, %282 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %284 = xori %281#0, %283 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %285 = buffer %247#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer9"} : <i32>
    %286 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer22"} : <i32>
    %287 = addi %286, %285 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %288:2 = fork [2] %287 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %289 = buffer %252#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer11"} : <i32>
    %290 = shrui %288#1, %289 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %291 = xori %288#0, %290 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %292 = buffer %247#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer8"} : <i32>
    %293 = addi %291, %292 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %294:2 = fork [2] %293 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %295 = buffer %252#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer10"} : <i32>
    %296 = shrui %294#1, %295 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %297 = xori %294#0, %296 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %298 = buffer %247#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer7"} : <i32>
    %299 = addi %297, %298 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %300 = addi %234, %249 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer23"} : <i32>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer24"} : <i32>
    %303:2 = fork [2] %302 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %304 = cmpi ne, %303#1, %243 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %305:5 = fork [5] %304 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %306 = buffer %305#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %306, %303#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %305#3, %299 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %307:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %308 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer1"} : <i3>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer2"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %305#1, %309 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %305#0, %242#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %310 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer5"} : <>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_80, %falseResult_81 = cond_br %305#2, %311 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %312 = mux %316#1 [%226, %307#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %313 = mux %316#2 [%trueResult_62, %307#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %314 = mux %316#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %315:2 = fork [2] %314 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %316:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %317:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %318 = constant %317#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %319 = cmpi ne, %315#1, %318 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer91"} : <i1>
    %321:5 = fork [5] %320 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %321#1, %313 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %322 = constant %317#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %321#4, %322 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %323 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %321#0, %315#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %321#2, %317#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %321#3, %312 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %324 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer26"} : <i32>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer27"} : <i32>
    %326 = mux %338#1 [%trueResult_84, %325] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %327:2 = fork [2] %326 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %328 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer28"} : <i32>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer29"} : <i32>
    %330 = mux %338#2 [%323, %329] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %331 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer30"} : <i3>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer31"} : <i3>
    %333 = mux %338#0 [%trueResult_88, %332] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %334:2 = fork [2] %333 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %335 = extui %334#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %336 = buffer %trueResult_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer32"} : <>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer33"} : <>
    %result_94, %index_95 = control_merge [%trueResult_90, %337]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %338:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %339 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %340 = constant %339 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %341 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %342 = constant %341 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %343 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %344 = constant %343 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %345 = shrui %327#1, %344 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %346 = xori %327#0, %345 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %347 = addi %346, %340 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %348 = addi %330, %342 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %349:2 = fork [2] %348 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %350 = cmpi ne, %349#1, %335 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %351:4 = fork [4] %350 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %351#3, %347 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %351#2, %349#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %351#0, %334#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %trueResult_102, %falseResult_103 = cond_br %351#1, %result_94 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %352 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %352, %0#0 : <i32>, <>
  }
}

