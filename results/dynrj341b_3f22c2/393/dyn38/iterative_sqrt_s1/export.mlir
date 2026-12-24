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
    %8 = mux %16#0 [%5#1, %falseResult_69] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %10 = mux %16#1 [%7, %falseResult_73] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %12 = mux %16#2 [%5#0, %falseResult_75] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_71]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %19 = buffer %9#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %21 = buffer %11#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %23 = addi %22, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %24 = shrsi %23, %18 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %26 = muli %25#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %27 = buffer %15#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %28 = cmpi eq, %26, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %31:5 = fork [5] %30 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %32 = buffer %25#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %33 = buffer %32, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %31#4, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %34 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_6, %falseResult_7 = cond_br %31#3, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %35 = buffer %15#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %31#2, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %36 = buffer %9#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %31#1, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %38 = buffer %11#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %40 = buffer %31#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %40, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %41 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %43 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %45 = buffer %falseResult_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %47 = constant %46 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %50 = muli %44#2, %44#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %51 = cmpi slt, %50, %42#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %53 = addi %44#1, %49 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %54 = addi %44#0, %47 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %55 = select %52#1[%53, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %57 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %58 = select %52#0[%falseResult_11, %57] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %60 = cmpi sgt, %56#1, %59#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %61:4 = fork [4] %60 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %61#3, %59#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %62 = buffer %61#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %62, %45 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %61#1, %42#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %61#0, %56#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %63 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %66:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %67:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %70 = buffer %66#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %71 = buffer %67#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %72 = addi %70, %71 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %73 = shrsi %72, %69 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %76 = muli %75#1, %75#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %78 = cmpi eq, %77, %65#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %79:5 = fork [5] %78 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %80 = buffer %75#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %79#4, %80 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %79#3, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %79#2, %65#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %81 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %79#1, %81 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %82 = buffer %67#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %79#0, %82 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %83 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %85 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %87:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %88 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <>
    %89 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %90 = constant %89 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %91 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %92 = constant %91 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %93 = muli %87#2, %87#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %94 = cmpi slt, %93, %84#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %96 = addi %87#1, %92 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %97 = addi %87#0, %90 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %98 = buffer %95#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i1>
    %99 = select %98[%96, %86] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %100 = buffer %99, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %101:2 = fork [2] %100 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %102 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i32>
    %104 = buffer %97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i32>
    %105 = select %95#0[%103, %104] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %106:2 = fork [2] %105 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %107 = cmpi sgt, %101#1, %106#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %108:4 = fork [4] %107 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %108#3, %106#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %108#2, %88 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %108#1, %84#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %108#0, %101#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %109 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %112 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %115 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %117 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %118 = constant %117 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %119 = addi %114#1, %116#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %120 = shrsi %119, %118 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %122:3 = fork [3] %121 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %123 = muli %122#1, %122#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %124 = cmpi eq, %123, %111#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %125:5 = fork [5] %124 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %126 = buffer %122#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %125#4, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %127 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <>
    %trueResult_42, %falseResult_43 = cond_br %125#3, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %125#2, %111#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %128 = buffer %114#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %129 = buffer %125#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %129, %128 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %130 = buffer %116#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %125#0, %130 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %131 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %133 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %135 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %136:4 = fork [4] %135 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %137 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %138 = constant %137 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %139 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %140 = constant %139 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %141 = muli %136#2, %136#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %142 = cmpi slt, %141, %132#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %144 = addi %136#1, %140 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %145 = addi %136#0, %138 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %146 = select %143#1[%144, %falseResult_47] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i32>
    %148:2 = fork [2] %147 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %149 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %150 = select %143#0[%134, %149] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %151:2 = fork [2] %150 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %152 = cmpi sgt, %148#1, %151#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %153:4 = fork [4] %152 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %153#3, %151#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %154 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <>
    %trueResult_52, %falseResult_53 = cond_br %153#2, %154 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %153#1, %132#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %153#0, %148#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %155 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer62"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer63"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %158 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer61"} : <i32>
    %159:2 = fork [2] %158 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %160 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer59"} : <i32>
    %161:2 = fork [2] %160 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %162 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer60"} : <>
    %163 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %164 = constant %163 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %165 = addi %159#1, %161#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %166 = shrsi %165, %164 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer66"} : <i32>
    %168:3 = fork [3] %167 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %169 = muli %168#1, %168#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer68"} : <i32>
    %171 = cmpi eq, %170, %157#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %172:5 = fork [5] %171 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %173 = buffer %168#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %172#4, %173 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %172#3, %162 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %172#2, %157#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %174 = buffer %159#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer64"} : <i32>
    %175 = buffer %172#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer69"} : <i1>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer70"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %176, %174 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %177 = buffer %161#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %172#0, %177 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %178 = buffer %falseResult_63, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer71"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %180 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer72"} : <i32>
    %181:4 = fork [4] %180 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %182 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %183 = constant %182 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %184 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %185 = constant %184 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %186 = muli %181#2, %181#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %187 = cmpi slt, %186, %179#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %188:2 = fork [2] %187 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %189 = addi %181#1, %185 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %190 = buffer %181#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer73"} : <i32>
    %191 = addi %190, %183 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %192 = select %188#1[%189, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer76"} : <i32>
    %194:2 = fork [2] %193 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %195 = select %188#0[%falseResult_67, %191] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %196:2 = fork [2] %195 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %197 = buffer %196#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer77"} : <i32>
    %198 = cmpi sgt, %194#1, %197 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %199:4 = fork [4] %198 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %199#3, %196#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %200 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer74"} : <>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer75"} : <>
    %trueResult_70, %falseResult_71 = cond_br %199#2, %201 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %199#1, %194#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %199#0, %179#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %202 = mux %index_77 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %202, %0#1 : <i32>, <>
  }
}

