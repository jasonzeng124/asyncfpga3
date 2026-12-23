module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 4 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer42"} : <i1>
    %5:5 = fork [5] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %9 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %10 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %11 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %5#4, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %5#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %12:2 = fork [2] %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i64>
    sink %trueResult_4 {handshake.name = "sink0"} : <i64>
    %trueResult_6, %falseResult_7 = cond_br %5#2, %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %13 = mux %25#0 [%12#1, %falseResult_29] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = mux %25#1 [%10, %falseResult_25] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %25#2 [%7, %falseResult_23] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %18 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %19 = buffer %25#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %21 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i64>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i64>
    %23 = mux %20 [%12#0, %22] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %24 = mux %25#4 [%falseResult_7, %falseResult_33] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_27]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %28 = andi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %29 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %30 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %32 = cmpi eq, %31, %29 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %34:6 = fork [6] %33 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %34#0, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %35 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %37 = buffer %34#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %37, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %38 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %34#2, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %40 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %34#3, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %42 = buffer %16#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %34#4, %43 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %44 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %46 = buffer %34#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %46, %45 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %47 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i64>
    %48 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i64>
    %49 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i64>
    %50 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i64>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i64} : <>, <i64>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %54 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i64>
    %55 = shrui %54, %53#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i64>
    %56 = shrui %49, %53#0 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %57 = buffer %trueResult_18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <>
    %58 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i64>
    %60:3 = fork [3] %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %61:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i64} : <>, <i64>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %65 = xori %61#1, %60#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %66 = shrui %65, %64#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %67 = andi %61#0, %60#1 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i64>
    %68 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %69 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %70 = addi %68, %69 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %71 = shrui %falseResult_15, %64#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %73 = addi %72, %59#1 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %76 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i64>
    %77 = buffer %87#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i1>
    %78 = mux %77 [%55, %76] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %79 = buffer %87#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i1>
    %80 = mux %79 [%56, %75] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %81 = mux %87#2 [%47, %59#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %82 = buffer %60#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i64>
    %83 = buffer %87#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i1>
    %84 = mux %83 [%trueResult_10, %82] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %85 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i64>
    %86 = mux %87#4 [%48, %85] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %result_20, %index_21 = control_merge [%57, %falseResult_19]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %87:5 = fork [5] %index_21 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %88 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %89 = constant %88 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %90 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %91 = constant %90 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 0 : i64} : <>, <i64>
    %92 = shrui %86, %89 {handshake.bb = 4 : ui32, handshake.name = "shrui4"} : <i64>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i64>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i64>
    %95:2 = fork [2] %94 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %96 = cmpi eq, %95#1, %91 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i64>
    %97:6 = fork [6] %96 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %97#5, %78 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i64>
    %98 = buffer %80, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i64>
    %trueResult_24, %falseResult_25 = cond_br %97#4, %98 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %99 = buffer %result_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <>
    %trueResult_26, %falseResult_27 = cond_br %97#3, %99 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_28, %falseResult_29 = cond_br %97#2, %95#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    sink %trueResult_28 {handshake.name = "sink4"} : <i64>
    %100 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i64>
    %trueResult_30, %falseResult_31 = cond_br %97#1, %100 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink5"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %97#0, %84 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i64>
    sink %trueResult_32 {handshake.name = "sink6"} : <i64>
    %101 = mux %107#0 [%8, %trueResult_22] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i64>
    %103:2 = fork [2] %102 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <i64>
    %104 = mux %107#1 [%11, %trueResult_24] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i64>
    %106:2 = fork [2] %105 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i64>
    %result_34, %index_35 = control_merge [%trueResult_2, %trueResult_26]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %107:2 = fork [2] %index_35 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    sink %result_34 {handshake.name = "sink7"} : <>
    %108 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %109 = constant %108 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 32 : i64} : <>, <i64>
    %110 = xori %103#1, %106#1 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i64>
    %111 = shrui %110, %109 {handshake.bb = 5 : ui32, handshake.name = "shrui5"} : <i64>
    %112 = xori %106#0, %111 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i64>
    %113 = xori %112, %103#0 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i64>
    %114 = trunci %113 {handshake.bb = 5 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %114, %0#2 : <i32>, <>
  }
}

