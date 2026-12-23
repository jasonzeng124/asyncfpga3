module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %14:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %16 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %17:5 = fork [5] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %18 = constant %17#4 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1150833019 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %21 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %24 = addi %14#2, %23 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %25 = andi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %26 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %27 = cmpi ult, %26, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %29:8 = fork [8] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %30 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %29#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %31 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %32:4 = fork [4] %31 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %33 = constant %17#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %29#2, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %34 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %35 = extui %34 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %trueResult_14, %falseResult_15 = cond_br %29#7, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %36 = constant %17#2 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %29#3, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %37 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %38 = extui %37 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %29#6, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %39 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i2>
    %trueResult_20, %falseResult_21 = cond_br %29#0, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i2>
    %trueResult_22, %falseResult_23 = cond_br %29#5, %17#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %40 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %29#4, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %41 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %42:2 = fork [2] %falseResult_21 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %43 = extui %42#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %44:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %45 = constant %44#4 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -1150833019 : i32} : <>, <i32>
    %46 = subi %falseResult_25, %43 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %47 = constant %44#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %49 = constant %44#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %50 = extsi %49 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %51 = extui %50 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %52 = constant %44#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %53 = extsi %52 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %54 = extui %53 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %55 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %56 = mux %77#1 [%48, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %77#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i1>
    %58 = mux %57 [%51, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %61:4 = fork [4] %60 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %62 = mux %77#3 [%41, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = buffer %77#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %64 = mux %63 [%54, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %68 = buffer %77#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %69 = mux %68 [%45, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %71:3 = fork [3] %70 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %72 = mux %77#0 [%42#0, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i2>, <i2>] to <i2>
    %73 = mux %77#6 [%55, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%44#3, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %77:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %82:4 = fork [4] %81 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %83 = buffer %71#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %84 = xori %67#1, %83 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %85 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %87 = addi %86, %84 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %88 = shrui %61#3, %82#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %89 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %90 = addi %89, %88 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %91:4 = fork [4] %90 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %92 = buffer %71#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %93 = xori %92, %61#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %94 = buffer %67#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %95 = addi %94, %93 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %96 = buffer %82#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %97 = buffer %91#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %98 = shrui %97, %96 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %99 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %100 = addi %99, %98 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %102 = xori %61#1, %91#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %103 = buffer %71#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %104 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %105 = addi %103, %104 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %106 = buffer %82#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %107 = shrui %101#2, %106 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %108 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %109 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %110 = addi %108, %109 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %112 = buffer %91#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %113 = xori %112, %101#1 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %114 = buffer %61#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %115 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %116 = addi %114, %115 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %117 = buffer %82#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %118 = shrui %111#1, %117 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %119 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %120 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %121 = addi %119, %120 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %122 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %124 = addi %123, %79 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %127 = cmpi ne, %126#1, %76#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %128:8 = fork [8] %127 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %128#7, %126#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %129 = buffer %128#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %129, %121 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %130 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %128#5, %91#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %132:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %133 = buffer %128#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %133, %101#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %134:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %135 = buffer %128#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %135, %111#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %136 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %138 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i2>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %128#0, %139 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    %trueResult_38, %falseResult_39 = cond_br %128#2, %76#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %140 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_40, %falseResult_41 = cond_br %128#1, %140 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %141 = mux %153#1 [%32#0, %137#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %142 = mux %153#2 [%32#1, %132#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %143 = mux %153#3 [%32#2, %134#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = mux %153#4 [%32#3, %131#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = mux %153#5 [%35, %131#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = mux %153#6 [%trueResult_14, %132#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = mux %153#7 [%38, %134#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %148 = mux %153#8 [%trueResult_18, %137#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = mux %153#0 [%trueResult_20, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i2>
    %151:2 = fork [2] %150 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i2>
    %152 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <>
    %result_42, %index_43 = control_merge [%trueResult_22, %152]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %153:9 = fork [9] %index_43 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %154:3 = fork [3] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <>
    %155 = constant %154#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i2} : <>, <i2>
    %156 = cmpi ne, %151#1, %155 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %157:11 = fork [11] %156 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %157#1, %145 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %157#2, %146 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %158 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %157#3, %158 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %157#4, %148 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %159 = constant %154#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %157#10, %159 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %160 = extui %trueResult_52 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %157#0, %151#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_55 {handshake.name = "sink18"} : <i2>
    %trueResult_56, %falseResult_57 = cond_br %157#5, %154#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %157#6, %141 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %157#7, %143 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %161 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %162 = buffer %157#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_62, %falseResult_63 = cond_br %162, %161 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %157#9, %144 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %163 = mux %182#1 [%trueResult_44, %trueResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %167 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i32>
    %168 = mux %182#2 [%167, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %169 = mux %182#3 [%trueResult_48, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i32>
    %171:2 = fork [2] %170 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %172 = mux %182#4 [%trueResult_50, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i32>
    %176 = mux %182#5 [%160, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %177 = mux %182#0 [%trueResult_54, %trueResult_78] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i2>, <i2>] to <i2>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i2>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i2>
    %180:2 = fork [2] %179 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i2>
    %181 = extui %180#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i2> to <i32>
    %result_66, %index_67 = control_merge [%trueResult_56, %trueResult_80]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %182:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %183 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %184 = constant %183 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %185 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %186 = constant %185 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 3 : i32} : <>, <i32>
    %187 = buffer %171#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i32>
    %188 = xori %187, %175#1 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %189 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i32>
    %191 = addi %190, %188 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %192 = shrui %166#1, %186 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %193 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i32>
    %194 = addi %193, %192 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %195 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i32>
    %197 = addi %196, %184 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i32>
    %199:2 = fork [2] %198 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %200 = cmpi ne, %199#1, %181 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %201:7 = fork [7] %200 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %201#6, %194 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %202 = buffer %171#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i32>
    %trueResult_70, %falseResult_71 = cond_br %201#5, %202 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %203 = buffer %175#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %201#4, %203 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %201#3, %166#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %201#2, %199#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %trueResult_78, %falseResult_79 = cond_br %201#0, %180#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i2>
    sink %falseResult_79 {handshake.name = "sink24"} : <i2>
    %204 = buffer %result_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <>
    %trueResult_80, %falseResult_81 = cond_br %201#1, %204 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %205 = mux %212#0 [%falseResult_5, %falseResult_59, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %206 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %207 = mux %212#1 [%10, %206, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %208 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %209 = buffer %212#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i2>
    %210 = mux %209 [%falseResult, %falseResult_63, %208] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %211 = mux %212#3 [%13, %falseResult_65, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %212:4 = fork [4] %index_83 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %213 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %214 = constant %213 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %215 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %216 = constant %215 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %217 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %218 = constant %217 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 3 : i32} : <>, <i32>
    %219 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i32>
    %220 = shli %219, %216 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %221 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i32>
    %222 = shli %221, %214 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %223 = xori %220, %222 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i32>
    %224 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i32>
    %225 = shli %224, %218 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %226 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i32>
    %227 = xori %226, %225 {handshake.bb = 6 : ui32, handshake.name = "xori6"} : <i32>
    %228 = xori %227, %210 {handshake.bb = 6 : ui32, handshake.name = "xori7"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %228, %0#2 : <i32>, <>
  }
}

