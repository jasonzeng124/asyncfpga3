module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.071428570999999996 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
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
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %26 = cmpi sgt, %12#3, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %27 = subi %15#0, %12#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %28 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %29 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %30 = select %28[%12#1, %29] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %33 = buffer %23#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %34 = cmpi slt, %33, %32#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %36:6 = fork [6] %35 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %37 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %36#0, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %38 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %39 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %36#5, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %36#4, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %36#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %36#2, %23#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %36#1, %32#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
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
    %78 = buffer %50#15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %79 = subi %72#2, %78 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %81:3 = fork [3] %80 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %82 = addi %44#6, %55 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %83 = buffer %50#14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %84 = cmpi slt, %81#2, %83 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %85 = buffer %81#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %86 = select %77#2[%72#1, %85] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %87 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %88 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %89 = select %77#1[%87, %88] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %90 = buffer %50#13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %91 = cmpi sge, %72#0, %90 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %92 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %93 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %94 = andi %93, %92 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %95 = ori %77#0, %94 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %97:4 = fork [4] %96 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %98 = buffer %50#12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %99 = subi %81#0, %98 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %102 = addi %44#5, %57 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %103 = buffer %50#11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %104 = cmpi slt, %101#2, %103 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %105 = buffer %101#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %106 = select %97#3[%86, %105] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %107 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %108 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i32>
    %109 = select %97#2[%107, %108] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %110 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %111 = constant %110 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %112 = xori %97#1, %111 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %113 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i1>
    %114 = andi %112, %113 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %115 = buffer %97#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i1>
    %116 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i1>
    %117 = ori %115, %116 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %118:4 = fork [4] %117 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %119 = buffer %50#10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %120 = subi %101#0, %119 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %122:3 = fork [3] %121 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %123 = addi %44#4, %59 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %124 = buffer %50#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %125 = cmpi slt, %122#2, %124 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %126 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %127 = select %118#3[%126, %122#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %128 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i32>
    %129 = select %118#2[%109, %128] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %130 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %131 = constant %130 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %132 = xori %118#1, %131 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %133 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i1>
    %134 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i1>
    %135 = andi %134, %133 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %136 = buffer %118#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %137 = ori %136, %135 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i1>
    %139:4 = fork [4] %138 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %140 = buffer %50#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %141 = subi %122#0, %140 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i32>
    %143:3 = fork [3] %142 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %144 = addi %44#3, %61 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %145 = buffer %50#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %146 = cmpi slt, %143#2, %145 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %147 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i32>
    %148 = buffer %143#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i32>
    %149 = select %139#3[%147, %148] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %150 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i32>
    %151 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i32>
    %152 = select %139#2[%150, %151] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %153 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %154 = constant %153 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %155 = xori %139#1, %154 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %156 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i1>
    %157 = andi %155, %156 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %158 = buffer %139#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i1>
    %159 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i1>
    %160 = ori %158, %159 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %161:4 = fork [4] %160 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %162 = buffer %50#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %163 = subi %143#0, %162 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i32>
    %165:3 = fork [3] %164 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %166 = addi %44#2, %63 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %167 = buffer %50#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %168 = cmpi slt, %165#2, %167 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %169 = select %161#3[%149, %165#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %170 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i32>
    %171 = select %161#2[%152, %170] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %172 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %173 = constant %172 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %174 = xori %161#1, %173 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %175 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i1>
    %176 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i1>
    %177 = andi %176, %175 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %178 = buffer %161#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i1>
    %179 = ori %178, %177 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i1>
    %181:4 = fork [4] %180 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %182 = buffer %50#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %183 = subi %165#0, %182 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i32>
    %185:3 = fork [3] %184 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %186 = addi %44#1, %65 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %187 = buffer %50#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %188 = cmpi slt, %185#2, %187 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %189 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i32>
    %190 = buffer %185#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i32>
    %191 = select %181#3[%189, %190] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %192 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i32>
    %193 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i32>
    %194 = select %181#2[%192, %193] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %195 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %196 = constant %195 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %197 = xori %181#1, %196 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %198 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i1>
    %199 = andi %197, %198 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %200 = buffer %181#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i1>
    %201 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i1>
    %202 = ori %200, %201 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %203:4 = fork [4] %202 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %204 = buffer %50#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %205 = subi %185#0, %204 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %208 = addi %44#0, %67 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %209 = buffer %50#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %210 = cmpi slt, %207#1, %209 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %211 = select %203#3[%191, %207#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %212 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i32>
    %213 = select %203#2[%194, %212] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %214 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %215 = constant %214 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %216 = xori %203#1, %215 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %217 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i1>
    %218 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i1>
    %219 = andi %218, %217 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %220 = buffer %203#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i1>
    %221 = ori %220, %219 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i1>
    %223:6 = fork [6] %222 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %224 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %223#5, %224 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %225 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %223#4, %226 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %227 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %223#3, %228 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %229 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <>
    %trueResult_24, %falseResult_25 = cond_br %223#2, %229 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %230 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %223#1, %230 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %231 = buffer %50#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %223#0, %231 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %232 = mux %237#0 [%39, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %234:2 = fork [2] %233 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %235 = mux %237#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %236 = mux %237#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %237:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %238 = xori %235, %236 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %239 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %240 = constant %239 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %241 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %242 = cmpi slt, %241, %240 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %243 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %244 = constant %243 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %245 = subi %244, %234#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %246 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i1>
    %247 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %248 = select %246[%247, %234#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %249 = mux %index_33 [%8, %248] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %249, %0#1 : <i32>, <>
  }
}

