module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 4 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4:5 = fork [5] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %7 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer55"} : <i1>
    %8 = extui %7 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %9 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %10 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %11 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %4#4, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %4#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %12:2 = fork [2] %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i64>
    sink %trueResult_4 {handshake.name = "sink0"} : <i64>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %13 = buffer %35#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %15 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i64>
    %17 = mux %14 [%12#1, %16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %18 = buffer %35#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %19 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i64>
    %20 = mux %18 [%10, %19] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %21 = buffer %35#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %22 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i64>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i64>
    %24 = mux %21 [%6, %23] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %27 = trunci %26#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %28 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %29 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i64>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i64>
    %31 = mux %35#3 [%12#0, %30] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %32 = buffer %35#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %33 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i64>
    %34 = mux %32 [%falseResult_7, %33] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_27]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %35:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %38 = andi %27, %28 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %40 = cmpi eq, %38, %39 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %42:6 = fork [6] %41 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %43 = buffer %31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %42#0, %44 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %42#1, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %42#2, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %45 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %42#3, %46 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %47 = buffer %26#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %48 = buffer %42#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %48, %47 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %49 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %50 = buffer %42#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %50, %49 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %51 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i64>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %53 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i64} : <>, <i64>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %55 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i64>
    %56 = shrui %55, %54#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i64>
    %57 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i64>
    %58 = shrui %57, %54#0 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %59 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i64>
    %60 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i64>
    %61 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i64>
    %64 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %66:3 = fork [3] %65 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %67 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i64} : <>, <i64>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %73 = xori %69#1, %66#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %74 = shrui %73, %72#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %75 = andi %69#0, %66#1 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i64>
    %76 = addi %74, %75 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %77 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %79 = shrui %78, %72#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %80 = addi %79, %63#1 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %81 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %83 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <>
    %84 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i64>
    %85 = mux %97#0 [%56, %84] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %86 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i64>
    %87 = buffer %97#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i1>
    %88 = buffer %58, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i64>
    %89 = mux %87 [%88, %86] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %90 = mux %97#2 [%59, %63#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %91 = mux %97#3 [%60, %66#0] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %92 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i64>
    %94 = mux %97#4 [%93, %82] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %95 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <>
    %96 = buffer %95, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <>
    %result_20, %index_21 = control_merge [%96, %83]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %97:5 = fork [5] %index_21 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %98 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %99 = constant %98 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %100 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %101 = constant %100 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 0 : i64} : <>, <i64>
    %102 = shrui %94, %99 {handshake.bb = 4 : ui32, handshake.name = "shrui4"} : <i64>
    %103:2 = fork [2] %102 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %104 = cmpi eq, %103#1, %101 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i64>
    %105:6 = fork [6] %104 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %106 = buffer %105#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %106, %85 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i64>
    %107 = buffer %105#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %107, %89 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %108 = buffer %result_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <>
    %109 = buffer %105#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i1>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %110, %108 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %111 = buffer %103#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i64>
    %trueResult_28, %falseResult_29 = cond_br %105#2, %111 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    sink %trueResult_28 {handshake.name = "sink4"} : <i64>
    %trueResult_30, %falseResult_31 = cond_br %105#1, %90 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink5"} : <i64>
    %112 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i64>
    %113 = buffer %105#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %113, %112 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i64>
    sink %trueResult_32 {handshake.name = "sink6"} : <i64>
    %114 = mux %122#0 [%8, %trueResult_22] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i64>
    %116:2 = fork [2] %115 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <i64>
    %117 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i64>
    %118 = mux %122#1 [%117, %trueResult_24] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i64>
    %120:2 = fork [2] %119 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i64>
    %result_34, %index_35 = control_merge [%trueResult_2, %trueResult_26]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %121 = buffer %index_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i1>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    sink %result_34 {handshake.name = "sink7"} : <>
    %123 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %124 = constant %123 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 32 : i64} : <>, <i64>
    %125 = xori %116#1, %120#1 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i64>
    %126 = shrui %125, %124 {handshake.bb = 5 : ui32, handshake.name = "shrui5"} : <i64>
    %127 = xori %120#0, %126 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i64>
    %128 = xori %127, %116#0 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i64>
    %129 = trunci %128 {handshake.bb = 5 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %129, %0#2 : <i32>, <>
  }
}

