module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.015151515000000001 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 10 : ui32, 11 : ui32, 12 : ui32, 13 : ui32, 14 : ui32, 15 : ui32, 16 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8 = mux %19#0 [%5#1, %falseResult_141] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %11 = mux %19#1 [%7, %falseResult_145] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %14 = buffer %19#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %15 = buffer %falseResult_147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <i32>
    %16 = mux %14 [%5#0, %15] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_143]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %22 = addi %13#1, %10#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %23 = shrsi %22, %21 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %25 = muli %24#1, %24#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %26 = cmpi eq, %25, %18#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %28 = buffer %24#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %27#4, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %29 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %27#3, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %27#2, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %30 = buffer %10#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %27#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %31 = buffer %13#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %27#0, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %32 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %34 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %35:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = buffer %falseResult_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %41 = muli %35#2, %35#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %42 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %43 = cmpi slt, %41, %42 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %45 = addi %35#1, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %46 = addi %35#0, %38 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %47 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %48 = select %44#1[%47, %34] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %50 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %51 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %52 = select %44#0[%50, %51] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %54 = cmpi sgt, %49#1, %53#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %55#3, %53#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %55#2, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %56 = buffer %33#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %55#1, %56 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %57 = buffer %49#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %55#0, %57 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %58 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %60:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %61:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %64 = addi %60#1, %61#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %65 = shrsi %64, %63 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %67 = muli %66#1, %66#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %68 = cmpi eq, %67, %59#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %69:5 = fork [5] %68 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %70 = buffer %66#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %69#4, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %71 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_24, %falseResult_25 = cond_br %69#3, %71 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %69#2, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %72 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %69#1, %72 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %73 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %69#0, %73 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %74 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %76:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %77 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %78 = constant %77 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %79 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %80 = constant %79 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %81 = muli %76#2, %76#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %82 = cmpi slt, %81, %75#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %83 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i1>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %85 = addi %76#1, %80 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %86 = buffer %76#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %87 = addi %86, %78 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %88 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %89 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %90 = select %84#1[%89, %88] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %91:2 = fork [2] %90 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %92 = select %84#0[%falseResult_31, %87] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %93:2 = fork [2] %92 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %94 = cmpi sgt, %91#1, %93#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %95:4 = fork [4] %94 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %95#3, %93#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %96 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <>
    %97 = buffer %95#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %97, %96 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %95#1, %75#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %95#0, %91#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %98 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %100 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i32>
    %101:2 = fork [2] %100 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %102:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %103 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %104 = constant %103 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %105 = buffer %102#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i32>
    %106 = addi %101#1, %105 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %107 = shrsi %106, %104 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %108:3 = fork [3] %107 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %109 = muli %108#1, %108#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %110 = cmpi eq, %109, %99#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %111:5 = fork [5] %110 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %112 = buffer %108#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %111#4, %112 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %111#3, %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %111#2, %99#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %113 = buffer %101#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %111#1, %113 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %114 = buffer %102#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %115 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %115, %114 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %116 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %118 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i32>
    %119:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %120 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %121 = constant %120 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %122 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %123 = constant %122 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %124 = muli %119#2, %119#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %125 = cmpi slt, %124, %117#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %127 = buffer %119#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i32>
    %128 = addi %127, %123 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %129 = buffer %119#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i32>
    %130 = addi %129, %121 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %131 = select %126#1[%128, %118] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %133 = select %126#0[%falseResult_49, %130] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %134:2 = fork [2] %133 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %135 = cmpi sgt, %132#1, %134#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %136:4 = fork [4] %135 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %136#3, %134#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %137 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <>
    %138 = buffer %136#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %138, %137 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %139 = buffer %117#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %140 = buffer %136#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %140, %139 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %136#0, %132#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %141:2 = fork [2] %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %142:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %143:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %144 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %145 = constant %144 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %146 = addi %142#1, %143#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %147 = shrsi %146, %145 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %148:3 = fork [3] %147 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %149 = muli %148#1, %148#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %150 = cmpi eq, %149, %141#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %151:5 = fork [5] %150 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %152 = buffer %148#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %151#4, %152 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %151#3, %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %151#2, %141#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %153 = buffer %142#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %151#1, %153 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %154 = buffer %143#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer45"} : <i32>
    %155 = buffer %151#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_66, %falseResult_67 = cond_br %155, %154 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %156 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer50"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %158 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer49"} : <i32>
    %159:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %160 = buffer %falseResult_61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer48"} : <>
    %161 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %162 = constant %161 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %163 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %164 = constant %163 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %165 = muli %159#2, %159#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %166 = cmpi slt, %165, %157#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %167:2 = fork [2] %166 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %168 = addi %159#1, %164 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %169 = addi %159#0, %162 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %170 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer51"} : <i32>
    %171 = select %167#1[%170, %158] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %172:2 = fork [2] %171 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %173 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer52"} : <i32>
    %174 = select %167#0[%falseResult_67, %173] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %175:2 = fork [2] %174 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %176 = cmpi sgt, %172#1, %175#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %177:4 = fork [4] %176 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %177#3, %175#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %177#2, %160 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %177#1, %157#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %177#0, %172#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %178 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer53"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %180:2 = fork [2] %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %181:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %182 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %183 = constant %182 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %184 = addi %180#1, %181#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %185 = shrsi %184, %183 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %186:3 = fork [3] %185 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %187 = muli %186#1, %186#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %188 = cmpi eq, %187, %179#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %189:5 = fork [5] %188 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %190 = buffer %186#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer57"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %189#4, %190 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %191 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer56"} : <>
    %trueResult_78, %falseResult_79 = cond_br %189#3, %191 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %189#2, %179#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %192 = buffer %180#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer54"} : <i32>
    %193 = buffer %189#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %193, %192 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %194 = buffer %181#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer55"} : <i32>
    %195 = buffer %189#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer58"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %195, %194 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %196 = buffer %falseResult_81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i32>
    %197:2 = fork [2] %196 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %198:4 = fork [4] %falseResult_77 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %199 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %200 = constant %199 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %201 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %202 = constant %201 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %203 = muli %198#2, %198#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %204 = cmpi slt, %203, %197#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %205:2 = fork [2] %204 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %206 = buffer %198#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i32>
    %207 = addi %206, %202 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %208 = addi %198#0, %200 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %209 = select %205#1[%207, %falseResult_83] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %210:2 = fork [2] %209 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %211 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer63"} : <i32>
    %212 = select %205#0[%falseResult_85, %211] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %213:2 = fork [2] %212 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %214 = buffer %213#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer64"} : <i32>
    %215 = cmpi sgt, %210#1, %214 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %216:4 = fork [4] %215 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %216#3, %213#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %217 = buffer %falseResult_79, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer62"} : <>
    %218 = buffer %216#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer65"} : <i1>
    %trueResult_88, %falseResult_89 = cond_br %218, %217 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %216#1, %197#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %216#0, %210#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %219 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer66"} : <i32>
    %220:2 = fork [2] %219 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %221:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %222 = buffer %falseResult_87, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer68"} : <i32>
    %223:2 = fork [2] %222 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %224 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %225 = constant %224 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %226 = addi %221#1, %223#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %227 = buffer %226, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer70"} : <i32>
    %228 = shrsi %227, %225 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %229:3 = fork [3] %228 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %230 = muli %229#1, %229#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %231 = cmpi eq, %230, %220#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %232:5 = fork [5] %231 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %233 = buffer %229#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer71"} : <i32>
    %trueResult_94, %falseResult_95 = cond_br %232#4, %233 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %232#3, %falseResult_89 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %232#2, %220#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %234 = buffer %221#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %232#1, %234 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %235 = buffer %223#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer69"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %232#0, %235 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %236 = buffer %falseResult_99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer73"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %238 = buffer %falseResult_101, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer74"} : <i32>
    %239:4 = fork [4] %falseResult_95 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %240 = buffer %falseResult_97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer72"} : <>
    %241 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %242 = constant %241 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %243 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %244 = constant %243 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %245 = muli %239#2, %239#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %246 = cmpi slt, %245, %237#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %247:2 = fork [2] %246 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %248 = buffer %239#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer75"} : <i32>
    %249 = addi %248, %244 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %250 = addi %239#0, %242 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %251 = select %247#1[%249, %238] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %252:2 = fork [2] %251 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %253 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer76"} : <i32>
    %254 = select %247#0[%falseResult_103, %253] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %255:2 = fork [2] %254 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %256 = cmpi sgt, %252#1, %255#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %257:4 = fork [4] %256 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %257#3, %255#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %257#2, %240 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %257#1, %237#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %257#0, %252#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %258 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer79"} : <i32>
    %259:2 = fork [2] %258 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %260 = buffer %falseResult_111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer80"} : <i32>
    %261 = buffer %260, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer81"} : <i32>
    %262:2 = fork [2] %261 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %263 = buffer %falseResult_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer77"} : <i32>
    %264:2 = fork [2] %263 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %265 = buffer %falseResult_107, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer78"} : <>
    %266 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %267 = constant %266 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %268 = addi %262#1, %264#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %269 = shrsi %268, %267 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %270:3 = fork [3] %269 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %271 = muli %270#1, %270#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %272 = cmpi eq, %271, %259#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %273:5 = fork [5] %272 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %274 = buffer %270#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer84"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %273#4, %274 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %trueResult_114, %falseResult_115 = cond_br %273#3, %265 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %273#2, %259#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %275 = buffer %262#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer82"} : <i32>
    %276 = buffer %273#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer85"} : <i1>
    %trueResult_118, %falseResult_119 = cond_br %276, %275 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %277 = buffer %264#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer83"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %273#0, %277 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %278 = buffer %falseResult_117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer87"} : <i32>
    %279:2 = fork [2] %278 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %280 = buffer %falseResult_121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer86"} : <i32>
    %281:4 = fork [4] %falseResult_113 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %282 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %283 = constant %282 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %284 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %285 = constant %284 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %286 = muli %281#2, %281#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %287 = cmpi slt, %286, %279#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %288:2 = fork [2] %287 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %289 = addi %281#1, %285 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %290 = addi %281#0, %283 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %291 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer90"} : <i32>
    %292 = select %288#1[%291, %falseResult_119] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %293:2 = fork [2] %292 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %294 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer91"} : <i32>
    %295 = select %288#0[%280, %294] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %296:2 = fork [2] %295 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %297 = cmpi sgt, %293#1, %296#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %298:4 = fork [4] %297 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %298#3, %296#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %299 = buffer %falseResult_115, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer89"} : <>
    %300 = buffer %298#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer93"} : <i1>
    %trueResult_124, %falseResult_125 = cond_br %300, %299 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %301 = buffer %279#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer88"} : <i32>
    %302 = buffer %298#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer92"} : <i1>
    %trueResult_126, %falseResult_127 = cond_br %302, %301 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %298#0, %293#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %303:2 = fork [2] %falseResult_127 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %304:2 = fork [2] %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %305 = buffer %falseResult_123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer94"} : <i32>
    %306:2 = fork [2] %305 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %307 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %308 = constant %307 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %309 = buffer %304#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer97"} : <i32>
    %310 = addi %309, %306#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %311 = shrsi %310, %308 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %312:3 = fork [3] %311 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %313 = muli %312#1, %312#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %314 = cmpi eq, %313, %303#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %315:5 = fork [5] %314 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %316 = buffer %312#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer99"} : <i32>
    %trueResult_130, %falseResult_131 = cond_br %315#4, %316 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %315#3, %falseResult_125 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %317 = buffer %303#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer95"} : <i32>
    %trueResult_134, %falseResult_135 = cond_br %315#2, %317 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %318 = buffer %304#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer96"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %315#1, %318 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %319 = buffer %306#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer98"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %315#0, %319 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %320 = buffer %falseResult_135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer101"} : <i32>
    %321:2 = fork [2] %320 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %322 = buffer %falseResult_137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer100"} : <i32>
    %323:4 = fork [4] %falseResult_131 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %324 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %325 = constant %324 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %326 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %327 = constant %326 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %328 = muli %323#2, %323#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %329 = cmpi slt, %328, %321#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %330:2 = fork [2] %329 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %331 = buffer %323#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer104"} : <i32>
    %332 = addi %331, %327 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %333 = buffer %323#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer103"} : <i32>
    %334 = addi %333, %325 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %335 = select %330#1[%332, %322] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %336:2 = fork [2] %335 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %337 = buffer %falseResult_139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer102"} : <i32>
    %338 = select %330#0[%337, %334] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %339:2 = fork [2] %338 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %340 = cmpi sgt, %336#1, %339#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %341:4 = fork [4] %340 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %341#3, %339#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %342 = buffer %falseResult_133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer105"} : <>
    %trueResult_142, %falseResult_143 = cond_br %341#2, %342 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %341#1, %336#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %341#0, %321#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %343 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %343, %0#1 : <i32>, <>
  }
}

