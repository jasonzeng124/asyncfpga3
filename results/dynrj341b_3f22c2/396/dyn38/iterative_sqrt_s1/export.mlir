module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer152"} : <i1>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer153"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %7:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %6#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %9 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %10 = buffer %falseResult_69, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer147"} : <i32>
    %11 = mux %27#0 [%7#1, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %15 = buffer %falseResult_73, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer150"} : <i32>
    %16 = mux %27#1 [%9, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %20 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer151"} : <i32>
    %21 = mux %27#2 [%7#0, %20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %25 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer148"} : <>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer149"} : <>
    %result, %index = control_merge [%falseResult_1, %26]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %27:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %30 = addi %19#1, %14#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %31 = shrsi %30, %29 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %34:3 = fork [3] %33 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %35 = muli %34#1, %34#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %36 = cmpi eq, %35, %24#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %39:5 = fork [5] %38 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %40 = buffer %34#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %39#4, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %41 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_6, %falseResult_7 = cond_br %39#3, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %42 = buffer %24#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %39#2, %42 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %43 = buffer %14#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %39#1, %43 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %44 = buffer %19#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %39#0, %44 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %45 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %48 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %50 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %52 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %54:4 = fork [4] %53 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %56 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %59 = muli %54#2, %54#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %61 = cmpi slt, %60, %47#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %63 = addi %54#1, %58 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %64 = addi %54#0, %56 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %65 = select %62#1[%63, %51] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %69 = buffer %64, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %70 = select %62#0[%49, %69] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %74 = cmpi sgt, %68#1, %73#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %77:4 = fork [4] %76 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %78 = buffer %73#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %77#3, %78 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %79 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <>
    %trueResult_16, %falseResult_17 = cond_br %77#2, %79 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %80 = buffer %47#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %77#1, %80 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %81 = buffer %68#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %77#0, %81 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %82 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %85 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %88 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %92 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %93 = addi %87#1, %90#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %94 = shrsi %93, %92 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %97:3 = fork [3] %96 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %98 = muli %97#1, %97#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %99 = cmpi eq, %98, %84#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %102:5 = fork [5] %101 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %103 = buffer %97#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %102#4, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %104 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_24, %falseResult_25 = cond_br %102#3, %105 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %106 = buffer %84#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %102#2, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %107 = buffer %87#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %102#1, %107 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %108 = buffer %90#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %102#0, %108 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %109 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %112 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i32>
    %114 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i32>
    %116:4 = fork [4] %115 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %117 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %118 = constant %117 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %119 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %120 = constant %119 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %121 = muli %116#2, %116#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i32>
    %123 = cmpi slt, %122, %111#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %124:2 = fork [2] %123 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %125 = addi %116#1, %120 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %126 = addi %116#0, %118 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %127 = select %124#1[%125, %113] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer65"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %131 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i32>
    %133 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i32>
    %134 = select %124#0[%132, %133] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer67"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer68"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %138 = cmpi sgt, %130#1, %137#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer70"} : <i1>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer71"} : <i1>
    %141:4 = fork [4] %140 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %142 = buffer %137#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer69"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %141#3, %142 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %143 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <>
    %trueResult_34, %falseResult_35 = cond_br %141#2, %144 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %145 = buffer %111#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %141#1, %145 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %146 = buffer %130#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer66"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %141#0, %146 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %147 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i32>
    %149:2 = fork [2] %148 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %150 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %153 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer80"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %156 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <>
    %157 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %158 = constant %157 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %159 = addi %152#1, %155#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %160 = shrsi %159, %158 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i32>
    %163:3 = fork [3] %162 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %164 = muli %163#1, %163#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %165 = cmpi eq, %164, %149#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer86"} : <i1>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer87"} : <i1>
    %168:5 = fork [5] %167 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %169 = buffer %163#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer85"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %168#4, %169 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %170 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <>
    %trueResult_42, %falseResult_43 = cond_br %168#3, %170 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %171 = buffer %149#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %168#2, %171 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %172 = buffer %152#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %168#1, %172 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %173 = buffer %155#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer81"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %168#0, %173 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %174 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer90"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer91"} : <i32>
    %176:2 = fork [2] %175 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %177 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer88"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer89"} : <i32>
    %179 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer95"} : <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer96"} : <i32>
    %181:4 = fork [4] %180 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %182 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %183 = constant %182 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %184 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %185 = constant %184 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %186 = muli %181#2, %181#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %187 = cmpi slt, %186, %176#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer100"} : <i1>
    %189:2 = fork [2] %188 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %190 = addi %181#1, %185 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %191 = buffer %181#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer97"} : <i32>
    %192 = addi %191, %183 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %193 = select %189#1[%190, %178] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer101"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer102"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %197 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer93"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer94"} : <i32>
    %199 = select %189#0[%198, %192] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer104"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer105"} : <i32>
    %202:2 = fork [2] %201 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %203 = cmpi sgt, %196#1, %202#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer107"} : <i1>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer108"} : <i1>
    %206:4 = fork [4] %205 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %207 = buffer %202#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer106"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %206#3, %207 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %208 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer98"} : <>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer99"} : <>
    %trueResult_52, %falseResult_53 = cond_br %206#2, %209 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %210 = buffer %176#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer92"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %206#1, %210 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %211 = buffer %196#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer103"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %206#0, %211 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %212 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer110"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer111"} : <i32>
    %214:2 = fork [2] %213 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %215:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %216 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer117"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer118"} : <i32>
    %218:2 = fork [2] %217 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %219 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer109"} : <>
    %220 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %221 = constant %220 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %222 = buffer %215#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer115"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer116"} : <i32>
    %224 = addi %223, %218#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %225 = shrsi %224, %221 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer120"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer121"} : <i32>
    %228:3 = fork [3] %227 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %229 = muli %228#1, %228#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %230 = cmpi eq, %229, %214#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer123"} : <i1>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer124"} : <i1>
    %233:5 = fork [5] %232 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %234 = buffer %228#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer122"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %233#4, %234 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %233#3, %219 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %235 = buffer %214#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer112"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %233#2, %235 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %236 = buffer %215#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer113"} : <i32>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer114"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %233#1, %237 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %238 = buffer %218#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer119"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %233#0, %238 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %239 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer129"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer130"} : <i32>
    %241:2 = fork [2] %240 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %242 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer127"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer128"} : <i32>
    %244 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer134"} : <i32>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer135"} : <i32>
    %246:4 = fork [4] %245 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %247 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer125"} : <>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer126"} : <>
    %249 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %250 = constant %249 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %251 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %252 = constant %251 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %253 = muli %246#2, %246#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %254 = cmpi slt, %253, %241#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer137"} : <i1>
    %256:2 = fork [2] %255 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %257 = addi %246#1, %252 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %258 = addi %246#0, %250 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %259 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer132"} : <i32>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer133"} : <i32>
    %261 = select %256#1[%257, %260] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer139"} : <i32>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer140"} : <i32>
    %264:2 = fork [2] %263 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %265 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer138"} : <i32>
    %266 = select %256#0[%243, %265] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer142"} : <i32>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer143"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %270 = cmpi sgt, %264#1, %269#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer145"} : <i1>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer146"} : <i1>
    %273:4 = fork [4] %272 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %274 = buffer %269#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer144"} : <i32>
    %trueResult_68, %falseResult_69 = cond_br %273#3, %274 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %275 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer136"} : <>
    %trueResult_70, %falseResult_71 = cond_br %273#2, %275 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %276 = buffer %264#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer141"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %273#1, %276 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %277 = buffer %241#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer131"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %273#0, %277 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %278 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer154"} : <i32>
    %279 = buffer %index_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer155"} : <i4>
    %280 = mux %279 [%278, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %280, %0#1 : <i32>, <>
  }
}

