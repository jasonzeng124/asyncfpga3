module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = buffer %6#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer1"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %9, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %10:4 = fork [4] %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11:4 = fork [4] %falseResult_5 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %12 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#2 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %18 = cmpi sgt, %10#3, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19 = subi %15#1, %10#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %20 = select %18[%10#1, %19] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %24 = cmpi sgt, %11#3, %23 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %25 = subi %15#0, %11#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %26 = select %24[%11#1, %25] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %28 = cmpi slt, %21#1, %27#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %30:6 = fork [6] %29 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %31 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %30#0, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %32 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %33 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %30#5, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %30#4, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %30#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %30#2, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %30#1, %27#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %34 = mux %50#0 [%falseResult_15, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %falseResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i32>
    %36 = mux %50#1 [%32, %35] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %39:8 = fork [8] %38 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %40 = buffer %50#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %41 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %42 = mux %40 [%falseResult_9, %41] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %falseResult_23, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i32>
    %44 = mux %50#3 [%falseResult_11, %43] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %46 = mux %50#4 [%45, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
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
    %67 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %69 = subi %68, %49#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %70:4 = fork [4] %69 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %71 = addi %39#7, %52 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %72 = cmpi slt, %70#3, %49#16 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %73:3 = fork [3] %72 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %74 = subi %70#2, %49#15 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %76 = addi %39#6, %54 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %77 = cmpi slt, %75#2, %49#14 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %78 = select %73#2[%70#1, %75#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %79 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %80 = buffer %73#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %81 = select %80[%79, %76] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %82 = buffer %49#13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %83 = buffer %70#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %84 = cmpi sge, %83, %82 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %85 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %86 = andi %84, %85 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %87 = buffer %73#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %88 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %89 = ori %87, %88 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %90:4 = fork [4] %89 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %91 = subi %75#0, %49#12 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %93:3 = fork [3] %92 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %94 = addi %39#5, %56 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %95 = buffer %49#11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %96 = cmpi slt, %93#2, %95 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %97 = select %90#3[%78, %93#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %98 = select %90#2[%81, %94] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %99 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %100 = constant %99 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %101 = xori %90#1, %100 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %102 = andi %101, %96 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %103 = buffer %90#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %104 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %105 = ori %103, %104 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %106:4 = fork [4] %105 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %107 = buffer %49#10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %108 = subi %93#0, %107 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %110:3 = fork [3] %109 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %111 = addi %39#4, %58 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %112 = buffer %49#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %113 = cmpi slt, %110#2, %112 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %114 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %115 = select %106#3[%114, %110#1] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %116 = buffer %111, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %117 = select %106#2[%98, %116] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %118 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %119 = constant %118 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %120 = xori %106#1, %119 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %121 = andi %120, %113 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %122 = ori %106#0, %121 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %123:4 = fork [4] %122 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %124 = buffer %49#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %125 = buffer %110#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %126 = subi %125, %124 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %127:3 = fork [3] %126 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %128 = addi %39#3, %60 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %129 = buffer %49#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %130 = buffer %127#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i32>
    %131 = cmpi slt, %130, %129 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %132 = buffer %127#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %133 = select %123#3[%115, %132] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %134 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %135 = buffer %123#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %136 = buffer %128, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %137 = select %135[%134, %136] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %138 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %139 = constant %138 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %140 = xori %123#1, %139 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i1>
    %142 = andi %141, %131 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %143 = buffer %123#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %144 = ori %143, %142 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i1>
    %146:4 = fork [4] %145 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %147 = buffer %49#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %148 = subi %127#0, %147 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %150:3 = fork [3] %149 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %151 = buffer %39#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %152 = addi %151, %62 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %153 = buffer %49#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %154 = cmpi slt, %150#2, %153 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %155 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i32>
    %156 = select %146#3[%155, %150#1] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %157 = select %146#2[%137, %152] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %158 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %159 = constant %158 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %160 = buffer %146#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %161 = xori %160, %159 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %162 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %163 = andi %161, %162 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %164 = buffer %146#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i1>
    %165 = ori %164, %163 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %166:4 = fork [4] %165 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %167 = buffer %49#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %168 = subi %150#0, %167 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i32>
    %170:3 = fork [3] %169 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %171 = buffer %39#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %172 = addi %171, %64 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %173 = buffer %49#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %174 = cmpi slt, %170#2, %173 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %175 = select %166#3[%156, %170#1] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %176 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i32>
    %177 = select %166#2[%176, %172] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %178 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %179 = constant %178 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %180 = xori %166#1, %179 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %181 = andi %180, %174 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %182 = buffer %166#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i1>
    %183 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i1>
    %184 = ori %182, %183 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %185:4 = fork [4] %184 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %186 = buffer %49#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %187 = subi %170#0, %186 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %188:2 = fork [2] %187 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %189 = buffer %39#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %190 = addi %189, %66 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %191 = buffer %49#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %192 = buffer %188#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i32>
    %193 = cmpi slt, %192, %191 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %194 = buffer %188#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i32>
    %195 = select %185#3[%175, %194] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %196 = select %185#2[%177, %190] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %197 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %198 = constant %197 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %199 = xori %185#1, %198 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %200 = andi %199, %193 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %201 = ori %185#0, %200 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i1>
    %203:6 = fork [6] %202 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %204 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %203#5, %204 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %205 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %203#4, %205 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %206 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %203#3, %207 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %208 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <>
    %trueResult_24, %falseResult_25 = cond_br %203#2, %208 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %209 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %203#1, %209 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %210 = buffer %49#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %211 = buffer %203#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %211, %210 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %212 = mux %216#0 [%33, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %213:2 = fork [2] %212 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %214 = mux %216#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %215 = mux %216#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %216:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %217 = xori %214, %215 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %218 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %219 = constant %218 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %220 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %221 = cmpi slt, %220, %219 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %222 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %223 = constant %222 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %224 = subi %223, %213#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %225 = select %221[%224, %213#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %226 = mux %index_33 [%8, %225] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %226, %0#1 : <i32>, <>
  }
}

