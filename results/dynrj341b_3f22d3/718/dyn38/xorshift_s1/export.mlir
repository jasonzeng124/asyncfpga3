module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %6:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %7 = trunci %6#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %8 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %9:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %12 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %15 = addi %6#2, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %16 = andi %7, %8 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %17 = cmpi ult, %15, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %18:5 = fork [5] %17 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %19 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %18#1, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %20 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %18#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %18#0, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %18#3, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %18#2, %6#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %21:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i2>
    %22 = extui %21#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %23:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %24 = subi %falseResult_13, %22 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %25 = constant %23#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %27 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %29 = mux %43#1 [%26, %28] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %32 = mux %43#2 [%falseResult_7, %31] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %33:2 = fork [2] %32 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %34 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i2>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i2>
    %36 = mux %43#0 [%21#0, %35] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %37 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %39 = mux %43#3 [%24, %38] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %40:2 = fork [2] %39 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %41 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %result, %index = control_merge [%23#1, %42]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %43:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %48:4 = fork [4] %47 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %51:4 = fork [4] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %54:4 = fork [4] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = shli %33#1, %54#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %56 = xori %33#0, %55 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = shrui %57#1, %51#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %59 = xori %57#0, %58 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %61 = shli %60#1, %48#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %62 = xori %60#0, %61 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %64 = shli %63#1, %54#2 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %65 = xori %63#0, %64 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %67 = shrui %66#1, %51#2 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %68 = xori %66#0, %67 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %70 = shli %69#1, %48#2 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %71 = xori %69#0, %70 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %73 = shli %72#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %74 = xori %72#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %76 = shrui %75#1, %51#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %77 = xori %75#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %79 = shli %78#1, %48#1 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %80 = xori %78#0, %79 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %82 = shli %81#1, %54#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %83 = xori %81#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %85 = shrui %84#1, %51#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %86 = xori %84#0, %85 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %88 = shli %87#1, %48#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %89 = xori %87#0, %88 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %90 = addi %29, %45 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %92 = cmpi ne, %91#1, %40#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %93:5 = fork [5] %92 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %93#4, %91#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %93#3, %89 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %94:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %93#0, %36 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %93#2, %40#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %93#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %95 = mux %99#1 [%20, %94#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %96 = mux %99#2 [%trueResult_6, %94#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %97 = mux %99#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i2>, <i2>] to <i2>
    %98:2 = fork [2] %97 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i2>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %99:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %100:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %101 = constant %100#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %102 = cmpi ne, %98#1, %101 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %103:5 = fork [5] %102 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %103#1, %96 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %104 = constant %100#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %103#4, %104 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %105 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %103#0, %98#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    sink %falseResult_31 {handshake.name = "sink9"} : <i2>
    %trueResult_32, %falseResult_33 = cond_br %103#2, %100#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %103#3, %95 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %106 = mux %114#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %107:2 = fork [2] %106 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %108 = mux %114#2 [%105, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = mux %114#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i2>, <i2>] to <i2>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i2>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i2>
    %112:2 = fork [2] %111 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i2>
    %113 = extui %112#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %114:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %115 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %116 = constant %115 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %117 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %118 = constant %117 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %119 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %120 = constant %119 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %121 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %122 = constant %121 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %123 = shli %107#1, %122 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i32>
    %124 = xori %107#0, %123 {handshake.bb = 5 : ui32, handshake.name = "xori12"} : <i32>
    %125:2 = fork [2] %124 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i32>
    %126 = shrui %125#1, %120 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %127 = xori %125#0, %126 {handshake.bb = 5 : ui32, handshake.name = "xori13"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i32>
    %131 = shli %130#1, %118 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i32>
    %132 = xori %130#0, %131 {handshake.bb = 5 : ui32, handshake.name = "xori14"} : <i32>
    %133 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer10"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer11"} : <i32>
    %135 = addi %134, %116 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %137 = cmpi ne, %136#1, %113 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %138:4 = fork [4] %137 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %138#3, %132 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %138#2, %136#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %138#0, %112#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink12"} : <i2>
    %139 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_44, %falseResult_45 = cond_br %138#1, %140 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %141 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %141, %0#0 : <i32>, <>
  }
}

