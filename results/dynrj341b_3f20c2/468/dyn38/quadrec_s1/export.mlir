module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.16666666999999999 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %7:6 = fork [6] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#5, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %7#2, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -368449945 : i30} : <>, <i30>
    %trueResult_6, %falseResult_7 = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i30>
    sink %trueResult_6 {handshake.name = "sink2"} : <i30>
    %9 = extsi %falseResult_7 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i30> to <i31>
    %10 = extui %9 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %11 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -59837582 : i27} : <>, <i27>
    %trueResult_8, %falseResult_9 = cond_br %7#1, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i27>
    sink %trueResult_8 {handshake.name = "sink3"} : <i27>
    %12 = extsi %falseResult_9 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %13 = extui %12 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %14 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %17 = constant %21#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %18:5 = fork [5] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %19 = constant %18#4 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1150833019 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %22 = constant %21#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %25 = addi %15#2, %24 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %26 = andi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %27 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %28 = cmpi ult, %27, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %30:8 = fork [8] %29 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %31 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %30#1, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %32 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %34 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %30#2, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %35 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %36 = extui %35 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %37 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %30#7, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %38 = constant %18#2 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %30#3, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %39 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %40 = extui %39 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %30#6, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %30#0, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i2>
    %trueResult_22, %falseResult_23 = cond_br %30#5, %18#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %30#4, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %41 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i2>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %43 = extui %42#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %44:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %45 = constant %44#4 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -1150833019 : i32} : <>, <i32>
    %46 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %47 = subi %46, %43 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %48 = constant %44#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %49 = extui %48 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %50 = constant %44#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %51 = extsi %50 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %52 = extui %51 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %53 = constant %44#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %54 = extsi %53 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %55 = extui %54 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %56 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %57 = mux %74#1 [%49, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %74#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %59 = mux %58 [%52, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %61:4 = fork [4] %60 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %62 = mux %74#3 [%falseResult_15, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = mux %74#4 [%55, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %66 = mux %74#5 [%45, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %68:3 = fork [3] %67 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %69 = mux %74#0 [%42#0, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i2>, <i2>] to <i2>
    %70 = mux %74#6 [%56, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%44#3, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %74:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %79:4 = fork [4] %78 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %80 = xori %65#1, %68#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %81 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %83 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %84 = addi %82, %83 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %85 = buffer %61#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %86 = shrui %85, %79#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %87 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %88 = addi %87, %86 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %90:4 = fork [4] %89 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %91 = buffer %68#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %92 = xori %91, %61#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %93 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %95 = addi %93, %94 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %96 = buffer %79#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %97 = shrui %90#3, %96 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %98 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %99 = addi %98, %97 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %102 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %103 = xori %102, %90#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %104 = buffer %68#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %106 = addi %104, %105 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %107 = buffer %79#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %108 = buffer %101#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %109 = shrui %108, %107 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %110 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %111 = addi %110, %109 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %113:2 = fork [2] %112 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %114 = buffer %90#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %115 = xori %114, %101#1 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %116 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %117 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %118 = addi %116, %117 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %119 = buffer %79#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %120 = shrui %113#1, %119 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %121 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %122 = addi %121, %120 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %123 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %125 = addi %124, %76 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %128 = cmpi ne, %127#1, %73#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %130:8 = fork [8] %129 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %131 = buffer %127#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %130#7, %131 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %132 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %133 = buffer %130#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %133, %132 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %134:2 = fork [2] %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %135 = buffer %90#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %130#5, %135 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %136:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %137 = buffer %101#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %130#4, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %138:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %130#3, %113#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %139:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %140 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i2>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %130#0, %141 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    %142 = buffer %73#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %130#2, %142 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %143 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_40, %falseResult_41 = cond_br %130#1, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %144 = mux %155#1 [%33#0, %139#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = mux %155#2 [%33#1, %136#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = mux %155#3 [%33#2, %138#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = mux %155#4 [%33#3, %134#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %148 = mux %155#5 [%36, %134#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = mux %155#6 [%trueResult_14, %136#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = mux %155#7 [%40, %138#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %151 = mux %155#8 [%trueResult_18, %139#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %152 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i2>
    %153 = mux %155#0 [%152, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %154:2 = fork [2] %153 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i2>
    %result_42, %index_43 = control_merge [%trueResult_22, %falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %155:9 = fork [9] %index_43 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %156:3 = fork [3] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <>
    %157 = constant %156#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i2} : <>, <i2>
    %158 = cmpi ne, %154#1, %157 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i1>
    %160:11 = fork [11] %159 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %160#1, %148 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %160#2, %149 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %160#3, %150 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %160#4, %151 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %161 = constant %156#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %160#10, %161 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %162 = extui %trueResult_52 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %160#0, %154#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_55 {handshake.name = "sink18"} : <i2>
    %trueResult_56, %falseResult_57 = cond_br %160#5, %156#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %160#6, %144 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %160#7, %146 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %160#8, %145 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %160#9, %147 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %163 = buffer %184#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i1>
    %164 = mux %163 [%trueResult_44, %trueResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %167 = mux %184#2 [%trueResult_46, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %168 = mux %184#3 [%trueResult_48, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i32>
    %171:2 = fork [2] %170 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %172 = buffer %184#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i1>
    %173 = buffer %trueResult_74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i32>
    %174 = mux %172 [%trueResult_50, %173] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i32>
    %177:2 = fork [2] %176 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i32>
    %178 = mux %184#5 [%162, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %179 = mux %184#0 [%trueResult_54, %trueResult_78] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i2>, <i2>] to <i2>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i2>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i2>
    %182:2 = fork [2] %181 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i2>
    %183 = extui %182#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i2> to <i32>
    %result_66, %index_67 = control_merge [%trueResult_56, %trueResult_80]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %184:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %185 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %186 = constant %185 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %187 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %188 = constant %187 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 3 : i32} : <>, <i32>
    %189 = xori %171#1, %177#1 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %190 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i32>
    %191 = buffer %190, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i32>
    %193 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i32>
    %194 = addi %192, %193 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %195 = buffer %166#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i32>
    %196 = shrui %195, %188 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %197 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i32>
    %198 = addi %197, %196 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %199 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i32>
    %201 = addi %200, %186 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %204 = cmpi ne, %203#1, %183 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i1>
    %206:7 = fork [7] %205 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %207 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i32>
    %208 = buffer %206#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %208, %207 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %206#5, %171#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %206#4, %177#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %206#3, %166#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %209 = buffer %203#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %206#2, %209 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %210 = buffer %182#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i2>
    %trueResult_78, %falseResult_79 = cond_br %206#0, %210 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i2>
    sink %falseResult_79 {handshake.name = "sink24"} : <i2>
    %211 = buffer %result_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <>
    %trueResult_80, %falseResult_81 = cond_br %206#1, %211 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %212 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i32>
    %213 = mux %218#0 [%falseResult_5, %falseResult_59, %212] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %214 = mux %218#1 [%10, %falseResult_61, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %215 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %216 = mux %218#2 [%falseResult, %215, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %217 = mux %218#3 [%13, %falseResult_65, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %218:4 = fork [4] %index_83 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %219 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %220 = constant %219 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %221 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %222 = constant %221 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %223 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %224 = constant %223 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 3 : i32} : <>, <i32>
    %225 = shli %214, %222 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %226 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i32>
    %227 = shli %226, %220 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %228 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i32>
    %229 = xori %228, %227 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i32>
    %230 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i32>
    %231 = shli %230, %224 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %232 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer83"} : <i32>
    %233 = xori %232, %231 {handshake.bb = 6 : ui32, handshake.name = "xori6"} : <i32>
    %234 = xori %233, %216 {handshake.bb = 6 : ui32, handshake.name = "xori7"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %234, %0#2 : <i32>, <>
  }
}

