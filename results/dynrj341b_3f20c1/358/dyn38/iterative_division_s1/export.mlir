module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %9:4 = fork [4] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %12 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %18 = cmpi sgt, %9#3, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19 = subi %15#1, %9#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %20 = select %18[%9#1, %19] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %24 = cmpi sgt, %11#3, %23 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %25 = subi %15#0, %11#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %26 = select %24[%11#1, %25] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %29 = cmpi slt, %21#1, %28#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %31:6 = fork [6] %30 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %32 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %31#0, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %33 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %34 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %31#5, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %31#4, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %31#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %31#2, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %31#1, %28#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %35 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %36 = mux %46#0 [%35, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %46#1 [%33, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %40:8 = fork [8] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %41 = mux %46#2 [%falseResult_9, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %46#3 [%falseResult_11, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %46#4 [%falseResult_17, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %45:18 = fork [18] %44 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %46:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %50 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %56 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %59 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %60 = constant %59 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %61 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %62 = constant %61 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %63 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %64 = subi %63, %45#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %66:4 = fork [4] %65 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %67 = addi %40#7, %48 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %68 = buffer %45#16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %69 = cmpi slt, %66#3, %68 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %70 = buffer %69, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %71:3 = fork [3] %70 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %72 = buffer %45#15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %73 = subi %66#2, %72 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %76 = addi %40#6, %50 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %77 = buffer %45#14, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %78 = cmpi slt, %75#2, %77 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %79 = select %71#2[%66#1, %75#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %80 = buffer %71#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %81 = select %80[%67, %76] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %82 = buffer %45#13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %83 = cmpi sge, %66#0, %82 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %84 = buffer %83, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %85 = andi %84, %78 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %86 = ori %71#0, %85 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %88:4 = fork [4] %87 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %89 = buffer %45#12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %90 = subi %75#0, %89 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %92:3 = fork [3] %91 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %93 = addi %40#5, %52 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %94 = buffer %45#11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %95 = cmpi slt, %92#2, %94 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %96 = select %88#3[%79, %92#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %97 = buffer %88#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %98 = select %97[%81, %93] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %99 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %100 = constant %99 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %101 = xori %88#1, %100 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %102 = andi %101, %95 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %103 = ori %88#0, %102 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i1>
    %105:4 = fork [4] %104 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %106 = buffer %45#10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %107 = subi %92#0, %106 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %109:3 = fork [3] %108 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %110 = addi %40#4, %54 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %111 = buffer %45#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %112 = cmpi slt, %109#2, %111 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %113 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %114 = select %105#3[%113, %109#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %115 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %116 = buffer %105#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %117 = select %116[%115, %110] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %118 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %119 = constant %118 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %120 = xori %105#1, %119 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %121 = andi %120, %112 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %122 = ori %105#0, %121 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i1>
    %124:4 = fork [4] %123 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %125 = buffer %45#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %126 = subi %109#0, %125 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i32>
    %128:3 = fork [3] %127 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %129 = addi %40#3, %56 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %130 = buffer %45#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %131 = cmpi slt, %128#2, %130 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %132 = select %124#3[%114, %128#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %133 = select %124#2[%117, %129] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %134 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %135 = constant %134 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %136 = xori %124#1, %135 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %137 = andi %136, %131 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %138 = ori %124#0, %137 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i1>
    %140:4 = fork [4] %139 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %141 = buffer %45#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %142 = subi %128#0, %141 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %145 = buffer %40#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %146 = addi %145, %58 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %147 = buffer %45#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %148 = cmpi slt, %144#2, %147 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %149 = select %140#3[%132, %144#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %150 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %151 = select %140#2[%150, %146] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %152 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %153 = constant %152 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %154 = xori %140#1, %153 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %155 = andi %154, %148 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %156 = ori %140#0, %155 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i1>
    %158:4 = fork [4] %157 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %159 = buffer %45#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %160 = subi %144#0, %159 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i32>
    %162:3 = fork [3] %161 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %163 = buffer %40#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %164 = addi %163, %60 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %165 = buffer %45#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %166 = cmpi slt, %162#2, %165 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %167 = select %158#3[%149, %162#1] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %168 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %169 = select %158#2[%168, %164] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %170 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %171 = constant %170 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %172 = xori %158#1, %171 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %173 = andi %172, %166 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %174 = ori %158#0, %173 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %176:4 = fork [4] %175 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %177 = buffer %45#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %178 = subi %162#0, %177 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %180 = buffer %40#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %181 = addi %180, %62 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %182 = buffer %45#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %183 = cmpi slt, %179#1, %182 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %184 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %185 = buffer %179#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i32>
    %186 = select %176#3[%184, %185] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %187 = select %176#2[%169, %181] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %188 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %189 = constant %188 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %190 = xori %176#1, %189 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %191 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i1>
    %192 = andi %190, %191 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %193 = ori %176#0, %192 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i1>
    %195:6 = fork [6] %194 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %196 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %195#5, %196 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %197 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %195#4, %198 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %199 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %195#3, %200 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %201 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <>
    %trueResult_24, %falseResult_25 = cond_br %195#2, %201 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %202 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %195#1, %202 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %203 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %195#0, %203 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %204 = mux %209#0 [%34, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %206:2 = fork [2] %205 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %207 = mux %209#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %208 = mux %209#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %209:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %210 = xori %207, %208 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %211 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %212 = constant %211 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %213 = cmpi slt, %210, %212 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %214 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %215 = constant %214 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %216 = subi %215, %206#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %217 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i1>
    %218 = select %217[%216, %206#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %219 = mux %index_33 [%7, %218] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %219, %0#1 : <i32>, <>
  }
}

