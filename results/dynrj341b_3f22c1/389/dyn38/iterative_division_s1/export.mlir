module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer83"} : <i1>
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
    %9 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i32>
    %10:4 = fork [4] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %12:4 = fork [4] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %13 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %19 = cmpi sgt, %10#3, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20 = subi %16#1, %10#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %21 = select %19[%10#1, %20] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer87"} : <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %26 = cmpi sgt, %12#3, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %27 = subi %16#0, %12#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %28 = select %26[%12#1, %27] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer88"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %31 = cmpi slt, %23#1, %30#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer89"} : <i1>
    %33:6 = fork [6] %32 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %34 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %33#0, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %35 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %36 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %33#5, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %33#4, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %33#3, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %33#2, %23#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %33#1, %30#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %37 = buffer %50#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %38 = buffer %falseResult_27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i32>
    %39 = mux %37 [%falseResult_15, %38] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = mux %50#1 [%35, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %43:8 = fork [8] %42 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %44 = mux %50#2 [%falseResult_9, %falseResult_21] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %50#3 [%falseResult_11, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %50#4 [%falseResult_17, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %49:18 = fork [18] %48 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %50:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %56 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %59 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %60 = constant %59 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %61 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %62 = constant %61 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %63 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %64 = constant %63 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %65 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %66 = constant %65 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %67 = subi %39, %49#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %70:4 = fork [4] %69 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %71 = addi %43#7, %52 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %72 = buffer %49#16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %73 = cmpi slt, %70#3, %72 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %75:3 = fork [3] %74 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %76 = buffer %49#15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %77 = subi %70#2, %76 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %78:3 = fork [3] %77 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %79 = addi %43#6, %54 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %80 = buffer %49#14, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %81 = cmpi slt, %78#2, %80 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %82 = buffer %78#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %83 = select %75#2[%70#1, %82] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %84 = select %75#1[%71, %79] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %85 = buffer %49#13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %86 = cmpi sge, %70#0, %85 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %87 = andi %86, %81 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %89 = ori %75#0, %88 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %91:4 = fork [4] %90 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %92 = buffer %49#12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %93 = buffer %78#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %95 = subi %94, %92 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %96:3 = fork [3] %95 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %97 = addi %43#5, %56 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %98 = buffer %49#11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %99 = cmpi slt, %96#2, %98 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %100 = select %91#3[%83, %96#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %101 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %103 = select %91#2[%102, %97] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %104 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %105 = constant %104 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %106 = xori %91#1, %105 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %107 = andi %106, %99 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %108 = ori %91#0, %107 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %111:4 = fork [4] %110 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %112 = buffer %49#10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %113 = subi %96#0, %112 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %114:3 = fork [3] %113 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %115 = buffer %43#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %116 = addi %115, %58 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %117 = buffer %49#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %118 = cmpi slt, %114#2, %117 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %119 = buffer %114#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %120 = select %111#3[%100, %119] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %121 = select %111#2[%103, %116] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %122 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %123 = constant %122 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %124 = xori %111#1, %123 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %125 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %126 = andi %124, %125 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %127 = ori %111#0, %126 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i1>
    %129:4 = fork [4] %128 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %130 = buffer %49#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %131 = subi %114#0, %130 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %133:3 = fork [3] %132 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %134 = buffer %43#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %135 = addi %134, %60 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %136 = buffer %49#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %137 = cmpi slt, %133#2, %136 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %138 = select %129#3[%120, %133#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %139 = select %129#2[%121, %135] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %140 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %141 = constant %140 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %142 = xori %129#1, %141 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %143 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i1>
    %144 = andi %142, %143 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %145 = buffer %129#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %146 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i1>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i1>
    %148 = ori %145, %147 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %149:4 = fork [4] %148 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %150 = buffer %49#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %151 = buffer %133#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %152 = subi %151, %150 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %153:3 = fork [3] %152 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %154 = addi %43#2, %62 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %155 = buffer %49#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %156 = cmpi slt, %153#2, %155 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %157 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i32>
    %159 = buffer %153#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i32>
    %160 = select %149#3[%158, %159] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %161 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %162 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i32>
    %163 = select %149#2[%161, %162] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %164 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %165 = constant %164 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %166 = buffer %149#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %167 = xori %166, %165 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %168 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i1>
    %169 = andi %167, %168 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %170 = buffer %149#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %172 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i1>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i1>
    %174 = ori %171, %173 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %175:4 = fork [4] %174 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %176 = buffer %49#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %177 = buffer %153#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i32>
    %178 = subi %177, %176 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i32>
    %180:3 = fork [3] %179 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %181 = addi %43#1, %64 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %182 = buffer %49#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %183 = cmpi slt, %180#2, %182 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %184 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i32>
    %185 = buffer %180#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i32>
    %186 = select %175#3[%184, %185] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %187 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i32>
    %189 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %190 = select %175#2[%188, %189] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %191 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %192 = constant %191 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %193 = xori %175#1, %192 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %194 = andi %193, %183 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %195 = ori %175#0, %194 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %196:4 = fork [4] %195 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %197 = buffer %49#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %198 = subi %180#0, %197 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %199 = buffer %198, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %202 = buffer %43#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %203 = addi %202, %66 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %204 = buffer %49#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %205 = cmpi slt, %201#1, %204 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %206 = select %196#3[%186, %201#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %207 = buffer %196#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i1>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i1>
    %209 = select %208[%190, %203] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %210 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %211 = constant %210 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %212 = xori %196#1, %211 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %213 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i1>
    %214 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i1>
    %216 = andi %215, %213 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %217 = buffer %196#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i1>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i1>
    %219 = ori %218, %216 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i1>
    %221:6 = fork [6] %220 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %221#5, %209 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %222 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %221#4, %223 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %224 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %221#3, %225 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %226 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_24, %falseResult_25 = cond_br %221#2, %227 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %228 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %221#1, %229 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %230 = buffer %49#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %221#0, %230 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %231 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i32>
    %232 = mux %237#0 [%231, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %233:2 = fork [2] %232 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %234 = mux %237#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %235 = mux %237#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %236 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <>
    %result_30, %index_31 = control_merge [%236, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %237:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %238 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %239 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %240 = xori %238, %239 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %241 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %242 = constant %241 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %243 = cmpi slt, %240, %242 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %244 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %245 = constant %244 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %246 = subi %245, %233#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %247 = select %243[%246, %233#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer95"} : <i32>
    %250 = mux %index_33 [%8, %249] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %250, %0#1 : <i32>, <>
  }
}

