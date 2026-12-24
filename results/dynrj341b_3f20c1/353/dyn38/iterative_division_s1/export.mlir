module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.041666666999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:4 = fork [4] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %8 = extsi %trueResult {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#3, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %9 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %13:3 = fork [3] %falseResult_1 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %18 = cmpi sgt, %10#3, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19 = subi %15#1, %10#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %20 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %21 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %22 = select %20[%10#1, %21] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %27 = cmpi sgt, %12#3, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %28 = subi %15#0, %12#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %29 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %30 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %31 = select %29[%12#1, %30] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %34 = cmpi slt, %24#1, %33#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %36:6 = fork [6] %35 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %37 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %36#0, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %38 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %39 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %36#5, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %36#4, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %36#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %36#2, %24#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %36#1, %33#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %40 = mux %51#0 [%falseResult_15, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %51#1 [%38, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %44:8 = fork [8] %43 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %45 = mux %51#2 [%falseResult_9, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %51#3 [%falseResult_11, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %51#4 [%falseResult_17, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %50:18 = fork [18] %49 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %51:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %53 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %58 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %59 = constant %58 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %60 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %61 = constant %60 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %62 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %63 = constant %62 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %64 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %65 = constant %64 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %66 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %67 = constant %66 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %68 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %70 = subi %69, %50#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %72:4 = fork [4] %71 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %73 = addi %44#7, %53 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %74 = buffer %50#16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %75 = cmpi slt, %72#3, %74 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %77:3 = fork [3] %76 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %78 = buffer %50#15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %79 = subi %72#2, %78 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %81:3 = fork [3] %80 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %82 = addi %44#6, %55 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %83 = buffer %50#14, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %84 = cmpi slt, %81#2, %83 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %85 = buffer %81#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %86 = select %77#2[%72#1, %85] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %87 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %88 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %89 = select %77#1[%87, %88] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %90 = buffer %50#13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %91 = cmpi sge, %72#0, %90 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %92 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %93 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %94 = andi %93, %92 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i1>
    %96 = ori %77#0, %95 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i1>
    %98:4 = fork [4] %97 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %99 = buffer %50#12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %100 = subi %81#0, %99 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i32>
    %102:3 = fork [3] %101 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %103 = addi %44#5, %57 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %104 = buffer %50#11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %105 = cmpi slt, %102#2, %104 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %106 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %107 = select %98#3[%106, %102#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %108 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %109 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %110 = select %98#2[%108, %109] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %111 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %112 = constant %111 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %113 = xori %98#1, %112 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %114 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i1>
    %115 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %116 = andi %115, %114 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %117 = buffer %98#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i1>
    %118 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %119 = ori %117, %118 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i1>
    %121:4 = fork [4] %120 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %122 = buffer %50#10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %123 = subi %102#0, %122 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %126 = addi %44#4, %59 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %127 = buffer %50#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %128 = cmpi slt, %125#2, %127 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %129 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %130 = select %121#3[%129, %125#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %131 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i32>
    %132 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i32>
    %133 = select %121#2[%131, %132] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %134 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %135 = constant %134 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %136 = xori %121#1, %135 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %137 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i1>
    %138 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i1>
    %139 = andi %138, %137 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %140 = buffer %121#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i1>
    %141 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i1>
    %142 = ori %140, %141 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i1>
    %144:4 = fork [4] %143 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %145 = buffer %50#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %146 = subi %125#0, %145 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %148:3 = fork [3] %147 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %149 = addi %44#3, %61 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %150 = buffer %50#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %151 = cmpi slt, %148#2, %150 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %152 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i32>
    %153 = select %144#3[%152, %148#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %154 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i32>
    %155 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i32>
    %156 = select %144#2[%154, %155] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %157 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %158 = constant %157 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %159 = xori %144#1, %158 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %160 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i1>
    %161 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i1>
    %162 = andi %161, %160 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %163 = buffer %144#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i1>
    %164 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i1>
    %165 = ori %163, %164 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i1>
    %167:4 = fork [4] %166 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %168 = buffer %50#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %169 = subi %148#0, %168 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i32>
    %171:3 = fork [3] %170 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %172 = addi %44#2, %63 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %173 = buffer %50#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %174 = cmpi slt, %171#2, %173 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %175 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i32>
    %176 = select %167#3[%175, %171#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %177 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i32>
    %178 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i32>
    %179 = select %167#2[%177, %178] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %180 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %181 = constant %180 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %182 = xori %167#1, %181 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %183 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i1>
    %184 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i1>
    %185 = andi %184, %183 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %186 = buffer %167#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i1>
    %187 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i1>
    %188 = ori %186, %187 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i1>
    %190:4 = fork [4] %189 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %191 = buffer %50#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %192 = subi %171#0, %191 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i32>
    %194:3 = fork [3] %193 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %195 = addi %44#1, %65 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %196 = buffer %50#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %197 = cmpi slt, %194#2, %196 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %198 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i32>
    %199 = select %190#3[%198, %194#1] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %200 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i32>
    %201 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i32>
    %202 = select %190#2[%200, %201] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %203 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %204 = constant %203 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %205 = xori %190#1, %204 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %206 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i1>
    %207 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i1>
    %208 = andi %207, %206 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %209 = buffer %190#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i1>
    %210 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <i1>
    %211 = ori %209, %210 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i1>
    %213:4 = fork [4] %212 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %214 = buffer %50#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %215 = subi %194#0, %214 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i32>
    %217:2 = fork [2] %216 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %218 = addi %44#0, %67 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %219 = buffer %50#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %220 = cmpi slt, %217#1, %219 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %221 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i32>
    %222 = select %213#3[%221, %217#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %223 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i32>
    %224 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i32>
    %225 = select %213#2[%223, %224] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %226 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %227 = constant %226 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %228 = xori %213#1, %227 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %229 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i1>
    %230 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer101"} : <i1>
    %231 = andi %230, %229 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %232 = buffer %213#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i1>
    %233 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer102"} : <i1>
    %234 = ori %232, %233 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer103"} : <i1>
    %236:6 = fork [6] %235 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %237 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer100"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %236#5, %237 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %238 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %236#4, %239 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %240 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %236#3, %241 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %242 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <>
    %trueResult_24, %falseResult_25 = cond_br %236#2, %242 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %243 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer99"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %236#1, %243 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %244 = buffer %50#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %236#0, %244 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %245 = mux %250#0 [%39, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i32>
    %247:2 = fork [2] %246 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %248 = mux %250#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %249 = mux %250#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %250:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %251 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i32>
    %252 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i32>
    %253 = xori %251, %252 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %254 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %255 = constant %254 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %256 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i32>
    %257 = cmpi slt, %256, %255 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %258 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %259 = constant %258 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %260 = subi %259, %247#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %261 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i1>
    %262 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i32>
    %263 = select %261[%262, %247#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i32>
    %265 = mux %index_33 [%8, %264] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %265, %0#1 : <i32>, <>
  }
}

