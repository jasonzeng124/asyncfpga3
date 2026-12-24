module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer164"} : <i1>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer165"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %7:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %6#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %9 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = buffer %falseResult_69, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer161"} : <i32>
    %11 = mux %26#0 [%7#1, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %15 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer162"} : <i32>
    %16 = mux %26#1 [%9, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %20 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer163"} : <i32>
    %21 = mux %26#2 [%7#0, %20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_71]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %26:3 = fork [3] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %29 = addi %19#1, %14#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %30 = shrsi %29, %28 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %34 = muli %33#1, %33#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %35 = cmpi eq, %34, %24#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %38:5 = fork [5] %37 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %39 = buffer %33#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %38#4, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %40 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_6, %falseResult_7 = cond_br %38#3, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %41 = buffer %24#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %38#2, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %42 = buffer %14#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %38#1, %42 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %43 = buffer %19#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %38#0, %43 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %44 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %47 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %49 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %51 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %53:4 = fork [4] %52 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %58 = muli %53#2, %53#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %60 = cmpi slt, %59, %46#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i1>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %63 = addi %53#1, %57 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %64 = addi %53#0, %55 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %65 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %66 = select %62#1[%65, %50] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %70 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %71 = select %62#0[%48, %70] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %75 = cmpi sgt, %69#1, %74#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %78:4 = fork [4] %77 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %79 = buffer %74#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %78#3, %79 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %80 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <>
    %trueResult_16, %falseResult_17 = cond_br %78#2, %81 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %82 = buffer %46#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %78#1, %82 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %83 = buffer %69#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %78#0, %83 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %84 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %87 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %90 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %92:2 = fork [2] %91 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %93 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %96 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %97 = addi %89#1, %92#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %98 = shrsi %97, %96 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %102 = muli %101#1, %101#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %103 = cmpi eq, %102, %86#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i1>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i1>
    %106:5 = fork [5] %105 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %107 = buffer %101#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %106#4, %107 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %108 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <>
    %trueResult_24, %falseResult_25 = cond_br %106#3, %108 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %109 = buffer %86#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %106#2, %109 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %110 = buffer %89#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %106#1, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %111 = buffer %92#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %106#0, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %112 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %115 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i32>
    %117 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i32>
    %119 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i32>
    %121:4 = fork [4] %120 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %122 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %123 = constant %122 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %124 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %125 = constant %124 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %126 = muli %121#2, %121#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %127 = cmpi slt, %126, %114#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer66"} : <i1>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer67"} : <i1>
    %130:2 = fork [2] %129 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %131 = addi %121#1, %125 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %132 = addi %121#0, %123 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %133 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer68"} : <i32>
    %134 = select %130#1[%133, %116] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer70"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer71"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %138 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer69"} : <i32>
    %139 = select %130#0[%118, %138] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer73"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer74"} : <i32>
    %142:2 = fork [2] %141 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %143 = cmpi sgt, %137#1, %142#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer76"} : <i1>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer77"} : <i1>
    %146:4 = fork [4] %145 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %147 = buffer %142#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer75"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %146#3, %147 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %148 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer65"} : <>
    %trueResult_34, %falseResult_35 = cond_br %146#2, %148 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %149 = buffer %114#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %146#1, %149 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %150 = buffer %137#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer72"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %146#0, %150 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %151 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer80"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <i32>
    %154:2 = fork [2] %153 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %155 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer81"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer85"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer86"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %159 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer88"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer89"} : <i32>
    %161:2 = fork [2] %160 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %162 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <>
    %164 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %165 = constant %164 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %166 = addi %158#1, %161#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %167 = shrsi %166, %165 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer92"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer93"} : <i32>
    %170:3 = fork [3] %169 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %171 = muli %170#1, %170#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %172 = cmpi eq, %171, %154#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer95"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer96"} : <i1>
    %175:5 = fork [5] %174 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %176 = buffer %170#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer94"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %175#4, %176 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %177 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer91"} : <>
    %trueResult_42, %falseResult_43 = cond_br %175#3, %177 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %178 = buffer %154#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %175#2, %178 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %179 = buffer %158#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer87"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %175#1, %179 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %180 = buffer %161#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer90"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %175#0, %180 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %181 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer97"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer98"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %184 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer104"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer105"} : <i32>
    %186:4 = fork [4] %185 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %187 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %188 = constant %187 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %189 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %190 = constant %189 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %191 = muli %186#2, %186#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %192 = cmpi slt, %191, %183#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer107"} : <i1>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer108"} : <i1>
    %195:2 = fork [2] %194 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %196 = addi %186#1, %190 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %197 = addi %186#0, %188 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %198 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer100"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer101"} : <i32>
    %200 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer109"} : <i32>
    %201 = select %195#1[%200, %199] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer111"} : <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer112"} : <i32>
    %204:2 = fork [2] %203 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %205 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer102"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer103"} : <i32>
    %207 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer110"} : <i32>
    %208 = select %195#0[%206, %207] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer113"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer114"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %212 = cmpi sgt, %204#1, %211#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %213:4 = fork [4] %212 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %213#3, %211#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %214 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer106"} : <>
    %trueResult_52, %falseResult_53 = cond_br %213#2, %214 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %215 = buffer %183#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer99"} : <i32>
    %216 = buffer %213#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer115"} : <i1>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer116"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %217, %215 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %213#0, %204#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %218 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer123"} : <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer124"} : <i32>
    %220:2 = fork [2] %219 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %221 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer121"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer122"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer126"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer127"} : <i32>
    %225:2 = fork [2] %224 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %226 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer117"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer118"} : <i32>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer129"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer130"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %231 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer119"} : <>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer120"} : <>
    %233 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %234 = constant %233 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %235 = addi %225#1, %230#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %236 = shrsi %235, %234 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer132"} : <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer133"} : <i32>
    %239:3 = fork [3] %238 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %240 = muli %239#1, %239#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %241 = cmpi eq, %240, %220#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer135"} : <i1>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer136"} : <i1>
    %244:5 = fork [5] %243 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %245 = buffer %239#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer134"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %244#4, %245 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %244#3, %232 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %246 = buffer %220#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer125"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %244#2, %246 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %247 = buffer %225#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer128"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %244#1, %247 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %248 = buffer %230#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer131"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %244#0, %248 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %249 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer141"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer142"} : <i32>
    %251:2 = fork [2] %250 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %252 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer139"} : <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer140"} : <i32>
    %254 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer146"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer147"} : <i32>
    %256:4 = fork [4] %255 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %257 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer137"} : <>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer138"} : <>
    %259 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %260 = constant %259 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %261 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %262 = constant %261 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %263 = muli %256#2, %256#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer149"} : <i32>
    %265 = cmpi slt, %264, %251#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer150"} : <i1>
    %267:2 = fork [2] %266 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %268 = addi %256#1, %262 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %269 = addi %256#0, %260 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %270 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer144"} : <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer145"} : <i32>
    %272 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer151"} : <i32>
    %273 = select %267#1[%272, %271] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer153"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer154"} : <i32>
    %276:2 = fork [2] %275 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %277 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer152"} : <i32>
    %278 = select %267#0[%253, %277] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer156"} : <i32>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer157"} : <i32>
    %281:2 = fork [2] %280 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %282 = cmpi sgt, %276#1, %281#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer159"} : <i1>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer160"} : <i1>
    %285:4 = fork [4] %284 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %286 = buffer %281#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer158"} : <i32>
    %trueResult_68, %falseResult_69 = cond_br %285#3, %286 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %287 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer148"} : <>
    %trueResult_70, %falseResult_71 = cond_br %285#2, %287 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %288 = buffer %276#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer155"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %285#1, %288 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %289 = buffer %251#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer143"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %285#0, %289 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %290 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer166"} : <i32>
    %291 = buffer %index_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer167"} : <i4>
    %292 = mux %291 [%290, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %292, %0#1 : <i32>, <>
  }
}

