module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %5:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %4#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = buffer %falseResult_69, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i32>
    %9 = mux %25#0 [%5#1, %8] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %13 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <i32>
    %14 = mux %25#1 [%7, %13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %18 = buffer %falseResult_75, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer117"} : <i32>
    %19 = mux %25#2 [%5#0, %18] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %23 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <>
    %result, %index = control_merge [%falseResult_1, %24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %28 = addi %17#1, %12#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %29 = shrsi %28, %27 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %32 = muli %31#1, %31#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %33 = cmpi eq, %32, %22#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %36:5 = fork [5] %35 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %37 = buffer %31#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %36#4, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %38 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_6, %falseResult_7 = cond_br %36#3, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %39 = buffer %22#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %36#2, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %40 = buffer %12#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %36#1, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %41 = buffer %17#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %42 = buffer %36#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %42, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %43 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %46 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %48:4 = fork [4] %47 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %50 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %53 = muli %48#2, %48#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %54 = cmpi slt, %53, %45#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %56 = addi %48#1, %52 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %57 = buffer %48#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %58 = addi %57, %50 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %59 = select %55#1[%56, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %63 = select %55#0[%falseResult_11, %58] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %67 = cmpi sgt, %62#1, %66#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %68:4 = fork [4] %67 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %68#3, %66#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %69 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <>
    %trueResult_16, %falseResult_17 = cond_br %68#2, %69 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %70 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %68#1, %70 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %68#0, %62#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %71 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %74 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %77 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %82 = addi %76#1, %79#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %83 = shrsi %82, %81 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %86:3 = fork [3] %85 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %87 = muli %86#1, %86#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %88 = cmpi eq, %87, %73#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i1>
    %91:5 = fork [5] %90 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %92 = buffer %86#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %91#4, %92 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %93 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <>
    %trueResult_24, %falseResult_25 = cond_br %91#3, %93 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %94 = buffer %73#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %91#2, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %95 = buffer %76#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %91#1, %95 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %96 = buffer %79#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %91#0, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %97 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %100 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i32>
    %101 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %103:4 = fork [4] %102 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %104 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %105 = constant %104 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %106 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %107 = constant %106 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %108 = muli %103#2, %103#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %109 = cmpi slt, %108, %99#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %111 = addi %103#1, %107 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %112 = buffer %103#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %113 = addi %112, %105 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %114 = select %110#1[%111, %100] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %118 = select %110#0[%falseResult_31, %113] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %122 = cmpi sgt, %117#1, %121#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %123:4 = fork [4] %122 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %123#3, %121#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %124 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <>
    %trueResult_34, %falseResult_35 = cond_br %123#2, %124 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %125 = buffer %99#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %123#1, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %123#0, %117#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %126 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i32>
    %128:2 = fork [2] %127 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %129 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %132 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i32>
    %134:2 = fork [2] %133 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %135 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <>
    %136 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %137 = constant %136 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %138 = addi %131#1, %134#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %139 = shrsi %138, %137 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i32>
    %142:3 = fork [3] %141 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %143 = muli %142#1, %142#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %144 = cmpi eq, %143, %128#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i1>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i1>
    %147:5 = fork [5] %146 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %148 = buffer %142#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %147#4, %148 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %147#3, %135 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %149 = buffer %128#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %147#2, %149 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %150 = buffer %131#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i32>
    %151 = buffer %147#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %151, %150 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %152 = buffer %134#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %147#0, %152 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %153 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %156 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i32>
    %159:4 = fork [4] %158 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %160 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %161 = constant %160 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %162 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %163 = constant %162 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %164 = muli %159#2, %159#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %165 = cmpi slt, %164, %155#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %167 = addi %159#1, %163 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %168 = buffer %159#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i32>
    %169 = addi %168, %161 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %170 = select %166#1[%167, %falseResult_47] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i32>
    %173:2 = fork [2] %172 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %174 = select %166#0[%falseResult_49, %169] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i32>
    %177:2 = fork [2] %176 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %178 = cmpi sgt, %173#1, %177#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer84"} : <i1>
    %180:4 = fork [4] %179 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %181 = buffer %177#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer83"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %180#3, %181 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %182 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <>
    %184 = buffer %180#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer85"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %184, %183 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %185 = buffer %155#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %180#1, %185 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %186 = buffer %173#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %180#0, %186 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %187 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer86"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer87"} : <i32>
    %189:2 = fork [2] %188 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %190 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer89"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer90"} : <i32>
    %192:2 = fork [2] %191 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %193 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer92"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer93"} : <i32>
    %195:2 = fork [2] %194 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %196 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %197 = constant %196 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %198 = addi %192#1, %195#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %199 = shrsi %198, %197 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer95"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer96"} : <i32>
    %202:3 = fork [3] %201 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %203 = muli %202#1, %202#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %204 = cmpi eq, %203, %189#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer98"} : <i1>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer99"} : <i1>
    %207:5 = fork [5] %206 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %208 = buffer %202#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer97"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %207#4, %208 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %207#3, %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %209 = buffer %189#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer88"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %207#2, %209 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %210 = buffer %192#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer91"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %207#1, %210 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %211 = buffer %195#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer94"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %207#0, %211 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %212 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer102"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer103"} : <i32>
    %214:2 = fork [2] %213 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %215 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer106"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer107"} : <i32>
    %217:4 = fork [4] %216 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %218 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer100"} : <>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer101"} : <>
    %220 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %221 = constant %220 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %222 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %223 = constant %222 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %224 = muli %217#2, %217#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %225 = cmpi slt, %224, %214#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %226:2 = fork [2] %225 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %227 = addi %217#1, %223 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %228 = buffer %217#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer108"} : <i32>
    %229 = addi %228, %221 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %230 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer105"} : <i32>
    %231 = select %226#1[%227, %230] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer109"} : <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer110"} : <i32>
    %234:2 = fork [2] %233 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %235 = select %226#0[%falseResult_67, %229] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer111"} : <i32>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer112"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %239 = cmpi sgt, %234#1, %238#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %240:4 = fork [4] %239 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %240#3, %238#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %240#2, %219 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %240#1, %234#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %241 = buffer %214#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer104"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %240#0, %241 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %242 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer118"} : <i32>
    %243 = buffer %index_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer119"} : <i4>
    %244 = mux %243 [%242, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %244, %0#1 : <i32>, <>
  }
}

