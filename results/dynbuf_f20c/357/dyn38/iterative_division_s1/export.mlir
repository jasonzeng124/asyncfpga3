module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32]}>, resNames = ["out0", "end"]} {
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
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %25 = cmpi sgt, %11#3, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %26 = subi %15#0, %11#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %27 = select %25[%11#1, %26] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %30 = cmpi slt, %22#1, %29#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %32:6 = fork [6] %31 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %33 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %32#0, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %34 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %35 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %32#5, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %32#4, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %32#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %32#2, %22#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %32#1, %29#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %36 = mux %49#0 [%falseResult_15, %falseResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %49#1 [%34, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %40:8 = fork [8] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %41 = buffer %49#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %42 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i32>
    %43 = mux %41 [%falseResult_9, %42] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %49#3 [%falseResult_11, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %49#4 [%falseResult_17, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %48:18 = fork [18] %47 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%falseResult_13, %falseResult_25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %49:5 = fork [5] %index {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %53 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %58 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %59 = constant %58 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %60 = source {handshake.bb = 2 : ui32, handshake.name = "source8"} : <>
    %61 = constant %60 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %62 = source {handshake.bb = 2 : ui32, handshake.name = "source9"} : <>
    %63 = constant %62 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 7 : i32} : <>, <i32>
    %64 = source {handshake.bb = 2 : ui32, handshake.name = "source10"} : <>
    %65 = constant %64 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 8 : i32} : <>, <i32>
    %66 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %68 = subi %67, %48#17 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %69:4 = fork [4] %68 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %70 = addi %40#7, %51 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %71 = buffer %48#16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %72 = cmpi slt, %69#3, %71 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %74:3 = fork [3] %73 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %75 = subi %69#2, %48#15 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %77:3 = fork [3] %76 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %78 = addi %40#6, %53 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %79 = buffer %48#14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %80 = cmpi slt, %77#2, %79 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %81 = select %74#2[%69#1, %77#1] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %82 = select %74#1[%70, %78] {handshake.bb = 2 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %83 = cmpi sge, %69#0, %48#13 {handshake.bb = 2 : ui32, handshake.name = "cmpi13"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %85 = andi %84, %80 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %86 = ori %74#0, %85 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %88:4 = fork [4] %87 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %89 = buffer %48#12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %90 = buffer %77#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %91 = subi %90, %89 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %93:3 = fork [3] %92 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %94 = addi %40#5, %55 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %95 = buffer %48#11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %96 = cmpi slt, %93#2, %95 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %97 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %98 = select %88#3[%97, %93#1] {handshake.bb = 2 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %99 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %100 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %101 = select %88#2[%99, %100] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %102 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_5"} : <>
    %103 = constant %102 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_5", value = true} : <>, <i1>
    %104 = xori %88#1, %103 {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %105 = andi %104, %96 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %106 = ori %88#0, %105 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i1>
    %108:4 = fork [4] %107 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %109 = buffer %48#10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %110 = subi %93#0, %109 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %111:3 = fork [3] %110 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %112 = addi %40#4, %57 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %113 = buffer %48#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %114 = buffer %111#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %115 = cmpi slt, %114, %113 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %116 = buffer %111#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %117 = select %108#3[%98, %116] {handshake.bb = 2 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %118 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %119 = select %108#2[%101, %118] {handshake.bb = 2 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %120 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_4"} : <>
    %121 = constant %120 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_4", value = true} : <>, <i1>
    %122 = xori %108#1, %121 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %123 = andi %122, %115 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %124 = ori %108#0, %123 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %126:4 = fork [4] %125 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i1>
    %127 = buffer %48#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %128 = subi %111#0, %127 {handshake.bb = 2 : ui32, handshake.name = "subi6"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %130:3 = fork [3] %129 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i32>
    %131 = buffer %40#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %132 = addi %131, %59 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %133 = buffer %48#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %134 = cmpi slt, %130#2, %133 {handshake.bb = 2 : ui32, handshake.name = "cmpi8"} : <i32>
    %135 = select %126#3[%117, %130#1] {handshake.bb = 2 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %136 = select %126#2[%119, %132] {handshake.bb = 2 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %137 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_3"} : <>
    %138 = constant %137 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_3", value = true} : <>, <i1>
    %139 = xori %126#1, %138 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i1>
    %140 = andi %139, %134 {handshake.bb = 2 : ui32, handshake.name = "andi3"} : <i1>
    %141 = ori %126#0, %140 {handshake.bb = 2 : ui32, handshake.name = "ori3"} : <i1>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i1>
    %143:4 = fork [4] %142 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i1>
    %144 = buffer %48#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %145 = subi %130#0, %144 {handshake.bb = 2 : ui32, handshake.name = "subi7"} : <i32>
    %146:3 = fork [3] %145 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i32>
    %147 = addi %40#2, %61 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i32>
    %148 = buffer %48#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %149 = cmpi slt, %146#2, %148 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %150 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i32>
    %151 = buffer %146#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %152 = select %143#3[%150, %151] {handshake.bb = 2 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %153 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %154 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %155 = select %143#2[%153, %154] {handshake.bb = 2 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %156 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_2"} : <>
    %157 = constant %156 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_2", value = true} : <>, <i1>
    %158 = xori %143#1, %157 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i1>
    %159 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %160 = andi %158, %159 {handshake.bb = 2 : ui32, handshake.name = "andi4"} : <i1>
    %161 = buffer %143#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i1>
    %162 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %163 = ori %161, %162 {handshake.bb = 2 : ui32, handshake.name = "ori4"} : <i1>
    %164:4 = fork [4] %163 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i1>
    %165 = buffer %48#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %166 = subi %146#0, %165 {handshake.bb = 2 : ui32, handshake.name = "subi8"} : <i32>
    %167:3 = fork [3] %166 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i32>
    %168 = buffer %40#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %169 = addi %168, %63 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %170 = buffer %48#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %171 = buffer %167#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i32>
    %172 = cmpi slt, %171, %170 {handshake.bb = 2 : ui32, handshake.name = "cmpi10"} : <i32>
    %173 = buffer %167#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i32>
    %174 = select %164#3[%152, %173] {handshake.bb = 2 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %175 = select %164#2[%155, %169] {handshake.bb = 2 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %176 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %177 = constant %176 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %178 = xori %164#1, %177 {handshake.bb = 2 : ui32, handshake.name = "xori5"} : <i1>
    %179 = andi %178, %172 {handshake.bb = 2 : ui32, handshake.name = "andi5"} : <i1>
    %180 = buffer %164#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %181 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i1>
    %182 = ori %180, %181 {handshake.bb = 2 : ui32, handshake.name = "ori5"} : <i1>
    %183:4 = fork [4] %182 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %184 = buffer %48#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %185 = buffer %167#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i32>
    %186 = subi %185, %184 {handshake.bb = 2 : ui32, handshake.name = "subi9"} : <i32>
    %187:2 = fork [2] %186 {handshake.bb = 2 : ui32, handshake.name = "fork29"} : <i32>
    %188 = addi %40#0, %65 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %189 = buffer %48#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %190 = buffer %187#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i32>
    %191 = cmpi slt, %190, %189 {handshake.bb = 2 : ui32, handshake.name = "cmpi11"} : <i32>
    %192 = select %183#3[%174, %187#0] {handshake.bb = 2 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %193 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i32>
    %194 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i32>
    %195 = select %183#2[%193, %194] {handshake.bb = 2 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %196 = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %197 = constant %196 {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %198 = buffer %183#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i1>
    %199 = xori %198, %197 {handshake.bb = 2 : ui32, handshake.name = "xori6"} : <i1>
    %200 = andi %199, %191 {handshake.bb = 2 : ui32, handshake.name = "andi6"} : <i1>
    %201 = buffer %183#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i1>
    %202 = ori %201, %200 {handshake.bb = 2 : ui32, handshake.name = "ori6"} : <i1>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i1>
    %204:6 = fork [6] %203 {handshake.bb = 2 : ui32, handshake.name = "fork30"} : <i1>
    %205 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %204#5, %205 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %206 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %204#4, %206 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %207 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %204#3, %208 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %209 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <>
    %trueResult_24, %falseResult_25 = cond_br %204#2, %209 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %210 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %204#1, %210 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %211 = buffer %48#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %204#0, %211 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %212 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %213 = mux %217#0 [%35, %212] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %214:2 = fork [2] %213 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %215 = mux %217#1 [%trueResult_8, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %216 = mux %217#2 [%trueResult_10, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_12, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %217:3 = fork [3] %index_31 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i1>
    %218 = xori %215, %216 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %219 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %220 = constant %219 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %221 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %222 = cmpi slt, %221, %220 {handshake.bb = 3 : ui32, handshake.name = "cmpi12"} : <i32>
    %223 = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %224 = constant %223 {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %225 = subi %224, %214#1 {handshake.bb = 3 : ui32, handshake.name = "subi10"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %227 = select %222[%226, %214#0] {handshake.bb = 3 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %228 = mux %index_33 [%7, %227] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %result_30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %228, %0#1 : <i32>, <>
  }
}

