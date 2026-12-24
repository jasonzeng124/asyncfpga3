module {
  handshake.func @horner(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer71"} : <i1>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer72"} : <i1>
    %6:4 = fork [4] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %8 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer73"} : <i1>
    %9 = extui %8 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %14 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %15 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer78"} : <>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer79"} : <>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = constant %19#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %23 = addi %12#2, %22 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %24 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %25 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %26 = cmpi ult, %25, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %29:5 = fork [5] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %30 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %29#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %31 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i32>
    %34:3 = fork [3] %33 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %35 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %29#4, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %37 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i2>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i2>
    %trueResult_10, %falseResult_11 = cond_br %29#0, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i2>
    %trueResult_12, %falseResult_13 = cond_br %29#3, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %29#2, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %39:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %40 = buffer %39#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i2>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i2> to <i32>
    %42:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %47 = constant %46 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -4 : i32} : <>, <i32>
    %48 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i32>
    %50 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <i32>
    %51 = subi %49, %50 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %54 = addi %53#1, %47 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i32>
    %57 = shrui %56, %45#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %58 = shli %57, %45#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %59 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %60 = extui %59 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %63 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %64 = mux %84#1 [%62#0, %63] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %67:5 = fork [5] %66 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %68 = buffer %84#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i1>
    %69 = mux %68 [%62#1, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = buffer %trueResult_20, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %71 = mux %84#3 [%falseResult_9, %70] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %74:5 = fork [5] %73 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %75 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i2>
    %76 = mux %84#0 [%39#0, %75] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %77 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %78 = mux %84#4 [%53#0, %77] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %80 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %81 = mux %84#5 [%58, %80] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %82 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <>
    %result, %index = control_merge [%42#1, %83]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %84:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %87 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %88 = constant %87 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 90 : i32} : <>, <i32>
    %91:4 = fork [4] %90 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %94 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %95 = constant %94 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 3 : i32} : <>, <i32>
    %96 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %98 = muli %97, %74#4 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %99 = buffer %67#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %100 = xori %99, %91#3 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %102 = addi %98, %101 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %103 = addi %67#3, %88 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %104 = buffer %74#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %105 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %106 = muli %105, %104 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %107 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %108 = xori %107, %91#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %111 = addi %106, %110 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %112 = addi %67#2, %93 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %113 = buffer %74#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %114 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %116 = muli %115, %113 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %117 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %118 = xori %117, %91#1 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %121 = addi %116, %120 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %122 = addi %67#1, %95 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %123 = buffer %74#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %124 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %125 = muli %124, %123 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i32>
    %126 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %127 = xori %126, %91#0 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %130 = addi %125, %129 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %131 = addi %67#0, %86 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %133 = buffer %79#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %134 = buffer %132#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %135 = cmpi ne, %134, %133 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %138:7 = fork [7] %137 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %139 = buffer %132#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %138#6, %139 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %140 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %142 = buffer %138#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %142, %141 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %138#4, %74#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %143 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i2>
    %trueResult_22, %falseResult_23 = cond_br %138#0, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i2>
    %144 = buffer %79#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %138#3, %144 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %145 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %138#2, %145 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %146 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %trueResult_28, %falseResult_29 = cond_br %138#1, %146 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %147 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %148 = constant %147 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %149 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer99"} : <i32>
    %150 = addi %149, %148 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %151 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer101"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer102"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %154 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer100"} : <i32>
    %155 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer98"} : <i2>
    %156 = mux %170#1 [%34#0, %153#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %157 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer103"} : <i32>
    %158 = mux %170#2 [%34#1, %157] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %159 = mux %170#3 [%34#2, %153#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %160 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer87"} : <i32>
    %161 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer104"} : <i32>
    %162 = mux %170#4 [%160, %161] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %163 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer88"} : <i2>
    %164 = mux %170#0 [%163, %155] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer107"} : <i2>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer108"} : <i2>
    %167:2 = fork [2] %166 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i2>
    %168 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer89"} : <>
    %result_30, %index_31 = control_merge [%168, %falseResult_29]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %169 = buffer %index_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer110"} : <i1>
    %170:5 = fork [5] %169 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %171 = buffer %result_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer109"} : <>
    %172:3 = fork [3] %171 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <>
    %173 = constant %172#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i2} : <>, <i2>
    %174 = cmpi ne, %167#1, %173 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer111"} : <i1>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer112"} : <i1>
    %177:7 = fork [7] %176 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %177#1, %158 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink10"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %177#2, %159 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %178 = constant %172#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %177#6, %178 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %179 = extui %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %180 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer106"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %177#3, %180 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %177#0, %167#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_41 {handshake.name = "sink14"} : <i2>
    %trueResult_42, %falseResult_43 = cond_br %177#4, %172#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %181 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer105"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %177#5, %181 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %182 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer64"} : <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer65"} : <i32>
    %184 = mux %203#1 [%trueResult_32, %183] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i32>
    %187:2 = fork [2] %186 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %188 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer66"} : <i32>
    %189 = mux %203#2 [%trueResult_34, %188] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %190 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i32>
    %191 = mux %203#3 [%179, %190] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %192 = mux %203#4 [%trueResult_38, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %195:2 = fork [2] %194 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i32>
    %196 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer68"} : <i2>
    %197 = mux %203#0 [%trueResult_40, %196] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %198:2 = fork [2] %197 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i2>
    %199 = buffer %198#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i2>
    %200 = extui %199 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %201 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <>
    %result_46, %index_47 = control_merge [%trueResult_42, %202]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %203:5 = fork [5] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i1>
    %204 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %205 = constant %204 {handshake.bb = 6 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %206:2 = fork [2] %205 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %207 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %208 = constant %207 {handshake.bb = 6 : ui32, handshake.name = "constant22", value = 90 : i32} : <>, <i32>
    %209 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i32>
    %211 = muli %210, %195#1 {handshake.bb = 6 : ui32, handshake.name = "muli4"} : <i32>
    %212 = xori %187#1, %208 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %214 = addi %211, %213 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %215 = addi %187#0, %206#1 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %216 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %218 = addi %217, %206#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %219:2 = fork [2] %218 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %220 = buffer %219#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i32>
    %221 = cmpi ne, %220, %200 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i1>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i1>
    %224:6 = fork [6] %223 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %225 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %224#5, %225 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink16"} : <i32>
    %226 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %224#4, %226 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %227 = buffer %219#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %224#3, %227 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink17"} : <i32>
    %228 = buffer %195#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %229 = buffer %224#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %229, %228 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %230 = buffer %198#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i2>
    %trueResult_56, %falseResult_57 = cond_br %224#0, %230 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_57 {handshake.name = "sink19"} : <i2>
    %231 = buffer %result_46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <>
    %trueResult_58, %falseResult_59 = cond_br %224#1, %231 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %232 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer113"} : <i32>
    %233 = buffer %index_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer114"} : <i2>
    %234 = mux %233 [%9, %232, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%falseResult_3, %falseResult_43, %falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_60 {handshake.name = "sink20"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %234, %0#1 : <i32>, <>
  }
}

