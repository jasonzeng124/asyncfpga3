module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer101"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer102"} : <i1>
    %7:4 = fork [4] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %9 = extsi %trueResult {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#3, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %10 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i32>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %14:3 = fork [3] %falseResult_1 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = buffer %14#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %20 = cmpi sgt, %11#3, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21 = subi %17#1, %11#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %22 = select %20[%11#1, %21] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %27 = cmpi sgt, %13#3, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %28 = subi %17#0, %13#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %29 = select %27[%13#1, %28] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %32 = cmpi slt, %24#1, %31#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i1>
    %34:6 = fork [6] %33 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %35 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %34#0, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %36 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %37 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %34#5, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %34#4, %13#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %34#3, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %34#2, %24#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %34#1, %31#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %38 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i32>
    %39 = mux %62#0 [%falseResult_15, %38] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %62#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %41 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <i32>
    %43 = mux %40 [%36, %42] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %45 = buffer %44, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %47:8 = fork [8] %46 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %48 = buffer %62#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %49 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i32>
    %51 = mux %48 [%falseResult_9, %50] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %falseResult_23, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i32>
    %54 = mux %62#3 [%falseResult_11, %53] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer99"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer100"} : <i32>
    %57 = mux %62#4 [%falseResult_17, %56] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %59:18 = fork [18] %58 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %60 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %62:5 = fork [5] %61 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %63 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %64 = constant %63 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %65 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %66 = constant %65 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %67 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %68 = constant %67 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %69 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %70 = constant %69 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %71 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %72 = constant %71 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %73 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %74 = constant %73 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %76 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %77 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %78 = constant %77 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %79 = subi %39, %59#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %80:4 = fork [4] %79 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %81 = addi %47#7, %64 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %82 = cmpi slt, %80#3, %59#16 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i1>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i1>
    %85:3 = fork [3] %84 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %86 = subi %80#2, %59#15 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %89:3 = fork [3] %88 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %90 = addi %47#6, %66 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %91 = buffer %59#14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %92 = cmpi slt, %89#2, %91 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %93 = select %85#2[%80#1, %89#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %94 = buffer %85#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i1>
    %95 = select %94[%81, %90] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %96 = cmpi sge, %80#0, %59#13 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %99 = andi %98, %92 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %100 = ori %85#0, %99 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %101:4 = fork [4] %100 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %102 = buffer %59#12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %103 = subi %89#0, %102 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %105 = addi %47#5, %68 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %106 = buffer %59#11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %107 = cmpi slt, %104#2, %106 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %108 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %109 = select %101#3[%108, %104#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %110 = buffer %101#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %111 = buffer %110, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %112 = select %111[%95, %105] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %113 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %114 = constant %113 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %115 = xori %101#1, %114 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %116 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %117 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i1>
    %119 = andi %118, %116 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %120 = buffer %101#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %122 = ori %121, %119 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %125:4 = fork [4] %124 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %126 = buffer %59#10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %127 = subi %104#0, %126 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %128:3 = fork [3] %127 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %129 = buffer %47#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %130 = addi %129, %70 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %131 = buffer %59#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %132 = buffer %128#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %134 = cmpi slt, %133, %131 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %135 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %137 = buffer %128#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %138 = select %125#3[%136, %137] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %139 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %141 = buffer %125#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i1>
    %142 = select %141[%140, %130] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %143 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %144 = constant %143 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %145 = xori %125#1, %144 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %146 = andi %145, %134 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %147 = ori %125#0, %146 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %150:4 = fork [4] %149 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %151 = buffer %59#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %152 = buffer %128#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i32>
    %153 = subi %152, %151 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i32>
    %156:3 = fork [3] %155 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %157 = addi %47#3, %72 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %158 = buffer %59#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %159 = cmpi slt, %156#2, %158 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %160 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %162 = select %150#3[%161, %156#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %163 = buffer %150#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i1>
    %164 = select %163[%142, %157] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %165 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %166 = constant %165 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %167 = xori %150#1, %166 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %168 = andi %167, %159 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %169 = buffer %150#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %170 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i1>
    %171 = ori %169, %170 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i1>
    %173:4 = fork [4] %172 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %174 = buffer %59#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %175 = subi %156#0, %174 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %176:3 = fork [3] %175 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %177 = addi %47#2, %74 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %178 = buffer %59#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %179 = buffer %176#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i32>
    %180 = cmpi slt, %179, %178 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %181 = buffer %176#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %182 = select %173#3[%162, %181] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %183 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i32>
    %185 = buffer %173#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i1>
    %186 = buffer %185, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i1>
    %187 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i32>
    %189 = select %186[%184, %188] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %190 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %191 = constant %190 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %192 = xori %173#1, %191 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %193 = andi %192, %180 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %194 = buffer %173#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i1>
    %195 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i1>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i1>
    %197 = ori %194, %196 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i1>
    %199:4 = fork [4] %198 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %200 = buffer %59#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %201 = buffer %176#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i32>
    %202 = subi %201, %200 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %203:3 = fork [3] %202 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %204 = addi %47#1, %76 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %205 = buffer %59#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %206 = cmpi slt, %203#2, %205 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %207 = buffer %203#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i32>
    %208 = select %199#3[%182, %207] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %209 = select %199#2[%189, %204] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %210 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %211 = constant %210 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %212 = buffer %199#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i1>
    %213 = xori %212, %211 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %214 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i1>
    %216 = andi %213, %215 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %217 = ori %199#0, %216 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %218:4 = fork [4] %217 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %219 = buffer %59#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %220 = subi %203#0, %219 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i32>
    %223:2 = fork [2] %222 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %224 = buffer %47#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %225 = addi %224, %78 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %226 = buffer %59#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %227 = cmpi slt, %223#1, %226 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %228 = select %218#3[%208, %223#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %229 = buffer %218#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i1>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i1>
    %231 = select %230[%209, %225] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %232 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %233 = constant %232 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %234 = xori %218#1, %233 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %235 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i1>
    %236 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i1>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i1>
    %238 = andi %237, %235 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %239 = buffer %218#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i1>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i1>
    %241 = ori %240, %238 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %242:6 = fork [6] %241 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %242#5, %231 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %242#4, %51 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %243 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %242#3, %243 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %244 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <>
    %trueResult_24, %falseResult_25 = cond_br %242#2, %245 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %246 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i32>
    %248 = buffer %242#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %248, %247 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %249 = buffer %59#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %242#0, %249 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %250 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i32>
    %251 = mux %260#0 [%250, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i32>
    %253:2 = fork [2] %252 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %254 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i32>
    %255 = mux %260#1 [%254, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %256 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i32>
    %257 = mux %260#2 [%256, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %258 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer113"} : <>
    %result_30, %index_31 = control_merge [%259, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %260:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %261 = xori %255, %257 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %262 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %263 = constant %262 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %264 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer115"} : <i32>
    %265 = cmpi slt, %264, %263 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %266 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %267 = constant %266 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %268 = subi %267, %253#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %269 = select %265[%268, %253#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i32>
    %271 = mux %index_33 [%9, %270] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %271, %0#1 : <i32>, <>
  }
}

