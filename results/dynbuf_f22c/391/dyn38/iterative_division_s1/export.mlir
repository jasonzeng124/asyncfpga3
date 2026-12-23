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
    %8 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %14 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <>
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
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %31 = cmpi slt, %24#1, %30#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i1>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i1>
    %34:6 = fork [6] %33 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %35 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %34#0, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %36 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %37 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %34#5, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %34#4, %13#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %34#3, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %34#2, %24#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %34#1, %30#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %38 = mux %54#0 [%falseResult_15, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i32>
    %40 = buffer %39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i32>
    %41 = mux %54#1 [%36, %40] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %42:8 = fork [8] %41 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %43 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i32>
    %45 = mux %54#2 [%falseResult_9, %44] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = buffer %54#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %47 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i32>
    %49 = mux %46 [%falseResult_11, %48] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %falseResult_29, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i32>
    %52 = mux %54#4 [%falseResult_17, %51] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %53:18 = fork [18] %52 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %54:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %56 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %59 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %61 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %62 = constant %61 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %63 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %64 = constant %63 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %65 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %66 = constant %65 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %67 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %68 = constant %67 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %69 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %70 = constant %69 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %71 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %72 = buffer %53#17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %73 = subi %71, %72 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %75:4 = fork [4] %74 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %76 = addi %42#7, %56 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %77 = buffer %53#16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %78 = cmpi slt, %75#3, %77 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %80 = buffer %53#15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %81 = subi %75#2, %80 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %84:3 = fork [3] %83 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %85 = addi %42#6, %58 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %86 = buffer %53#14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %87 = cmpi slt, %84#2, %86 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %88 = buffer %79#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %89 = select %88[%75#1, %84#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %90 = buffer %85, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %91 = select %79#1[%76, %90] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %92 = buffer %53#13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %93 = buffer %75#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %94 = cmpi sge, %93, %92 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %95 = andi %94, %87 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %96 = buffer %79#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %97 = ori %96, %95 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %99:4 = fork [4] %98 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %100 = buffer %53#12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %102 = subi %84#0, %101 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %103:3 = fork [3] %102 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %104 = buffer %42#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %105 = addi %104, %60 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %106 = buffer %53#11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %107 = buffer %106, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %108 = cmpi slt, %103#2, %107 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %109 = buffer %103#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %110 = select %99#3[%89, %109] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %111 = select %99#2[%91, %105] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %112 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %113 = constant %112 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %114 = xori %99#1, %113 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %115 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %116 = andi %114, %115 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %117 = ori %99#0, %116 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i1>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i1>
    %120:4 = fork [4] %119 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %121 = buffer %53#10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %122 = subi %103#0, %121 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %125:3 = fork [3] %124 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %126 = buffer %42#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %128 = addi %127, %62 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %129 = buffer %53#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %131 = cmpi slt, %125#2, %130 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %132 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %133 = select %120#3[%132, %125#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %134 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %136 = select %120#2[%135, %128] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %137 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %138 = constant %137 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %139 = xori %120#1, %138 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %140 = andi %139, %131 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %141 = buffer %120#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i1>
    %142 = ori %141, %140 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i1>
    %144:4 = fork [4] %143 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %145 = buffer %53#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %147 = buffer %125#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %148 = subi %147, %146 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %149:3 = fork [3] %148 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %150 = addi %42#3, %64 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %151 = buffer %53#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %152 = cmpi slt, %149#2, %151 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %153 = select %144#3[%133, %149#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %154 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i32>
    %156 = select %144#2[%136, %155] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %157 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %158 = constant %157 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %159 = xori %144#1, %158 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %160 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i1>
    %161 = andi %159, %160 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %162 = buffer %144#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %163 = ori %162, %161 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i1>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i1>
    %166:4 = fork [4] %165 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %167 = buffer %53#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %169 = buffer %149#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %170 = subi %169, %168 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %171:3 = fork [3] %170 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %172 = buffer %42#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %173 = addi %172, %66 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %174 = buffer %53#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %175 = cmpi slt, %171#2, %174 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %176 = select %166#3[%153, %171#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %177 = select %166#2[%156, %173] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %178 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %179 = constant %178 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %180 = xori %166#1, %179 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %181 = buffer %180, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i1>
    %182 = andi %181, %175 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i1>
    %184 = ori %166#0, %183 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %185:4 = fork [4] %184 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %186 = buffer %53#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %187 = subi %171#0, %186 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %188:3 = fork [3] %187 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %189 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %190 = addi %189, %68 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %191 = buffer %53#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %192 = cmpi slt, %188#2, %191 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %193 = select %185#3[%176, %188#1] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %194 = select %185#2[%177, %190] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %195 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %196 = constant %195 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %197 = xori %185#1, %196 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %198 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i1>
    %199 = andi %197, %198 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %200 = buffer %185#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i1>
    %201 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i1>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i1>
    %203 = ori %200, %202 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %204:4 = fork [4] %203 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %205 = buffer %53#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %206 = subi %188#0, %205 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i32>
    %209:2 = fork [2] %208 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %210 = buffer %42#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %211 = addi %210, %70 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %212 = buffer %53#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %213 = buffer %212, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %214 = buffer %209#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i32>
    %215 = cmpi slt, %214, %213 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %216 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i32>
    %218 = select %204#3[%217, %209#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %219 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %221 = select %204#2[%220, %211] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %222 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %223 = constant %222 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %224 = buffer %204#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i1>
    %225 = xori %224, %223 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %226 = andi %225, %215 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %227 = buffer %204#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i1>
    %228 = ori %227, %226 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %229:6 = fork [6] %228 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %230 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i32>
    %231 = buffer %229#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %231, %230 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %232 = buffer %45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %229#4, %232 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %229#3, %49 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %233 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <>
    %235 = buffer %229#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i1>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %236, %234 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %237 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i32>
    %238 = buffer %229#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %238, %237 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %239 = buffer %53#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %229#0, %239 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %240 = mux %244#0 [%37, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %241:2 = fork [2] %240 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %242 = mux %244#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %243 = mux %244#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %244:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %245 = xori %242, %243 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %246 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %247 = constant %246 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %248 = cmpi slt, %245, %247 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %249 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %250 = constant %249 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %251 = subi %250, %241#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %252 = select %248[%251, %241#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i32>
    %255 = mux %index_33 [%7, %254] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %255, %0#1 : <i32>, <>
  }
}

