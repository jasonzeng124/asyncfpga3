module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.019230769000000002 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %6:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %8 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i32>
    %10 = mux %22#0 [%6#1, %9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %13 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i32>
    %14 = mux %22#1 [%8, %13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %18 = mux %22#2 [%6#0, %falseResult_75] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %21 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <>
    %result, %index = control_merge [%falseResult_1, %21]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %25 = buffer %12#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %26 = addi %17#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %27 = shrsi %26, %24 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %28:3 = fork [3] %27 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %29 = muli %28#1, %28#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %30 = buffer %20#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %31 = cmpi eq, %29, %30 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %33:5 = fork [5] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %34 = buffer %28#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %33#4, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %35 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_6, %falseResult_7 = cond_br %33#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %36 = buffer %20#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %33#2, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %37 = buffer %12#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %33#1, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %38 = buffer %17#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %33#0, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %39 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %41:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %46 = muli %41#2, %41#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %47 = cmpi slt, %46, %40#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i1>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %50 = buffer %41#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %51 = addi %50, %45 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %52 = buffer %41#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %53 = addi %52, %43 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %54 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %55 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %56 = select %49#1[%55, %54] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %59 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %60 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %61 = select %49#0[%59, %60] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %63 = buffer %62#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %64 = cmpi sgt, %58#1, %63 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %65:4 = fork [4] %64 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %66 = buffer %62#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %67 = buffer %65#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %67, %66 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %68 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %69 = buffer %65#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %69, %68 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %70 = buffer %40#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %65#1, %70 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %65#0, %58#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %71 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %74 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %76 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %80 = buffer %75#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %81 = addi %80, %77#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %82 = shrsi %81, %79 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %83:3 = fork [3] %82 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %84 = muli %83#1, %83#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %85 = cmpi eq, %84, %73#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %86:5 = fork [5] %85 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %87 = buffer %83#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %88 = buffer %86#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %88, %87 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %89 = buffer %86#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %89, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %86#2, %73#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %90 = buffer %75#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %91 = buffer %86#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %91, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %92 = buffer %77#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %86#0, %92 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %93 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %96 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i32>
    %97:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %98 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %100 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %102 = constant %101 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %103 = muli %97#2, %97#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %104 = cmpi slt, %103, %95#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i1>
    %106:2 = fork [2] %105 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %107 = buffer %97#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %108 = addi %107, %102 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %109 = buffer %97#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %110 = addi %109, %100 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %111 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i32>
    %112 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %113 = select %106#1[%112, %111] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %114:2 = fork [2] %113 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %115 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i32>
    %116 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %117 = select %106#0[%115, %116] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %118:2 = fork [2] %117 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %119 = buffer %114#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i32>
    %120 = buffer %118#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i32>
    %121 = cmpi sgt, %119, %120 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i1>
    %123:4 = fork [4] %122 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %124 = buffer %118#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %123#3, %124 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %123#2, %98 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %125 = buffer %95#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %123#1, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %126 = buffer %114#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %123#0, %126 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %127 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i32>
    %128:2 = fork [2] %127 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %129 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %131 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %133 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %134 = constant %133 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %135 = addi %130#1, %132#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %136 = shrsi %135, %134 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %137:3 = fork [3] %136 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %138 = muli %137#1, %137#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %139 = cmpi eq, %138, %128#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i1>
    %141:5 = fork [5] %140 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %142 = buffer %137#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %141#4, %142 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %143 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <>
    %trueResult_42, %falseResult_43 = cond_br %141#3, %143 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %144 = buffer %128#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %141#2, %144 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %145 = buffer %130#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %141#1, %145 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %146 = buffer %132#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %141#0, %146 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %147 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer65"} : <i32>
    %148:2 = fork [2] %147 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %149:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %150 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %151 = constant %150 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %152 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %153 = constant %152 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %154 = muli %149#2, %149#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %155 = cmpi slt, %154, %148#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer72"} : <i1>
    %157:2 = fork [2] %156 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %158 = buffer %149#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer70"} : <i32>
    %159 = addi %158, %153 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %160 = buffer %149#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer69"} : <i32>
    %161 = addi %160, %151 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %162 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer67"} : <i32>
    %163 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer73"} : <i32>
    %164 = select %157#1[%163, %162] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer75"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %167 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer68"} : <i32>
    %168 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer74"} : <i32>
    %169 = select %157#0[%167, %168] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %170:2 = fork [2] %169 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %171 = buffer %170#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <i32>
    %172 = cmpi sgt, %166#1, %171 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i1>
    %174:4 = fork [4] %173 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %175 = buffer %170#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %174#3, %175 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %176 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer71"} : <>
    %trueResult_52, %falseResult_53 = cond_br %174#2, %176 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %177 = buffer %148#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer66"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %174#1, %177 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %178 = buffer %166#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %174#0, %178 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %179 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer81"} : <i32>
    %180:2 = fork [2] %179 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %181:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %182 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer85"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %184 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer80"} : <>
    %185 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %186 = constant %185 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %187 = buffer %181#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer84"} : <i32>
    %188 = addi %187, %183#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %189 = shrsi %188, %186 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %190:3 = fork [3] %189 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %191 = muli %190#1, %190#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %192 = cmpi eq, %191, %180#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer88"} : <i1>
    %194:5 = fork [5] %193 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %195 = buffer %190#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer87"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %194#4, %195 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %194#3, %184 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %196 = buffer %180#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer82"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %194#2, %196 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %197 = buffer %181#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer83"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %194#1, %197 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %198 = buffer %183#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer86"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %194#0, %198 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %199 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer89"} : <i32>
    %200:2 = fork [2] %199 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %201:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %202 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %203 = constant %202 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %204 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %205 = constant %204 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %206 = muli %201#2, %201#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %207 = cmpi slt, %206, %200#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer96"} : <i1>
    %209:2 = fork [2] %208 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %210 = buffer %201#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer94"} : <i32>
    %211 = addi %210, %205 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %212 = buffer %201#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer93"} : <i32>
    %213 = addi %212, %203 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %214 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer91"} : <i32>
    %215 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer97"} : <i32>
    %216 = select %209#1[%215, %214] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer99"} : <i32>
    %218:2 = fork [2] %217 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %219 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer92"} : <i32>
    %220 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer98"} : <i32>
    %221 = select %209#0[%219, %220] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer100"} : <i32>
    %223:2 = fork [2] %222 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %224 = cmpi sgt, %218#1, %223#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %225:4 = fork [4] %224 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %225#3, %223#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %226 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer95"} : <>
    %trueResult_70, %falseResult_71 = cond_br %225#2, %226 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %225#1, %218#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %227 = buffer %200#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer90"} : <i32>
    %228 = buffer %225#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer101"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %228, %227 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %229 = buffer %trueResult_68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer102"} : <i32>
    %230 = mux %index_77 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %229] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %231 = buffer %trueResult_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer104"} : <>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %231]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %230, %0#1 : <i32>, <>
  }
}

