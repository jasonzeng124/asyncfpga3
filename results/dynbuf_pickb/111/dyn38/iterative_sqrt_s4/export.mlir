module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %5:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %4#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = mux %18#0 [%5#1, %falseResult_33] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %11 = mux %18#1 [%7, %falseResult_37] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %14 = mux %18#2 [%5#0, %falseResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_35]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %21 = addi %13#1, %10#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = shrsi %21, %20 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %26 = muli %25#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %27 = cmpi eq, %26, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %29:5 = fork [5] %28 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %30 = buffer %25#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %29#4, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %31 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %29#3, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %29#2, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %32 = buffer %10#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %29#1, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %33 = buffer %13#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %29#0, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %34 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %36:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %41 = muli %36#2, %36#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %42 = cmpi slt, %41, %35#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %44 = addi %36#1, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %45 = buffer %36#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %46 = addi %45, %38 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %47 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %48 = select %43#1[%44, %47] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %52 = select %43#0[%falseResult_11, %46] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %56 = cmpi sgt, %51#1, %55#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %57:4 = fork [4] %56 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %57#3, %55#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %58 = buffer %falseResult_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_16, %falseResult_17 = cond_br %57#2, %58 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %59 = buffer %35#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %57#1, %59 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %57#0, %51#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %60 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %63 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %65:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %66 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %69 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %70 = addi %64#1, %69 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %73 = shrsi %72, %68 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %74:3 = fork [3] %73 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %75 = muli %74#1, %74#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %76 = cmpi eq, %75, %62#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %77:5 = fork [5] %76 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %78 = buffer %74#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %77#4, %78 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %77#3, %66 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %77#2, %62#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %79 = buffer %64#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %80 = buffer %77#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %80, %79 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %81 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %77#0, %81 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %82 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %85 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %86:4 = fork [4] %85 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %87 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <>
    %89 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %90 = constant %89 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %91 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %92 = constant %91 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %93 = muli %86#2, %86#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %94 = cmpi slt, %93, %84#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %96 = addi %86#1, %92 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %97 = addi %86#0, %90 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %98 = select %95#1[%96, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i32>
    %101:2 = fork [2] %100 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %102 = buffer %97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i32>
    %103 = select %95#0[%falseResult_31, %102] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %107 = cmpi sgt, %101#1, %106#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %108:4 = fork [4] %107 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %108#3, %106#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %108#2, %88 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %108#1, %101#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %109 = buffer %84#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %108#0, %109 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %110 = mux %index_41 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32] {handshake.bb = 5 : ui32, handshake.name = "mux3"} : <i3>, [<i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_40, %index_41 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_40 {handshake.name = "sink14"} : <>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %110, %0#1 : <i32>, <>
  }
}

