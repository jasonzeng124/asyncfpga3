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
    %8 = mux %15#0 [%5#1, %falseResult_69] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %10 = mux %15#1 [%7, %falseResult_73] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %12 = buffer %15#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %13 = mux %12 [%5#0, %falseResult_75] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_71]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %18 = buffer %11#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19 = addi %18, %9#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = shrsi %19, %17 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %21:3 = fork [3] %20 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %22 = muli %21#1, %21#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %23 = buffer %14#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %24 = cmpi eq, %22, %23 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %27 = buffer %21#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %26#4, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %29 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %26#3, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %26#2, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %30 = buffer %9#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %26#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %31 = buffer %11#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %26#0, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %33:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %34:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %39 = muli %34#2, %34#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %40 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %42 = buffer %39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %43 = cmpi slt, %42, %41 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %45 = addi %34#1, %38 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %46 = addi %34#0, %36 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %47 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %48 = select %44#1[%45, %47] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %51 = buffer %46, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %52 = select %44#0[%falseResult_11, %51] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %55 = buffer %50#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %56 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %57 = cmpi sgt, %55, %56 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %58:4 = fork [4] %57 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %59 = buffer %54#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %58#3, %59 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %60 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_16, %falseResult_17 = cond_br %58#2, %60 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %61 = buffer %33#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %62 = buffer %61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %58#1, %62 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %63 = buffer %50#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %58#0, %63 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %64:2 = fork [2] %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %65 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %67 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %69 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %72 = addi %66#1, %68#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %74 = shrsi %73, %71 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %75:3 = fork [3] %74 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %76 = muli %75#1, %75#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %77 = buffer %64#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %78 = cmpi eq, %76, %77 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %79:5 = fork [5] %78 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %80 = buffer %75#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %79#4, %80 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %81 = buffer %79#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %81, %69 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %82 = buffer %64#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %79#2, %82 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %83 = buffer %66#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %84 = buffer %79#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %84, %83 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %85 = buffer %68#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %79#0, %85 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %86 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %88:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %89 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %90 = constant %89 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %91 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %92 = constant %91 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %93 = muli %88#2, %88#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %94 = cmpi slt, %93, %87#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %96 = addi %88#1, %92 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %97 = buffer %88#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i32>
    %98 = addi %97, %90 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %99 = select %95#1[%96, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %100:2 = fork [2] %99 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %101 = select %95#0[%falseResult_31, %98] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %102:2 = fork [2] %101 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %103 = cmpi sgt, %100#1, %102#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %104:4 = fork [4] %103 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %105 = buffer %104#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %105, %102#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %106 = buffer %104#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %106, %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %107 = buffer %87#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i32>
    %108 = buffer %104#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %108, %107 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %104#0, %100#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %109:2 = fork [2] %falseResult_37 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %110:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %111:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %112 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %113 = constant %112 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %114 = buffer %110#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %115 = buffer %111#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %116 = addi %114, %115 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %117 = shrsi %116, %113 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %118:3 = fork [3] %117 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %119 = muli %118#1, %118#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %120 = buffer %109#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %121 = cmpi eq, %119, %120 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i1>
    %123:5 = fork [5] %122 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %124 = buffer %118#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %123#4, %124 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %123#3, %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %123#2, %109#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %125 = buffer %110#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %126 = buffer %123#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %126, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %127 = buffer %111#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %123#0, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %128 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %130 = buffer %falseResult_41, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %131:4 = fork [4] %130 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %132 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <>
    %133 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %134 = constant %133 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %135 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %136 = constant %135 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %137 = muli %131#2, %131#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %138 = cmpi slt, %137, %129#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %139:2 = fork [2] %138 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %140 = addi %131#1, %136 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %141 = addi %131#0, %134 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %142 = select %139#1[%140, %falseResult_47] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %143:2 = fork [2] %142 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %144 = buffer %141, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %145 = select %139#0[%falseResult_49, %144] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %146:2 = fork [2] %145 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %147 = cmpi sgt, %143#1, %146#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %148:4 = fork [4] %147 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %148#3, %146#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %149 = buffer %148#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %149, %132 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %148#1, %129#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %148#0, %143#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %150 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer55"} : <i32>
    %151:2 = fork [2] %150 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %152 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer56"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %154 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer54"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %156 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %157 = constant %156 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %158 = addi %153#1, %155#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %159 = shrsi %158, %157 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer61"} : <i32>
    %161:3 = fork [3] %160 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %162 = buffer %161#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer63"} : <i32>
    %163 = buffer %161#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer64"} : <i32>
    %164 = muli %162, %163 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %165 = buffer %151#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer57"} : <i32>
    %166 = cmpi eq, %164, %165 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %167:5 = fork [5] %166 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %168 = buffer %161#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer62"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %167#4, %168 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %169 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer60"} : <>
    %trueResult_60, %falseResult_61 = cond_br %167#3, %169 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %167#2, %151#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %170 = buffer %153#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer58"} : <i32>
    %171 = buffer %167#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer65"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %171, %170 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %172 = buffer %155#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer59"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %167#0, %172 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %173 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer66"} : <i32>
    %174:2 = fork [2] %173 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %175 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer68"} : <i32>
    %176:4 = fork [4] %175 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %177 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %178 = constant %177 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %179 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %180 = constant %179 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %181 = muli %176#2, %176#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %182 = cmpi slt, %181, %174#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %184 = addi %176#1, %180 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %185 = addi %176#0, %178 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %186 = select %183#1[%184, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %187:2 = fork [2] %186 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %188 = buffer %185, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer70"} : <i32>
    %189 = select %183#0[%falseResult_67, %188] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %190:2 = fork [2] %189 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %191 = cmpi sgt, %187#1, %190#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %192:4 = fork [4] %191 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %192#3, %190#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %193 = buffer %falseResult_61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer69"} : <>
    %trueResult_70, %falseResult_71 = cond_br %192#2, %193 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %192#1, %187#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %194 = buffer %174#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer67"} : <i32>
    %195 = buffer %192#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer71"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %195, %194 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %196 = mux %index_77 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %196, %0#1 : <i32>, <>
  }
}

