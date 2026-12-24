module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer38"} : <i1>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %7 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %8 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %10 = mux %27#0 [%trueResult, %9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = buffer %27#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %15 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %17 = mux %14 [%7, %16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %19 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %21 = mux %27#2 [%trueResult_2, %20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %25 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <>
    %result, %index = control_merge [%trueResult_4, %26]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %27:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 7 : i32} : <>, <i32>
    %32 = shli %13#1, %31 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %33 = xori %13#0, %32 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %34 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %36 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %38 = addi %37, %35 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %39 = addi %18#0, %29 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %43 = cmpi slt, %42#1, %24#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %44#3, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %44#2, %42#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %44#1, %24#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_11 {handshake.name = "sink3"} : <i32>
    %45 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <>
    %trueResult_12, %falseResult_13 = cond_br %44#0, %45 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %46 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %47 = buffer %index_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %48 = mux %47 [%46, %falseResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %52 = trunci %51#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i8>
    %53 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %54 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <>
    %result_14, %index_15 = control_merge [%54, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %55 = buffer %result_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <>
    %56:3 = fork [3] %55 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %58 = andi %52, %53 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i8>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i8>
    %60 = constant %56#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %61 = cmpi ugt, %59#1, %60 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i8>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i1>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %64:4 = fork [4] %63 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %65 = constant %56#1 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult_16, %falseResult_17 = cond_br %64#3, %65 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    sink %falseResult_17 {handshake.name = "sink4"} : <i1>
    %66 = extui %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i1> to <i8>
    %trueResult_18, %falseResult_19 = cond_br %64#1, %51#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %64#0, %59#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %falseResult_21 {handshake.name = "sink5"} : <i8>
    %trueResult_22, %falseResult_23 = cond_br %64#2, %56#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %67 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i8>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i8>
    %69 = mux %88#0 [%66, %68] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i8>, <i8>] to <i8>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i8>
    %71 = extui %70 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i8> to <i9>
    %72 = constant %93 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %73 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %75 = mux %88#2 [%trueResult_18, %74] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %79 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i8>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i8>
    %81 = mux %88#1 [%trueResult_20, %80] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i8>, <i8>] to <i8>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i8>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i8>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %85 = extui %84#0 {handshake.bb = 3 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %86 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %result_24, %index_25 = control_merge [%trueResult_22, %87]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %88:3 = fork [3] %index_25 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %90 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 40503 : i32} : <>, <i32>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %92 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %93 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %94 = shrui %78#1, %92 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %95 = xori %78#0, %94 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %98 = addi %97, %90 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %99 = addi %71, %72 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i9>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i9>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i9>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i9>
    %103 = trunci %102#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i9> to <i8>
    %104 = cmpi ult, %102#1, %85 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i9>
    %105:4 = fork [4] %104 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %105#0, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i8>
    sink %falseResult_27 {handshake.name = "sink6"} : <i8>
    %trueResult_28, %falseResult_29 = cond_br %105#1, %98 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %105#3, %84#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i8>
    sink %falseResult_31 {handshake.name = "sink7"} : <i8>
    %106 = buffer %result_24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_32, %falseResult_33 = cond_br %105#2, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %107 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %108 = buffer %index_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i1>
    %109 = mux %108 [%107, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_23, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink8"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %109, %0#1 : <i32>, <>
  }
}

