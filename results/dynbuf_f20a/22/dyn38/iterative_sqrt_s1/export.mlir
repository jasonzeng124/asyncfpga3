module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.562500e-02 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 10 : ui32, 11 : ui32, 12 : ui32, 13 : ui32, 14 : ui32, 15 : ui32, 16 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %11 = mux %18#1 [%7, %falseResult_145] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %14 = mux %18#2 [%5#0, %falseResult_147] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_143]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %21 = addi %13#1, %10#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = shrsi %21, %20 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %24 = muli %23#1, %23#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %25 = cmpi eq, %24, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %27 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %26#4, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %28 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %26#3, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %26#2, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %29 = buffer %10#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %26#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %30 = buffer %13#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %26#0, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %31 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %33:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %34 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %39 = muli %33#2, %33#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %40 = cmpi slt, %39, %32#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %42 = addi %33#1, %38 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %43 = buffer %33#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %44 = addi %43, %36 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %45 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %46 = select %41#1[%42, %45] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %48 = select %41#0[%falseResult_11, %44] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %50 = cmpi sgt, %47#1, %49#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %51#3, %49#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %51#2, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %51#1, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %51#0, %47#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %52 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %54:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %55:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %56 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %59 = addi %54#1, %55#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %60 = shrsi %59, %58 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %61 = buffer %60, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %62:3 = fork [3] %61 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %63 = muli %62#1, %62#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %64 = cmpi eq, %63, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %65:5 = fork [5] %64 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %66 = buffer %62#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %65#4, %66 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %65#3, %56 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %65#2, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %67 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %68 = buffer %65#1, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %68, %67 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %69 = buffer %55#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %65#0, %69 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %70 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %72:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %73 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %74 = constant %73 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %77 = muli %72#2, %72#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %78 = cmpi slt, %77, %71#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %80 = addi %72#1, %76 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %81 = addi %72#0, %74 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %82 = select %79#1[%80, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %83:2 = fork [2] %82 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %84 = buffer %81, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i32>
    %85 = select %79#0[%falseResult_31, %84] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %86:2 = fork [2] %85 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %87 = cmpi sgt, %83#1, %86#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %88:4 = fork [4] %87 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %88#3, %86#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %89 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_34, %falseResult_35 = cond_br %88#2, %89 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %88#1, %71#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %88#0, %83#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %90:2 = fork [2] %falseResult_37 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %91:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %92:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %93 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <>
    %94 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %95 = constant %94 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %96 = addi %91#1, %92#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %97 = shrsi %96, %95 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %98:3 = fork [3] %97 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %99 = muli %98#1, %98#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %100 = buffer %90#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i32>
    %101 = buffer %99, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i32>
    %102 = cmpi eq, %101, %100 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %103:5 = fork [5] %102 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %104 = buffer %98#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %103#4, %104 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %103#3, %93 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %105 = buffer %90#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %103#2, %105 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %106 = buffer %91#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %103#1, %106 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %107 = buffer %92#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %103#0, %107 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %108 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %110 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %111:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %112 = buffer %falseResult_43, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <>
    %113 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %114 = constant %113 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %115 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %116 = constant %115 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %117 = muli %111#2, %111#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %118 = cmpi slt, %117, %109#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %119:2 = fork [2] %118 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %120 = buffer %111#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %121 = addi %120, %116 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %122 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %123 = addi %122, %114 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %124 = select %119#1[%121, %110] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %125:2 = fork [2] %124 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %126 = select %119#0[%falseResult_49, %123] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %127:2 = fork [2] %126 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %128 = cmpi sgt, %125#1, %127#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %129:4 = fork [4] %128 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %129#3, %127#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %129#2, %112 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %129#1, %109#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %129#0, %125#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %130 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer35"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %132:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %133:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %134 = buffer %falseResult_53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer34"} : <>
    %135 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %136 = constant %135 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %137 = addi %132#1, %133#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %138 = shrsi %137, %136 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %139:3 = fork [3] %138 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %140 = muli %139#1, %139#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %141 = cmpi eq, %140, %131#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %142 = buffer %141, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer39"} : <i1>
    %143:5 = fork [5] %142 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %144 = buffer %139#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer38"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %143#4, %144 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %143#3, %134 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %143#2, %131#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %145 = buffer %132#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %143#1, %145 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %146 = buffer %133#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %143#0, %146 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %147 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer41"} : <i32>
    %148:2 = fork [2] %147 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %149:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %150 = buffer %falseResult_61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer40"} : <>
    %151 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %152 = constant %151 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %153 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %154 = constant %153 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %155 = muli %149#2, %149#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %156 = cmpi slt, %155, %148#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %158 = buffer %149#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer44"} : <i32>
    %159 = addi %158, %154 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %160 = buffer %149#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer43"} : <i32>
    %161 = addi %160, %152 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %162 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer42"} : <i32>
    %163 = select %157#1[%159, %162] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %164:2 = fork [2] %163 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %165 = select %157#0[%falseResult_67, %161] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %166:2 = fork [2] %165 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %167 = cmpi sgt, %164#1, %166#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %168:4 = fork [4] %167 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %168#3, %166#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %168#2, %150 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %168#1, %148#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %168#0, %164#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %169 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer46"} : <i32>
    %170:2 = fork [2] %169 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %171:2 = fork [2] %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %172:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %173 = buffer %falseResult_71, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer45"} : <>
    %174 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %175 = constant %174 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %176 = addi %171#1, %172#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %177 = shrsi %176, %175 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %178:3 = fork [3] %177 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %179 = muli %178#1, %178#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %180 = cmpi eq, %179, %170#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %181:5 = fork [5] %180 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %182 = buffer %178#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %181#4, %182 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %181#3, %173 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %181#2, %170#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %183 = buffer %171#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer47"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %181#1, %183 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %184 = buffer %172#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %181#0, %184 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %185 = buffer %falseResult_81, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer50"} : <i32>
    %186:2 = fork [2] %185 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %187 = buffer %falseResult_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer51"} : <i32>
    %188:4 = fork [4] %falseResult_77 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %189 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %190 = constant %189 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %191 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %192 = constant %191 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %193 = muli %188#2, %188#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %194 = cmpi slt, %193, %186#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %195:2 = fork [2] %194 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %196 = addi %188#1, %192 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %197 = addi %188#0, %190 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %198 = select %195#1[%196, %187] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %199:2 = fork [2] %198 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %200 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer53"} : <i32>
    %201 = select %195#0[%falseResult_85, %200] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %202:2 = fork [2] %201 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %203 = cmpi sgt, %199#1, %202#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %204:4 = fork [4] %203 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %204#3, %202#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %205 = buffer %falseResult_79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer52"} : <>
    %trueResult_88, %falseResult_89 = cond_br %204#2, %205 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %204#1, %186#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %204#0, %199#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %206 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer55"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %208:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %209:2 = fork [2] %falseResult_87 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %210 = buffer %falseResult_89, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer54"} : <>
    %211 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %212 = constant %211 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %213 = addi %208#1, %209#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %214 = shrsi %213, %212 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %215:3 = fork [3] %214 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %216 = muli %215#1, %215#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %217 = cmpi eq, %216, %207#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %218:5 = fork [5] %217 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %219 = buffer %215#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer58"} : <i32>
    %220 = buffer %218#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_94, %falseResult_95 = cond_br %220, %219 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %218#3, %210 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %218#2, %207#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %221 = buffer %208#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer56"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %218#1, %221 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %222 = buffer %209#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer57"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %218#0, %222 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %223:2 = fork [2] %falseResult_99 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %224 = buffer %falseResult_101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer60"} : <i32>
    %225 = buffer %falseResult_103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer61"} : <i32>
    %226:4 = fork [4] %falseResult_95 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %227 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %228 = constant %227 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %229 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %230 = constant %229 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %231 = muli %226#2, %226#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %232 = buffer %223#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer63"} : <i32>
    %233 = cmpi slt, %231, %232 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %234:2 = fork [2] %233 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %235 = addi %226#1, %230 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %236 = addi %226#0, %228 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %237 = select %234#1[%235, %224] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %238:2 = fork [2] %237 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %239 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer65"} : <i32>
    %240 = select %234#0[%225, %239] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %241:2 = fork [2] %240 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %242 = cmpi sgt, %238#1, %241#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %243:4 = fork [4] %242 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %243#3, %241#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %244 = buffer %falseResult_97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer64"} : <>
    %trueResult_106, %falseResult_107 = cond_br %243#2, %244 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %245 = buffer %223#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer62"} : <i32>
    %trueResult_108, %falseResult_109 = cond_br %243#1, %245 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %243#0, %238#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %246 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer66"} : <i32>
    %247:2 = fork [2] %246 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %248:2 = fork [2] %falseResult_111 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %249:2 = fork [2] %falseResult_105 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %250 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %251 = constant %250 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %252 = addi %248#1, %249#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %253 = shrsi %252, %251 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %254:3 = fork [3] %253 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %255 = muli %254#1, %254#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %256 = cmpi eq, %255, %247#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %257:5 = fork [5] %256 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %258 = buffer %254#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer70"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %257#4, %258 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %259 = buffer %falseResult_107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer69"} : <>
    %trueResult_114, %falseResult_115 = cond_br %257#3, %259 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %257#2, %247#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %260 = buffer %248#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %257#1, %260 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %261 = buffer %249#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %257#0, %261 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %262 = buffer %falseResult_117, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer72"} : <i32>
    %263:2 = fork [2] %262 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %264 = buffer %falseResult_119, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer73"} : <i32>
    %265 = buffer %falseResult_113, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer74"} : <i32>
    %266:4 = fork [4] %265 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %267 = buffer %falseResult_115, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer71"} : <>
    %268 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %269 = constant %268 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %270 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %271 = constant %270 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %272 = muli %266#2, %266#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %273 = cmpi slt, %272, %263#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %274:2 = fork [2] %273 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %275 = addi %266#1, %271 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %276 = buffer %266#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer75"} : <i32>
    %277 = addi %276, %269 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %278 = select %274#1[%275, %264] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %279:2 = fork [2] %278 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %280 = select %274#0[%falseResult_121, %277] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %281:2 = fork [2] %280 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %282 = cmpi sgt, %279#1, %281#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %283:4 = fork [4] %282 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %283#3, %281#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %283#2, %267 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %283#1, %263#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %283#0, %279#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %284 = buffer %falseResult_127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer77"} : <i32>
    %285:2 = fork [2] %284 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %286:2 = fork [2] %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %287:2 = fork [2] %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %288 = buffer %falseResult_125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer76"} : <>
    %289 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %290 = constant %289 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %291 = addi %286#1, %287#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %292 = buffer %291, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer80"} : <i32>
    %293 = shrsi %292, %290 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %294:3 = fork [3] %293 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %295 = muli %294#1, %294#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %296 = cmpi eq, %295, %285#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %297:5 = fork [5] %296 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %298 = buffer %294#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer81"} : <i32>
    %trueResult_130, %falseResult_131 = cond_br %297#4, %298 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %297#3, %288 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_134, %falseResult_135 = cond_br %297#2, %285#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %299 = buffer %286#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer78"} : <i32>
    %300 = buffer %297#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer82"} : <i1>
    %trueResult_136, %falseResult_137 = cond_br %300, %299 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %301 = buffer %287#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer79"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %297#0, %301 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %302 = buffer %falseResult_135, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer84"} : <i32>
    %303:2 = fork [2] %302 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %304:4 = fork [4] %falseResult_131 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %305 = buffer %falseResult_133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer83"} : <>
    %306 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %307 = constant %306 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %308 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %309 = constant %308 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %310 = muli %304#2, %304#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %311 = cmpi slt, %310, %303#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %312:2 = fork [2] %311 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %313 = addi %304#1, %309 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %314 = buffer %304#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer85"} : <i32>
    %315 = addi %314, %307 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %316 = select %312#1[%313, %falseResult_137] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %317:2 = fork [2] %316 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %318 = select %312#0[%falseResult_139, %315] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %319:2 = fork [2] %318 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %320 = cmpi sgt, %317#1, %319#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %321:4 = fork [4] %320 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %321#3, %319#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_142, %falseResult_143 = cond_br %321#2, %305 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %321#1, %317#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %321#0, %303#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %322 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %322, %0#1 : <i32>, <>
  }
}

