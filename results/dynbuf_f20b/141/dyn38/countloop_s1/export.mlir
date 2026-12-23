module {
  handshake.func @countloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %11 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 3 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i32} : <>, <i32>
    %18 = addi %8#2, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %20 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %21 = cmpi ult, %20, %15 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %24 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %23#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %25 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %26:3 = fork [3] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %27 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %23#4, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %28 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i2>
    %trueResult_10, %falseResult_11 = cond_br %23#0, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i2>
    %trueResult_12, %falseResult_13 = cond_br %23#3, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %23#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %29:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i2> to <i32>
    %31:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = -4 : i32} : <>, <i32>
    %37 = subi %falseResult_15, %30 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %40 = addi %39#1, %36 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %41 = shrui %40, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %42 = shli %41, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %43 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %46 = mux %59#1 [%45#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %48:5 = fork [5] %47 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %49 = mux %59#2 [%45#1, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %59#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %53:5 = fork [5] %52 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %54 = mux %59#0 [%29#0, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %55 = mux %59#4 [%39#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = mux %59#5 [%42, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%31#1, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %59:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 4 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %68 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %69 = addi %68, %48#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %71 = xori %70, %53#4 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %72 = addi %48#3, %63 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %74 = addi %71, %73 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %75 = buffer %53#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %76 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %77 = xori %76, %75 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %78 = addi %48#2, %65 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %80 = addi %77, %79 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %81 = buffer %53#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %82 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %83 = xori %82, %81 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %84 = addi %48#1, %67 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %86 = addi %83, %85 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %87 = buffer %53#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %88 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %89 = xori %88, %87 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %90 = addi %48#0, %61 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %92 = buffer %57#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %93 = buffer %91#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %94 = cmpi ne, %93, %92 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i1>
    %96:7 = fork [7] %95 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %97 = buffer %91#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %96#6, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %98 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %96#5, %98 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %99 = buffer %53#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %96#4, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %100 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i2>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i2>
    %trueResult_22, %falseResult_23 = cond_br %96#0, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i2>
    %102 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %96#3, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %103 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %96#2, %104 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %105 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %trueResult_28, %falseResult_29 = cond_br %96#1, %105 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %106 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %107 = constant %106 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 4 : i32} : <>, <i32>
    %108 = addi %falseResult_27, %107 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %109 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %111 = mux %119#1 [%26#0, %110#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i32>
    %113 = mux %119#2 [%26#1, %112] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %114 = mux %119#3 [%26#2, %110#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %115 = mux %119#4 [%trueResult_8, %falseResult_21] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %116 = mux %119#0 [%trueResult_10, %falseResult_23] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i2>, <i2>] to <i2>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i2>
    %118:2 = fork [2] %117 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_12, %falseResult_29]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %119:5 = fork [5] %index_31 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i1>
    %120:3 = fork [3] %result_30 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <>
    %121 = constant %120#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i2} : <>, <i2>
    %122 = cmpi ne, %118#1, %121 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %123:7 = fork [7] %122 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %123#1, %113 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink10"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %123#2, %114 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %124 = constant %120#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %123#6, %124 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %125 = extui %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %126 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %123#3, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %123#0, %118#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_41 {handshake.name = "sink14"} : <i2>
    %trueResult_42, %falseResult_43 = cond_br %123#4, %120#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %123#5, %111 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %127 = mux %142#1 [%trueResult_32, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <i32>
    %131 = mux %142#2 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %132 = mux %142#3 [%125, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %133 = mux %142#4 [%trueResult_38, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %137 = mux %142#0 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i2>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i2>
    %140:2 = fork [2] %139 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i2>
    %141 = extui %140#1 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_58]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %142:5 = fork [5] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i1>
    %143 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %144 = constant %143 {handshake.bb = 6 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %145:2 = fork [2] %144 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %146 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i32>
    %148 = addi %147, %130#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %150 = xori %149, %136#1 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %151 = addi %130#0, %145#1 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %152 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i32>
    %154 = addi %153, %145#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %157 = cmpi ne, %156#1, %141 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %158:6 = fork [6] %157 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %159 = buffer %151, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %158#5, %159 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink16"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %158#4, %150 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %158#3, %156#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink17"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %158#2, %136#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %158#0, %140#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_57 {handshake.name = "sink19"} : <i2>
    %160 = buffer %result_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <>
    %trueResult_58, %falseResult_59 = cond_br %158#1, %160 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %161 = mux %index_61 [%6, %falseResult_45, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%falseResult_3, %falseResult_43, %falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_60 {handshake.name = "sink20"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %161, %0#1 : <i32>, <>
  }
}

