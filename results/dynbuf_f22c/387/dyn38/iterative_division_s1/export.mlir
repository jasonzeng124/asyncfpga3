module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extsi %trueResult {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#3, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %8 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %14 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %21 = cmpi sgt, %10#3, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22 = subi %18#1, %10#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %23 = select %21[%10#1, %22] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %27 = cmpi sgt, %13#3, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %28 = subi %18#0, %13#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %29 = select %27[%13#1, %28] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %32 = buffer %24#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <i32>
    %33 = cmpi slt, %32, %31#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i1>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer118"} : <i1>
    %36:6 = fork [6] %35 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %37 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %36#0, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %38 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %39 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %36#5, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %36#4, %13#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %36#3, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %36#2, %24#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %36#1, %31#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %40 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer106"} : <i32>
    %41 = mux %53#0 [%falseResult_15, %40] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %53#1 [%38, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %45:8 = fork [8] %44 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %46 = mux %53#2 [%falseResult_9, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %53#3 [%falseResult_11, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer107"} : <i32>
    %49 = mux %53#4 [%falseResult_17, %48] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %52:18 = fork [18] %51 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %53:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %58 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %59 = constant %58 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %60 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %61 = constant %60 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %62 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %63 = constant %62 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %64 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %65 = constant %64 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %66 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %67 = constant %66 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %68 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %69 = constant %68 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %70 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %72 = subi %71, %52#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %73:4 = fork [4] %72 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %74 = addi %45#7, %55 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %75 = buffer %52#16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %76 = buffer %73#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %78 = cmpi slt, %77, %75 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %80 = subi %73#2, %52#15 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %83:3 = fork [3] %82 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %84 = addi %45#6, %57 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %85 = buffer %52#14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %86 = cmpi slt, %83#2, %85 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %87 = buffer %73#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %88 = select %79#2[%87, %83#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %89 = select %79#1[%74, %84] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %90 = cmpi sge, %73#0, %52#13 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %91 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %93 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %95 = andi %94, %92 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %96 = buffer %79#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %97 = ori %96, %95 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %98:4 = fork [4] %97 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %99 = buffer %52#12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %100 = subi %83#0, %99 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %101 = buffer %100, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %102:3 = fork [3] %101 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %103 = buffer %45#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %104 = addi %103, %59 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %105 = buffer %52#11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %106 = buffer %102#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %107 = cmpi slt, %106, %105 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %108 = select %98#3[%88, %102#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %109 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %110 = select %98#2[%109, %104] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %111 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %112 = constant %111 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %113 = xori %98#1, %112 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %114 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %115 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i1>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i1>
    %117 = andi %116, %114 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %118 = buffer %98#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %120 = ori %119, %117 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i1>
    %122:4 = fork [4] %121 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %123 = buffer %52#10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %124 = buffer %102#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %125 = subi %124, %123 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i32>
    %127:3 = fork [3] %126 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %128 = buffer %45#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %129 = addi %128, %61 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %130 = buffer %52#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %131 = buffer %127#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %132 = cmpi slt, %131, %130 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %133 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %135 = select %122#3[%134, %127#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %136 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %138 = select %122#2[%137, %129] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %139 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %140 = constant %139 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %141 = xori %122#1, %140 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i1>
    %143 = andi %142, %132 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %144 = buffer %122#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i1>
    %145 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i1>
    %146 = ori %144, %145 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i1>
    %148:4 = fork [4] %147 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %149 = buffer %52#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %150 = subi %127#0, %149 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i32>
    %152:3 = fork [3] %151 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %153 = buffer %45#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %154 = addi %153, %63 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %155 = buffer %52#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %156 = cmpi slt, %152#2, %155 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %157 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i32>
    %158 = buffer %148#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i1>
    %159 = select %158[%157, %152#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %160 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i32>
    %161 = buffer %148#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i1>
    %162 = select %161[%160, %154] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %163 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %164 = constant %163 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %165 = buffer %148#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i1>
    %166 = xori %165, %164 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %167 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i1>
    %168 = andi %166, %167 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %169 = buffer %148#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i1>
    %170 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i1>
    %171 = ori %169, %170 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i1>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i1>
    %174:4 = fork [4] %173 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %175 = buffer %52#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %176 = buffer %152#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i32>
    %177 = subi %176, %175 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %178:3 = fork [3] %177 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %179 = addi %45#2, %65 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %180 = buffer %52#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %181 = cmpi slt, %178#2, %180 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %182 = select %174#3[%159, %178#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %183 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i32>
    %185 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i32>
    %187 = select %174#2[%184, %186] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %188 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %189 = constant %188 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %190 = buffer %174#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i1>
    %191 = xori %190, %189 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %192 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i1>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i1>
    %194 = andi %191, %193 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %195 = buffer %174#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i1>
    %196 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i1>
    %197 = ori %195, %196 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %198:4 = fork [4] %197 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %199 = buffer %52#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %200 = subi %178#0, %199 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i32>
    %203:3 = fork [3] %202 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %204 = addi %45#1, %67 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %205 = buffer %52#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %206 = cmpi slt, %203#2, %205 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %207 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i32>
    %209 = buffer %198#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i1>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i1>
    %211 = select %210[%208, %203#1] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %212 = buffer %198#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i1>
    %213 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i32>
    %214 = select %212[%187, %213] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %215 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %216 = constant %215 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %217 = buffer %198#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i1>
    %218 = xori %217, %216 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %219 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i1>
    %220 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <i1>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i1>
    %222 = andi %221, %219 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %223 = buffer %198#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i1>
    %224 = ori %223, %222 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i1>
    %226:4 = fork [4] %225 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %227 = buffer %52#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %228 = buffer %203#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i32>
    %229 = subi %228, %227 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %231 = addi %45#0, %69 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %232 = buffer %52#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %233 = cmpi slt, %230#1, %232 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %234 = select %226#3[%211, %230#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %235 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i32>
    %236 = select %226#2[%214, %235] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %237 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %238 = constant %237 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %239 = buffer %226#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i1>
    %240 = xori %239, %238 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %241 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer99"} : <i1>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer100"} : <i1>
    %243 = andi %240, %242 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %244 = buffer %226#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i1>
    %245 = ori %244, %243 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer104"} : <i1>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer105"} : <i1>
    %248:6 = fork [6] %247 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %249 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer102"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer103"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %248#5, %250 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %251 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %248#4, %252 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %253 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %248#3, %254 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %255 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_24, %falseResult_25 = cond_br %248#2, %256 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %257 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer101"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %248#1, %257 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %258 = buffer %52#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %248#0, %258 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %259 = mux %266#0 [%39, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i32>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i32>
    %262:2 = fork [2] %261 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %263 = mux %266#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %264 = mux %266#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %265 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <>
    %result_30, %index_31 = control_merge [%265, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %266:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %267 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i32>
    %268 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer123"} : <i32>
    %269 = xori %267, %268 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %270 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %271 = constant %270 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %272 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer124"} : <i32>
    %273 = cmpi slt, %272, %271 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %274 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %275 = constant %274 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %276 = subi %275, %262#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %277 = select %273[%276, %262#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer125"} : <i32>
    %279 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer108"} : <i32>
    %280 = buffer %index_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer126"} : <i1>
    %281 = mux %280 [%279, %278] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %281, %0#1 : <i32>, <>
  }
}

