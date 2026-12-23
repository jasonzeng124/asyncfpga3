module {
  handshake.func @expint(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [8 : ui32, 11 : ui32, 6 : ui32], "1" = [9 : ui32], "2" = [3 : ui32, 2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork2"} : <i32>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %4 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 1 : i64} : <>, <i64>
    %7 = addi %2#1, %4 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %8 = cmpi sgt, %1#1, %6 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer159"} : <i1>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer160"} : <i1>
    %11:4 = fork [4] %10 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %11#3, %2#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %11#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %11#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %11#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %12:2 = fork [2] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %13:4 = fork [4] %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer162"} : <i32>
    %15 = extsi %14 {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i32> to <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer163"} : <i64>
    %17 = addi %16, %12#1 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %18 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %19 = extui %18 {handshake.bb = 3 : ui32, handshake.name = "extui1"} : <i1> to <i7>
    %20 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -3554432 : i23} : <>, <i23>
    %21 = extsi %20 {handshake.bb = 1 : ui32, handshake.name = "extsi6"} : <i23> to <i25>
    %22 = extui %21 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i25> to <i64>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %24 = constant %13#2 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -97152 : i18} : <>, <i18>
    %25 = extsi %24 {handshake.bb = 1 : ui32, handshake.name = "extsi7"} : <i18> to <i21>
    %26 = extui %25 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i21> to <i32>
    %27 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer156"} : <i64>
    %28 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer157"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer158"} : <i32>
    %30:2 = fork [2] %falseResult_37 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %31 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer105"} : <i8>
    %32 = trunci %31 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %33 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer110"} : <>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 101 : i8} : <>, <i8>
    %37 = cmpi ult, %30#1, %36 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer111"} : <i1>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer112"} : <i1>
    %40:9 = fork [9] %39 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %40#0, %32 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_7 {handshake.name = "sink2"} : <i7>
    %41 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer103"} : <i64>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer104"} : <i64>
    %43 = buffer %40#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer113"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %43, %42 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %falseResult_9 {handshake.name = "sink3"} : <i64>
    %44 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer102"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %40#2, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %40#3, %29 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink5"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %40#4, %27 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_15 {handshake.name = "sink6"} : <i64>
    %45 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer106"} : <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer107"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %40#5, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink7"} : <i64>
    %47 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer108"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer109"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %40#6, %48 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %40#7, %34#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %49 = constant %34#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %40#8, %49 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_22 {handshake.name = "sink9"} : <i1>
    %50 = extui %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %51 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i7>
    %52 = mux %75#0 [%19, %51] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i7>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i7>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %56 = extui %55#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %57 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i8} : <>, <i8>
    %58 = extui %55#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %60 = buffer %75#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer131"} : <i1>
    %61 = mux %60 [%23#0, %trueResult_8] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %62 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer115"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i64>
    %64 = buffer %75#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer132"} : <i1>
    %65 = mux %64 [%17, %63] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %66 = mux %75#3 [%26, %trueResult_12] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i64>
    %69 = buffer %75#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer133"} : <i1>
    %70 = mux %69 [%23#1, %68] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %71 = mux %75#5 [%12#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %72 = mux %75#6 [%trueResult_2, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %74 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <>
    %result, %index = control_merge [%13#3, %74]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %75:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %84 = constant %83 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %87 = buffer %73#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer128"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer129"} : <i32>
    %89 = addi %88, %59#0 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %90 = muli %59#1, %89 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %91 = subi %81, %90 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer134"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %94 = buffer %93#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer135"} : <i32>
    %95 = extsi %94 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %96 = addi %65, %79 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer136"} : <i64>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer137"} : <i64>
    %99:3 = fork [3] %98 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %100 = muli %70, %95 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %101 = addi %100, %99#2 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer140"} : <i64>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer141"} : <i64>
    %104:2 = fork [2] %103 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %105 = shli %104#1, %84 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %106 = shli %104#0, %86 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %107 = addi %105, %106 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %108:2 = fork [2] %107 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %109 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer123"} : <i32>
    %111 = divsi %93#0, %110 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %112 = extsi %111 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %113 = buffer %99#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer139"} : <i64>
    %114 = addi %113, %112 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %115:2 = fork [2] %114 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %116 = buffer %108#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer144"} : <i64>
    %117 = buffer %116, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer145"} : <i64>
    %118 = buffer %115#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer147"} : <i64>
    %119 = muli %118, %117 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer148"} : <i64>
    %121:2 = fork [2] %120 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %122 = muli %61, %121#1 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %123 = cmpi slt, %121#0, %77 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer151"} : <i1>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer152"} : <i1>
    %126:8 = fork [8] %125 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %127 = addi %56, %57 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i8>
    %128 = buffer %115#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer146"} : <i64>
    %129 = trunci %128 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %130 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer149"} : <i64>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer150"} : <i64>
    %132 = buffer %126#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer153"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %132, %131 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %133 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer124"} : <i64>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer125"} : <i64>
    %trueResult_26, %falseResult_27 = cond_br %126#6, %134 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %135 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer130"} : <>
    %trueResult_28, %falseResult_29 = cond_br %126#5, %135 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %136 = buffer %108#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer142"} : <i64>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer143"} : <i64>
    %trueResult_30, %falseResult_31 = cond_br %126#4, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink10"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %126#3, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink11"} : <i32>
    %138 = buffer %99#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer138"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %126#2, %138 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink12"} : <i64>
    %139 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer154"} : <i8>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer155"} : <i8>
    %trueResult_36, %falseResult_37 = cond_br %126#0, %140 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_36 {handshake.name = "sink13"} : <i8>
    %141 = buffer %73#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer126"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer127"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %126#1, %142 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink14"} : <i32>
    %143 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %144 = constant %143 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %145 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %146 = constant %145 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %147 = muli %trueResult_24, %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %148 = subi %146, %147 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer164"} : <i64>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer165"} : <i64>
    %151:2 = fork [2] %150 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %152 = shrui %151#1, %144 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %153 = xori %152, %151#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %154 = trunci %153 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %155:2 = fork [2] %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i64>
    %156 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer161"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %158:3 = fork [3] %falseResult_5 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %159 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %160 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %161 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %162 = constant %161 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %163:2 = fork [2] %162 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %164 = buffer %157#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer167"} : <i32>
    %165 = cmpi eq, %164, %163#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %166 = constant %160 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %167 = constant %159 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %168 = select %165[%166, %167] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i10>
    %169 = trunci %155#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %170 = subi %163#0, %169 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %171 = extui %168 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %172 = constant %158#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %173 = extui %172 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %174 = constant %158#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %175 = extui %174 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %176 = buffer %206#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i1>
    %177 = buffer %176, bufferType = FIFO_BREAK_NONE, numSlots = 11, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i1>
    %178 = mux %177 [%171, %trueResult_104] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %179 = buffer %trueResult_106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer64"} : <i7>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer65"} : <i7>
    %181 = mux %206#0 [%173, %180] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %182:2 = fork [2] %181 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i7>
    %183 = extui %182#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %184:2 = fork [2] %183 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %185 = buffer %206#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i1>
    %186 = buffer %185, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i1>
    %187 = buffer %trueResult_108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer66"} : <i64>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i64>
    %189 = mux %186 [%175, %188] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %190 = buffer %trueResult_110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer68"} : <i32>
    %191 = mux %206#3 [%falseResult, %190] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %192 = buffer %206#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i1>
    %193 = buffer %trueResult_112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <i64>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i64>
    %195 = mux %192 [%155#0, %194] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %196 = buffer %trueResult_114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i32>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %198 = mux %206#5 [%157#0, %197] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %199:2 = fork [2] %198 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %200 = buffer %trueResult_116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i32>
    %202 = mux %206#6 [%170, %201] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %203:2 = fork [2] %202 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %result_40, %index_41 = control_merge [%158#2, %trueResult_118]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %204 = buffer %index_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer11"} : <i1>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <i1>
    %206:7 = fork [7] %205 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %207 = divsi %203#1, %184#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %208 = extsi %207 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %209 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer4"} : <i64>
    %210 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i64>
    %211 = muli %209, %210 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %212 = cmpi eq, %184#1, %199#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i1>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i1>
    %215:8 = fork [8] %214 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %216 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer5"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %215#7, %217 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %215#6, %195 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %218 = buffer %199#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %215#5, %218 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %219 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %220 = buffer %203#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %215#4, %220 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %221 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer0"} : <i64>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer1"} : <i64>
    %223 = buffer %215#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i1>
    %224 = buffer %223, bufferType = FIFO_BREAK_NONE, numSlots = 11, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %224, %222 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %225 = buffer %182#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer2"} : <i7>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer3"} : <i7>
    %trueResult_52, %falseResult_53 = cond_br %215#0, %226 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i7>
    %227 = buffer %215#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i1>
    %228 = buffer %227, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %228, %211 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %229 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer9"} : <>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_56, %falseResult_57 = cond_br %215#1, %230 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %231:2 = fork [2] %trueResult_42 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %232:4 = fork [4] %trueResult_56 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <>
    %233 = constant %232#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %234 = cmpi sgt, %231#1, %233 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer168"} : <i1>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer169"} : <i1>
    %237:10 = fork [10] %236 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %238 = constant %232#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_58, %falseResult_59 = cond_br %237#2, %238 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %239 = extsi %falseResult_59 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %240 = extsi %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %241 = extui %239 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %242 = extui %240 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %243 = constant %232#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %237#3, %243 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %244 = extui %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %237#9, %231#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %237#8, %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_66, %falseResult_67 = cond_br %237#0, %219 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i7>
    %trueResult_68, %falseResult_69 = cond_br %237#7, %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %237#6, %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_72, %falseResult_73 = cond_br %237#1, %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i7>
    %trueResult_74, %falseResult_75 = cond_br %237#5, %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %237#4, %232#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %245 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer28"} : <i32>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer29"} : <i32>
    %247:2 = fork [2] %246 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %248 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer25"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer26"} : <i32>
    %250:2 = fork [2] %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i7>
    %251 = extui %250#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %252 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer27"} : <i64>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer33"} : <i64>
    %254:2 = fork [2] %253 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i64>
    %255 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %256 = constant %255 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %257 = trunci %254#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer34"} : <i32>
    %259 = subi %256, %258 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %260 = buffer %251, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer32"} : <i32>
    %261 = subi %260, %247#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer35"} : <i32>
    %263 = buffer %262, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer36"} : <i32>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer37"} : <i32>
    %265 = divsi %259, %264 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %266 = extsi %265 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %267 = buffer %250#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer30"} : <i7>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer31"} : <i7>
    %269 = mux %287#2 [%242, %trueResult_80] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %270 = mux %287#3 [%244, %trueResult_82] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer77"} : <i32>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer78"} : <i32>
    %273:2 = fork [2] %272 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %274 = mux %287#4 [%trueResult_62, %trueResult_84] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer79"} : <i32>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer80"} : <i32>
    %277:2 = fork [2] %276 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %278 = mux %287#5 [%trueResult_64, %trueResult_86] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %279 = mux %287#0 [%trueResult_66, %trueResult_88] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer84"} : <i7>
    %281:2 = fork [2] %280 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i7>
    %282 = extui %281#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %283 = mux %287#6 [%trueResult_68, %trueResult_90] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %284 = mux %287#7 [%trueResult_70, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %285 = mux %287#1 [%trueResult_72, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %286 = mux %287#8 [%trueResult_74, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_78, %index_79 = control_merge [%trueResult_76, %trueResult_98]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %287:9 = fork [9] %index_79 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i1>
    %288 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %289 = constant %288 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %290 = addi %273#1, %282 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %291 = extsi %290 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %292 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer75"} : <i64>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer76"} : <i64>
    %294 = buffer %291, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer97"} : <i64>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer98"} : <i64>
    %296 = addi %293, %295 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %297 = addi %273#0, %289 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %298:2 = fork [2] %297 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %299 = cmpi slt, %298#1, %277#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer100"} : <i1>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer101"} : <i1>
    %302:10 = fork [10] %301 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %302#9, %296 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %303 = buffer %298#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer99"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %302#8, %303 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink20"} : <i32>
    %304 = buffer %277#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer81"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %302#7, %304 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %305 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer82"} : <i64>
    %306 = buffer %305, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer83"} : <i64>
    %trueResult_86, %falseResult_87 = cond_br %302#6, %306 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %307 = buffer %281#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer85"} : <i7>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer86"} : <i7>
    %trueResult_88, %falseResult_89 = cond_br %302#0, %308 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i7>
    %309 = buffer %283, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer87"} : <i32>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer88"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %302#5, %310 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %311 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer89"} : <i64>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer90"} : <i64>
    %trueResult_92, %falseResult_93 = cond_br %302#4, %312 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %313 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer91"} : <i7>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer92"} : <i7>
    %trueResult_94, %falseResult_95 = cond_br %302#1, %314 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    %315 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer93"} : <i64>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer94"} : <i64>
    %trueResult_96, %falseResult_97 = cond_br %302#3, %316 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %317 = buffer %result_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer95"} : <>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer96"} : <>
    %trueResult_98, %falseResult_99 = cond_br %302#2, %318 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %319 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer170"} : <i64>
    %320 = mux %340#2 [%319, %falseResult_81] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %321 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer171"} : <i32>
    %322 = mux %340#3 [%321, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %323 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer172"} : <i64>
    %324 = mux %340#4 [%323, %falseResult_87] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer179"} : <i64>
    %326 = buffer %325, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer180"} : <i64>
    %327:4 = fork [4] %326 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i64>
    %328 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer173"} : <i7>
    %329 = mux %340#0 [%328, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %330 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer174"} : <i32>
    %331 = mux %340#5 [%330, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %332 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer175"} : <i64>
    %333 = mux %340#6 [%332, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %334 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer176"} : <i7>
    %335 = mux %340#1 [%334, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %336 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer177"} : <i64>
    %337 = mux %340#7 [%336, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %338:2 = fork [2] %337 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %result_100, %index_101 = control_merge [%falseResult_77, %falseResult_99]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %339 = buffer %index_101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer182"} : <i1>
    %340:8 = fork [8] %339 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i1>
    %341 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %342 = constant %341 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %343 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %344 = constant %343 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %345 = addi %327#3, %344 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %346 = muli %345, %327#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %347 = subi %342, %327#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %348 = buffer %347, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer183"} : <i64>
    %349 = shli %346, %348 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %350 = buffer %338#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer181"} : <i64>
    %351 = buffer %349, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer184"} : <i64>
    %352 = muli %350, %351 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %353 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer178"} : <i64>
    %354 = addi %353, %352 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %355 = extui %329 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %356 = buffer %381#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer49"} : <i1>
    %357 = buffer %356, bufferType = FIFO_BREAK_NONE, numSlots = 12, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer50"} : <i1>
    %358 = mux %357 [%266, %354] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %359 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer38"} : <i32>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer39"} : <i32>
    %361 = buffer %381#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer51"} : <i1>
    %362 = mux %361 [%360, %322] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %363 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer40"} : <i64>
    %364 = buffer %363, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer41"} : <i64>
    %365 = buffer %381#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer52"} : <i1>
    %366 = mux %365 [%364, %327#0] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %367 = buffer %381#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer53"} : <i1>
    %368 = mux %367 [%247#0, %355] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %369 = buffer %381#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer54"} : <i1>
    %370 = mux %369 [%249, %331] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %371 = buffer %381#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer55"} : <i1>
    %372 = buffer %371, bufferType = FIFO_BREAK_NONE, numSlots = 11, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer56"} : <i1>
    %373 = mux %372 [%falseResult_51, %333] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %374 = mux %381#0 [%268, %335] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %375 = extui %374 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %376 = constant %382 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %377 = buffer %254#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer42"} : <i64>
    %378 = buffer %381#7, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer57"} : <i1>
    %379 = mux %378 [%377, %338#0] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %380 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer43"} : <>
    %result_102, %index_103 = control_merge [%380, %result_100]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %381:8 = fork [8] %index_103 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %382 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %383 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %384 = buffer %358, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer44"} : <i64>
    %385 = buffer %384, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer45"} : <i64>
    %386 = buffer %373, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer46"} : <i64>
    %387 = buffer %386, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer47"} : <i64>
    %388 = addi %387, %385 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %389 = addi %375, %376 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %390 = buffer %389, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer58"} : <i8>
    %391 = buffer %390, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer59"} : <i8>
    %392:2 = fork [2] %391 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i8>
    %393 = trunci %392#0 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %394 = constant %383 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %395 = cmpi ult, %392#1, %394 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %396:8 = fork [8] %395 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i1>
    %397 = buffer %396#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer60"} : <i1>
    %398 = buffer %397, bufferType = FIFO_BREAK_NONE, numSlots = 12, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer61"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %398, %388 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %trueResult_106, %falseResult_107 = cond_br %396#0, %393 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i7>
    sink %falseResult_107 {handshake.name = "sink21"} : <i7>
    %399 = buffer %396#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer62"} : <i1>
    %400 = buffer %399, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer63"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %400, %379 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    sink %falseResult_109 {handshake.name = "sink22"} : <i64>
    %trueResult_110, %falseResult_111 = cond_br %396#3, %362 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_111 {handshake.name = "sink23"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %396#4, %366 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink24"} : <i64>
    %trueResult_114, %falseResult_115 = cond_br %396#5, %368 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink25"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %396#6, %370 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_117 {handshake.name = "sink26"} : <i32>
    %401 = buffer %result_102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer48"} : <>
    %trueResult_118, %falseResult_119 = cond_br %396#7, %401 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %402 = mux %index_121 [%50, %falseResult_105] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %403 = buffer %402, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer185"} : <i64>
    %404:2 = fork [2] %403 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i64>
    %result_120, %index_121 = control_merge [%falseResult_21, %falseResult_119]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %405 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %406 = constant %405 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %407 = shrui %404#1, %406 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %408 = xori %404#0, %407 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %409 = trunci %408 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %410 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer166"} : <i32>
    %411 = buffer %409, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer186"} : <i32>
    %412 = mux %index_123 [%410, %411] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_122, %index_123 = control_merge [%trueResult_28, %result_120]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_122 {handshake.name = "sink27"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %412, %0#0 : <i32>, <>
  }
}

