module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 10 : ui32, 11 : ui32, 12 : ui32, 13 : ui32, 14 : ui32, 15 : ui32, 16 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %5:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %4#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = mux %18#0 [%5#1, %falseResult_141] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %10 = mux %18#1 [%7, %falseResult_145] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %12 = buffer %18#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %13 = buffer %falseResult_147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer151"} : <i32>
    %14 = mux %12 [%5#0, %13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_143]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %21 = buffer %9#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %22 = addi %11#1, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %24 = shrsi %23, %20 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %26 = muli %25#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %27 = cmpi eq, %26, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28:5 = fork [5] %27 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %29 = buffer %25#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %28#4, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %30 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %28#3, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %28#2, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %31 = buffer %9#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %28#1, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %32 = buffer %11#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %28#0, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %33:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %34 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %35:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = buffer %falseResult_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %41 = muli %35#2, %35#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %42 = buffer %33#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %43 = cmpi slt, %41, %42 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %45 = addi %35#1, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %46 = addi %35#0, %38 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %47 = select %44#1[%45, %34] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %50 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i1>
    %51 = buffer %46, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %52 = select %50[%falseResult_11, %51] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %54 = cmpi sgt, %49#1, %53#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %55#3, %53#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %56 = buffer %55#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %56, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %57 = buffer %33#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %55#1, %57 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %55#0, %49#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %58 = buffer %falseResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %60 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %62 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %66 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %67 = addi %66, %63#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %69 = shrsi %68, %65 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %71:3 = fork [3] %70 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %72 = muli %71#1, %71#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %74 = cmpi eq, %73, %59#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %76:5 = fork [5] %75 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %77 = buffer %71#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %76#4, %77 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %76#3, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %76#2, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %78 = buffer %61#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %76#1, %78 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %79 = buffer %63#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %76#0, %79 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %80 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %82 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %83 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %85:4 = fork [4] %84 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %86 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <>
    %87 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %88 = constant %87 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %89 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %90 = constant %89 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %91 = muli %85#2, %85#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %92 = cmpi slt, %91, %81#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %94 = addi %85#1, %90 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %95 = addi %85#0, %88 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %96 = select %93#1[%94, %82] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %97:2 = fork [2] %96 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %98 = buffer %93#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i1>
    %99 = buffer %95, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %100 = select %98[%falseResult_31, %99] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %101:2 = fork [2] %100 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %102 = buffer %101#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i32>
    %103 = cmpi sgt, %97#1, %102 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %104:4 = fork [4] %103 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %104#3, %101#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %104#2, %86 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %104#1, %81#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %105 = buffer %97#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %104#0, %105 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %106 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %108 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %111 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %113:2 = fork [2] %112 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %114 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <>
    %115 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %116 = constant %115 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %117 = addi %110#1, %113#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %118 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %119 = shrsi %117, %118 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %121:3 = fork [3] %120 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %122 = muli %121#1, %121#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %123 = cmpi eq, %122, %107#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %124:5 = fork [5] %123 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %125 = buffer %121#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %124#4, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %124#3, %114 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %124#2, %107#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %126 = buffer %110#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %124#1, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %127 = buffer %113#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %124#0, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %128 = buffer %falseResult_45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %130:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %131 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %132 = constant %131 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %133 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %134 = constant %133 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %135 = muli %130#2, %130#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %136 = cmpi slt, %135, %129#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %138 = addi %130#1, %134 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %139 = addi %130#0, %132 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %140 = buffer %falseResult_47, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %141 = select %137#1[%138, %140] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %142:2 = fork [2] %141 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %143 = buffer %139, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %144 = select %137#0[%falseResult_49, %143] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %145:2 = fork [2] %144 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %146 = cmpi sgt, %142#1, %145#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i1>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i1>
    %149:4 = fork [4] %148 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %150 = buffer %145#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %149#3, %150 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %151 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <>
    %152 = buffer %149#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %152, %151 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %153 = buffer %129#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %155 = buffer %149#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i1>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %156, %154 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %157 = buffer %142#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %149#0, %157 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %158:2 = fork [2] %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %159:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %160:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %161 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %162 = constant %161 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %163 = addi %159#1, %160#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %164 = shrsi %163, %162 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer66"} : <i32>
    %166:3 = fork [3] %165 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %167 = buffer %166#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer68"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer69"} : <i32>
    %169 = buffer %166#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer70"} : <i32>
    %170 = muli %168, %169 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %171 = buffer %158#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer62"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer63"} : <i32>
    %173 = cmpi eq, %170, %172 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer71"} : <i1>
    %175:5 = fork [5] %174 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %176 = buffer %166#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %175#4, %176 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %175#3, %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %177 = buffer %158#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %175#2, %177 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %178 = buffer %159#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %175#1, %178 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %179 = buffer %160#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %175#0, %179 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %180 = buffer %falseResult_63, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer74"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %182 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer73"} : <i32>
    %183:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %184 = buffer %falseResult_61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer72"} : <>
    %185 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %186 = constant %185 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %187 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %188 = constant %187 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %189 = muli %183#2, %183#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %190 = cmpi slt, %189, %181#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %191:2 = fork [2] %190 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %192 = buffer %183#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer77"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer78"} : <i32>
    %194 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer79"} : <i32>
    %195 = addi %193, %194 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %196 = addi %183#0, %186 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %197 = select %191#1[%195, %182] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %198:2 = fork [2] %197 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %199 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer76"} : <i32>
    %200 = buffer %196, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer80"} : <i32>
    %201 = select %191#0[%199, %200] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %202:2 = fork [2] %201 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %203 = cmpi sgt, %198#1, %202#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer81"} : <i1>
    %205:4 = fork [4] %204 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %206 = buffer %205#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %206, %202#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %205#2, %184 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %207 = buffer %181#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer75"} : <i32>
    %208 = buffer %205#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer82"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %208, %207 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %205#0, %198#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %209 = buffer %falseResult_73, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer84"} : <i32>
    %210:2 = fork [2] %209 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %211:2 = fork [2] %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %212:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %213 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %214 = constant %213 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %215 = addi %211#1, %212#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer90"} : <i32>
    %217 = shrsi %216, %214 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %218:3 = fork [3] %217 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %219 = muli %218#1, %218#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %220 = buffer %210#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer86"} : <i32>
    %221 = cmpi eq, %219, %220 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %222:5 = fork [5] %221 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %223 = buffer %218#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer91"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %222#4, %223 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %224 = buffer %falseResult_71, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer89"} : <>
    %225 = buffer %222#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer92"} : <i1>
    %trueResult_78, %falseResult_79 = cond_br %225, %224 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %226 = buffer %210#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer85"} : <i32>
    %trueResult_80, %falseResult_81 = cond_br %222#2, %226 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %227 = buffer %211#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer87"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %222#1, %227 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %228 = buffer %212#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer88"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %222#0, %228 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %229 = buffer %falseResult_81, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer93"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %231:4 = fork [4] %falseResult_77 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %232 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %233 = constant %232 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %234 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %235 = constant %234 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %236 = muli %231#2, %231#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %237 = cmpi slt, %236, %230#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %239 = addi %231#1, %235 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %240 = addi %231#0, %233 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %241 = buffer %falseResult_83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer95"} : <i32>
    %242 = select %238#1[%239, %241] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %243:2 = fork [2] %242 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %244 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer96"} : <i32>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer97"} : <i32>
    %246 = select %238#0[%falseResult_85, %245] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %247:2 = fork [2] %246 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %248 = cmpi sgt, %243#1, %247#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %249:4 = fork [4] %248 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %249#3, %247#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %249#2, %falseResult_79 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %250 = buffer %230#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer94"} : <i32>
    %251 = buffer %249#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer98"} : <i1>
    %trueResult_90, %falseResult_91 = cond_br %251, %250 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %249#0, %243#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %252 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer100"} : <i32>
    %253:2 = fork [2] %252 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %254:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %255:2 = fork [2] %falseResult_87 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %256 = buffer %falseResult_89, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer99"} : <>
    %257 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %258 = constant %257 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %259 = addi %254#1, %255#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %260 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer103"} : <i32>
    %261 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer104"} : <i32>
    %262 = shrsi %261, %260 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %263:3 = fork [3] %262 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %264 = muli %263#1, %263#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %265 = cmpi eq, %264, %253#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %266:5 = fork [5] %265 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %267 = buffer %263#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer105"} : <i32>
    %trueResult_94, %falseResult_95 = cond_br %266#4, %267 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %268 = buffer %266#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer107"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %268, %256 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %269 = buffer %266#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer106"} : <i1>
    %trueResult_98, %falseResult_99 = cond_br %269, %253#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %270 = buffer %254#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer101"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %266#1, %270 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %271 = buffer %255#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer102"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %266#0, %271 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %272 = buffer %falseResult_99, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer108"} : <i32>
    %273:2 = fork [2] %272 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %274 = buffer %falseResult_101, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer109"} : <i32>
    %275 = buffer %falseResult_95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer110"} : <i32>
    %276:4 = fork [4] %275 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %277 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %278 = constant %277 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %279 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %280 = constant %279 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %281 = muli %276#2, %276#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %282 = cmpi slt, %281, %273#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %283:2 = fork [2] %282 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %284 = addi %276#1, %280 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %285 = addi %276#0, %278 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %286 = buffer %283#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer111"} : <i1>
    %287 = select %286[%284, %274] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %288:2 = fork [2] %287 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %289 = buffer %285, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer112"} : <i32>
    %290 = select %283#0[%falseResult_103, %289] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %291:2 = fork [2] %290 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %292 = cmpi sgt, %288#1, %291#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer113"} : <i1>
    %294:4 = fork [4] %293 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %294#3, %291#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %294#2, %falseResult_97 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %294#1, %273#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %294#0, %288#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %295 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer114"} : <i32>
    %296:2 = fork [2] %295 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %297:2 = fork [2] %falseResult_111 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %298:2 = fork [2] %falseResult_105 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %299 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %300 = constant %299 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %301 = addi %297#1, %298#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer120"} : <i32>
    %303 = shrsi %302, %300 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %304:3 = fork [3] %303 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %305 = muli %304#1, %304#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %306 = cmpi eq, %305, %296#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %307:5 = fork [5] %306 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %308 = buffer %304#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer121"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %307#4, %308 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %309 = buffer %falseResult_107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer118"} : <>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer119"} : <>
    %311 = buffer %307#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer123"} : <i1>
    %trueResult_114, %falseResult_115 = cond_br %311, %310 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %312 = buffer %296#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer115"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %307#2, %312 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %313 = buffer %297#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer116"} : <i32>
    %314 = buffer %307#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer122"} : <i1>
    %trueResult_118, %falseResult_119 = cond_br %314, %313 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %315 = buffer %298#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer117"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %307#0, %315 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %316 = buffer %falseResult_117, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer125"} : <i32>
    %317:2 = fork [2] %316 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %318 = buffer %falseResult_119, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer124"} : <i32>
    %319:4 = fork [4] %falseResult_113 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %320 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %321 = constant %320 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %322 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %323 = constant %322 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %324 = muli %319#2, %319#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %325 = cmpi slt, %324, %317#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %326:2 = fork [2] %325 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %327 = buffer %319#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer128"} : <i32>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer129"} : <i32>
    %329 = addi %328, %323 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %330 = buffer %319#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer126"} : <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer127"} : <i32>
    %332 = addi %331, %321 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %333 = select %326#1[%329, %318] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %334:2 = fork [2] %333 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %335 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer130"} : <i32>
    %336 = select %326#0[%falseResult_121, %335] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %337:2 = fork [2] %336 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %338 = cmpi sgt, %334#1, %337#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer132"} : <i1>
    %340:4 = fork [4] %339 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %340#3, %337#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %340#2, %falseResult_115 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %340#1, %317#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %341 = buffer %334#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer131"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %340#0, %341 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %342 = buffer %falseResult_127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer134"} : <i32>
    %343 = buffer %342, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer135"} : <i32>
    %344:2 = fork [2] %343 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %345:2 = fork [2] %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %346:2 = fork [2] %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %347 = buffer %falseResult_125, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer133"} : <>
    %348 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %349 = constant %348 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %350 = addi %345#1, %346#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer139"} : <i32>
    %352 = shrsi %351, %349 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %353:3 = fork [3] %352 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %354 = buffer %353#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer141"} : <i32>
    %355 = muli %354, %353#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %356 = cmpi eq, %355, %344#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %357:5 = fork [5] %356 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %358 = buffer %353#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer140"} : <i32>
    %trueResult_130, %falseResult_131 = cond_br %357#4, %358 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %357#3, %347 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %359 = buffer %344#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer136"} : <i32>
    %360 = buffer %357#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer143"} : <i1>
    %trueResult_134, %falseResult_135 = cond_br %360, %359 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %361 = buffer %345#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer137"} : <i32>
    %362 = buffer %357#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer142"} : <i1>
    %trueResult_136, %falseResult_137 = cond_br %362, %361 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %363 = buffer %346#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer138"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %357#0, %363 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %364:2 = fork [2] %falseResult_135 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %365:4 = fork [4] %falseResult_131 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %366 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %367 = constant %366 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %368 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %369 = constant %368 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %370 = muli %365#2, %365#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %371 = cmpi slt, %370, %364#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %372:2 = fork [2] %371 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %373 = addi %365#1, %369 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %374 = buffer %365#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer144"} : <i32>
    %375 = buffer %374, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer145"} : <i32>
    %376 = addi %375, %367 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %377 = buffer %373, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer147"} : <i32>
    %378 = buffer %377, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer148"} : <i32>
    %379 = select %372#1[%378, %falseResult_137] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %380:2 = fork [2] %379 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %381 = select %372#0[%falseResult_139, %376] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %382:2 = fork [2] %381 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %383 = buffer %382#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer149"} : <i32>
    %384 = cmpi sgt, %380#1, %383 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %385 = buffer %384, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer150"} : <i1>
    %386:4 = fork [4] %385 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %386#3, %382#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %387 = buffer %falseResult_133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer146"} : <>
    %trueResult_142, %falseResult_143 = cond_br %386#2, %387 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %386#1, %380#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %386#0, %364#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %388 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %388, %0#1 : <i32>, <>
  }
}

