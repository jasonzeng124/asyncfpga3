module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %11:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %19 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %20 = cmpi ult, %19, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %22:5 = fork [5] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %24 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %25 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#4, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %22#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %22#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %22#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %26 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i2>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i2>
    %28 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %29:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %30 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %31 = subi %30, %28 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %32 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %33 = extui %32 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %34 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %35 = mux %45#1 [%33, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %45#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %40 = mux %45#0 [%27#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %41 = mux %45#3 [%34, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%29#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %45:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %50:4 = fork [4] %49 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %53:4 = fork [4] %52 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %56:4 = fork [4] %55 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %57 = shli %39#1, %56#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %58 = xori %39#0, %57 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %60 = shrui %59#1, %53#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %61 = xori %59#0, %60 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %64 = shli %63#1, %50#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %65 = xori %63#0, %64 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %67 = buffer %56#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %68 = shli %66#1, %67 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %69 = xori %66#0, %68 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %72 = buffer %53#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %73 = shrui %71#1, %72 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %74 = xori %71#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %76 = buffer %50#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %77 = shli %75#1, %76 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %78 = xori %75#0, %77 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %81 = buffer %56#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %82 = shli %80#1, %81 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %83 = xori %80#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %85 = buffer %53#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %86 = shrui %84#1, %85 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %87 = xori %84#0, %86 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %90 = buffer %50#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %91 = shli %89#1, %90 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %92 = xori %89#0, %91 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %94 = buffer %56#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %95 = shli %93#1, %94 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %96 = xori %93#0, %95 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %99 = buffer %53#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %100 = shrui %98#1, %99 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %101 = xori %98#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %103 = buffer %50#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %104 = shli %102#1, %103 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %105 = xori %102#0, %104 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %106 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %108 = addi %107, %47 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %110 = buffer %109#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %111 = cmpi ne, %110, %44#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %113:5 = fork [5] %112 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i1>
    %114 = buffer %109#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %113#4, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %115 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %113#3, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %116:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %117 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i2>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %113#0, %118 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %119 = buffer %44#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %113#2, %119 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %120 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_22, %falseResult_23 = cond_br %113#1, %120 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %121 = mux %126#1 [%24, %116#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %122 = mux %126#2 [%trueResult_6, %116#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %123 = mux %126#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i2>, <i2>] to <i2>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i2>
    %125:2 = fork [2] %124 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i2>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %126:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %127:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %128 = constant %127#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %129 = cmpi ne, %125#1, %128 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %130:5 = fork [5] %129 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %130#1, %122 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %131 = constant %127#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %130#4, %131 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %132 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %130#0, %125#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    sink %falseResult_31 {handshake.name = "sink9"} : <i2>
    %trueResult_32, %falseResult_33 = cond_br %130#2, %127#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %130#3, %121 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %133 = mux %142#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %137 = mux %142#2 [%132, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = mux %142#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i2>, <i2>] to <i2>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i2>
    %140:2 = fork [2] %139 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i2>
    %141 = extui %140#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %142:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %143 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %144 = constant %143 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %145 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %146 = constant %145 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %147 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %148 = constant %147 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %149 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %150 = constant %149 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %151 = shli %136#1, %150 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i32>
    %152 = xori %136#0, %151 {handshake.bb = 5 : ui32, handshake.name = "xori12"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i32>
    %154 = shrui %153#1, %148 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %155 = xori %153#0, %154 {handshake.bb = 5 : ui32, handshake.name = "xori13"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i32>
    %158 = shli %157#1, %146 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i32>
    %159 = xori %157#0, %158 {handshake.bb = 5 : ui32, handshake.name = "xori14"} : <i32>
    %160 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %162 = addi %161, %144 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %163:2 = fork [2] %162 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %164 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %165 = buffer %163#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i32>
    %166 = cmpi ne, %165, %164 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i1>
    %168:4 = fork [4] %167 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %168#3, %159 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %169 = buffer %163#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %168#2, %169 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %170 = buffer %140#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i2>
    %trueResult_42, %falseResult_43 = cond_br %168#0, %170 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink12"} : <i2>
    %171 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <>
    %trueResult_44, %falseResult_45 = cond_br %168#1, %171 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %172 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %172, %0#0 : <i32>, <>
  }
}

