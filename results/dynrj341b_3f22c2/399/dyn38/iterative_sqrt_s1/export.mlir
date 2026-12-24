module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = buffer %4#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer138"} : <i1>
    %trueResult, %falseResult = cond_br %5, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %6:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %4#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %8 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %9 = mux %22#0 [%6#1, %falseResult_69] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %11 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i32>
    %12 = mux %22#1 [%8, %11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %14 = buffer %22#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %16 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer137"} : <i32>
    %18 = mux %15 [%6#0, %17] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %20 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <>
    %result, %index = control_merge [%falseResult_1, %21]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %25 = buffer %10#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %26 = addi %13#1, %25 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %28 = shrsi %27, %24 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %30:3 = fork [3] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %31 = muli %30#1, %30#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %32 = cmpi eq, %31, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %33:5 = fork [5] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %34 = buffer %30#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %33#4, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %35 = buffer %result, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_6, %falseResult_7 = cond_br %33#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %33#2, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %36 = buffer %10#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %33#1, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %37 = buffer %13#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %33#0, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %38 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %41 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %43 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %46 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %50 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %51 = muli %45#2, %45#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %52 = cmpi slt, %51, %40#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %54 = addi %45#1, %50 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %55 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %56 = addi %55, %48 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %57 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %59 = buffer %53#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i1>
    %60 = select %59[%54, %58] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %63 = select %53#0[%42, %56] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %67 = cmpi sgt, %62#1, %66#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %69:4 = fork [4] %68 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %69#3, %66#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %69#2, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %70 = buffer %40#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %69#1, %70 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %69#0, %62#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %71 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %74 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %78 = buffer %falseResult_15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %80 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %83 = addi %77#1, %79#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %85 = shrsi %84, %82 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %87:3 = fork [3] %86 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %88 = muli %87#1, %87#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %89 = cmpi eq, %88, %73#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %90:5 = fork [5] %89 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %91 = buffer %87#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %90#4, %91 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %90#3, %80 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %90#2, %73#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %92 = buffer %77#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %90#1, %92 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %93 = buffer %79#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %90#0, %93 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %94 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %97 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i32>
    %99:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %100 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %102 = constant %101 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %103 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %104 = constant %103 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %105 = buffer %99#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %107 = buffer %99#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i32>
    %109 = muli %106, %108 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i32>
    %111 = cmpi slt, %110, %96#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %112:2 = fork [2] %111 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %113 = buffer %99#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i32>
    %115 = addi %114, %104 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %116 = buffer %99#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %118 = addi %117, %102 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %119 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i32>
    %121 = select %112#1[%120, %98] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %122 = buffer %121, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %124 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i32>
    %126 = buffer %112#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i1>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i1>
    %128 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i32>
    %130 = select %127[%125, %129] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %131:2 = fork [2] %130 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %132 = cmpi sgt, %123#1, %131#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %133:4 = fork [4] %132 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %133#3, %131#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %133#2, %100 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %134 = buffer %96#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %133#1, %134 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %135 = buffer %123#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i32>
    %137 = buffer %133#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i1>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %138, %136 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %139 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i32>
    %141:2 = fork [2] %140 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %142:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %143 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i32>
    %145:2 = fork [2] %144 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %146 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <>
    %148 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %149 = constant %148 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %150 = addi %142#1, %145#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i32>
    %153 = shrsi %152, %149 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %154:3 = fork [3] %153 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %155 = muli %154#1, %154#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %156 = cmpi eq, %155, %141#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %157:5 = fork [5] %156 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %158 = buffer %154#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %157#4, %158 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %157#3, %147 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %159 = buffer %157#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %159, %141#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %160 = buffer %142#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %157#1, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %161 = buffer %145#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i32>
    %162 = buffer %157#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %162, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %163 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i32>
    %165:2 = fork [2] %164 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %166 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i32>
    %168 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer86"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer87"} : <i32>
    %171:4 = fork [4] %170 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %172 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %173 = constant %172 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %174 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %175 = constant %174 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %176 = muli %171#2, %171#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %177 = cmpi slt, %176, %165#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer90"} : <i1>
    %179:2 = fork [2] %178 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %180 = addi %171#1, %175 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %181 = addi %171#0, %173 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %182 = select %179#1[%180, %167] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer92"} : <i32>
    %184:2 = fork [2] %183 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %185 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer84"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer85"} : <i32>
    %187 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer91"} : <i32>
    %188 = select %179#0[%186, %187] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %189:2 = fork [2] %188 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %190 = cmpi sgt, %184#1, %189#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %191:4 = fork [4] %190 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %191#3, %189#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %192 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer88"} : <>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer89"} : <>
    %trueResult_52, %falseResult_53 = cond_br %191#2, %193 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %194 = buffer %165#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer83"} : <i32>
    %195 = buffer %191#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer93"} : <i1>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer94"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %196, %194 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %191#0, %184#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %197:2 = fork [2] %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %198 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer99"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer100"} : <i32>
    %200:2 = fork [2] %199 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %201 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer95"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer96"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %204 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer97"} : <>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer98"} : <>
    %206 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %207 = constant %206 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %208 = addi %200#1, %203#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %209 = shrsi %208, %207 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer107"} : <i32>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer108"} : <i32>
    %212:3 = fork [3] %211 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %213 = muli %212#1, %212#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %214 = buffer %197#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer102"} : <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer103"} : <i32>
    %216 = cmpi eq, %213, %215 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %217:5 = fork [5] %216 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %218 = buffer %212#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer109"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %217#4, %218 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %217#3, %205 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %219 = buffer %197#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer101"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %217#2, %219 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %220 = buffer %200#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer104"} : <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer105"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %217#1, %221 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %222 = buffer %203#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer106"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %217#0, %222 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %223:2 = fork [2] %falseResult_63 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %224 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer110"} : <i32>
    %225:4 = fork [4] %224 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %226 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer111"} : <>
    %227 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %228 = constant %227 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %229 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %230 = constant %229 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %231 = buffer %225#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer120"} : <i32>
    %232 = buffer %225#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer121"} : <i32>
    %233 = muli %231, %232 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %234 = buffer %223#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer114"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer115"} : <i32>
    %236 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer122"} : <i32>
    %237 = cmpi slt, %236, %235 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer123"} : <i1>
    %239:2 = fork [2] %238 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %240 = addi %225#1, %230 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %241 = addi %225#0, %228 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %242 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer116"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer117"} : <i32>
    %244 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer124"} : <i32>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer125"} : <i32>
    %246 = select %239#1[%245, %243] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %247:2 = fork [2] %246 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %248 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer118"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer119"} : <i32>
    %250 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer126"} : <i32>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer127"} : <i32>
    %252 = select %239#0[%249, %251] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %253:2 = fork [2] %252 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %254 = cmpi sgt, %247#1, %253#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer130"} : <i1>
    %256 = buffer %255, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer131"} : <i1>
    %257:4 = fork [4] %256 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %258 = buffer %253#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer129"} : <i32>
    %259 = buffer %257#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer132"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %259, %258 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %257#2, %226 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %260 = buffer %247#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer128"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %257#1, %260 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %261 = buffer %223#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer112"} : <i32>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer113"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %257#0, %262 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %263 = mux %index_77 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %264 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer139"} : <>
    %result_76, %index_77 = control_merge [%264, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %263, %0#1 : <i32>, <>
  }
}

