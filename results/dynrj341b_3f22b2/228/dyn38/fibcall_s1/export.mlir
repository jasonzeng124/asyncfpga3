module {
  handshake.func @fibcall(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %4 = cmpi slt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer53"} : <i1>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer54"} : <i1>
    %7:3 = fork [3] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %10 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#1 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 3 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -2 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %23 = addi %12#1, %22 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %27 = trunci %26#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %28 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %29 = addi %12#0, %20 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %30 = andi %27, %28 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %31 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %32 = cmpi ult, %31, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %35:5 = fork [5] %34 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %36 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %35#1, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %37 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %41 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %35#2, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %42 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %43 = extui %42 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %44 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i2>
    %trueResult_8, %falseResult_9 = cond_br %35#0, %44 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %35#4, %15#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %35#3, %26#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink5"} : <i32>
    %45 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i32>
    %46 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i2>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i2>
    %48 = extui %47#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %49:3 = fork [3] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %50 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i32>
    %51 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i32>
    %52 = subi %50, %51 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %53 = constant %49#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i1>
    %55 = extui %54 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %57 = constant %49#1 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = true} : <>, <i1>
    %58 = extui %57 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %59 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %61 = mux %81#1 [%56#0, %60] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %64 = mux %81#2 [%58, %63] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %66 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %68 = mux %81#3 [%56#1, %67] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = buffer %81#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i1>
    %70 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i2>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i2>
    %72 = mux %69 [%47#0, %71] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %73 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %75 = mux %81#4 [%52, %74] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %79 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <>
    %result, %index = control_merge [%49#2, %80]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %81:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %84 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %85 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %86 = addi %85, %84 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %90 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %92 = addi %89#1, %91 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %96 = buffer %89#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %97 = addi %95#1, %96 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %99 = buffer %95#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %100 = buffer %98#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %102 = addi %101, %99 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %103 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %104 = addi %103, %83 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %108 = cmpi eq, %107#1, %78#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %109:6 = fork [6] %108 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %110 = buffer %109#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %111, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %112:2 = fork [2] %trueResult_14 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %109#4, %98#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %109#0, %72 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %113 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_20, %falseResult_21 = cond_br %109#3, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_22, %falseResult_23 = cond_br %109#2, %107#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_22 {handshake.name = "sink7"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %109#1, %78#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %114 = mux %125#1 [%40#0, %112#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %115 = mux %125#2 [%40#1, %trueResult_16] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %116 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer69"} : <i32>
    %117 = mux %125#3 [%116, %112#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %118 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer70"} : <i2>
    %119 = mux %125#0 [%118, %trueResult_18] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer77"} : <i2>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer78"} : <i2>
    %122:2 = fork [2] %121 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i2>
    %123 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer72"} : <>
    %result_26, %index_27 = control_merge [%123, %trueResult_20]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %124 = buffer %index_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer80"} : <i1>
    %125:4 = fork [4] %124 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i1>
    %126 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer79"} : <>
    %127:3 = fork [3] %126 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %128 = constant %127#0 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 0 : i2} : <>, <i2>
    %129 = cmpi ne, %122#1, %128 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer81"} : <i1>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer82"} : <i1>
    %132:6 = fork [6] %131 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %132#1, %115 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %132#2, %117 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink10"} : <i32>
    %133 = constant %127#1 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %132#5, %133 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink11"} : <i1>
    %134 = extui %trueResult_32 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %132#0, %122#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink12"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %132#3, %127#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %132#4, %114 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %135 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %136 = mux %153#1 [%trueResult_28, %135] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %137 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i32>
    %139 = mux %153#2 [%trueResult_30, %138] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %142:2 = fork [2] %141 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %143 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %144 = mux %153#3 [%134, %143] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i2>
    %146 = mux %153#0 [%trueResult_34, %145] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %147:2 = fork [2] %146 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i2>
    %148 = buffer %147#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i2>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i2>
    %150 = extui %149 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i2> to <i32>
    %151 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %152]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %153:4 = fork [4] %index_41 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i1>
    %154 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %155 = constant %154 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %156 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i32>
    %158 = addi %142#1, %157 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %159 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %160 = addi %159, %155 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %163:2 = fork [2] %162 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %164 = cmpi ne, %163#1, %150 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i1>
    %166:5 = fork [5] %165 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %166#4, %142#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink14"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %166#3, %158 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %167 = buffer %163#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %166#2, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink15"} : <i32>
    %168 = buffer %147#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i2>
    %trueResult_48, %falseResult_49 = cond_br %166#0, %168 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink16"} : <i2>
    %169 = buffer %result_40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <>
    %trueResult_50, %falseResult_51 = cond_br %166#1, %169 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %170 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %171 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer83"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer84"} : <i32>
    %173 = buffer %index_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer85"} : <i2>
    %174 = mux %173 [%170, %172, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%trueResult_0, %falseResult_37, %falseResult_51]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_52 {handshake.name = "sink17"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %174, %0#1 : <i32>, <>
  }
}

