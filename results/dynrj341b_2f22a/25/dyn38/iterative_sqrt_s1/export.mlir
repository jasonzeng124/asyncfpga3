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
    %12 = mux %18#2 [%5#0, %falseResult_147] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_143]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %18:3 = fork [3] %17 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %21 = addi %11#1, %9#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %24 = shrsi %23, %20 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %26 = muli %25#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %27 = cmpi eq, %26, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28:5 = fork [5] %27 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %28#4, %25#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %28#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %28#2, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %29 = buffer %9#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %28#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %28#0, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %31:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %32:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %37 = muli %32#2, %32#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %38 = cmpi slt, %37, %31#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %40 = addi %32#1, %36 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %41 = addi %32#0, %34 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %42 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %44 = select %39#1[%40, %43] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %46 = select %39#0[%falseResult_11, %41] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %48 = cmpi sgt, %45#1, %47#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i1>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %51#3, %47#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %51#2, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %51#1, %31#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %51#0, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %52:2 = fork [2] %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %53:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %54:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %57 = addi %53#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %60 = shrsi %59, %56 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %61:3 = fork [3] %60 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %62 = muli %61#1, %61#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %63 = cmpi eq, %62, %52#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %64:5 = fork [5] %63 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %64#4, %61#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %64#3, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %64#2, %52#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %64#1, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %64#0, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %65:2 = fork [2] %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %66 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %68 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <>
    %69 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %70 = constant %69 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %71 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %72 = constant %71 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %73 = muli %67#2, %67#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %74 = buffer %65#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i32>
    %76 = cmpi slt, %73, %75 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %78 = addi %67#1, %72 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %79 = addi %67#0, %70 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %80 = select %77#1[%78, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %83 = select %77#0[%falseResult_31, %79] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %85 = buffer %84#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i32>
    %86 = cmpi sgt, %82#1, %85 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %87:4 = fork [4] %86 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %87#3, %84#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %88 = buffer %87#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %88, %68 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %87#1, %65#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %87#0, %82#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %89 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %92 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %94:2 = fork [2] %93 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %95 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i32>
    %97:2 = fork [2] %96 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %98 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %99 = constant %98 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %100 = addi %94#1, %97#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %101 = shrsi %100, %99 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %102:3 = fork [3] %101 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %103 = muli %102#1, %102#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %104 = cmpi eq, %103, %91#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %105:5 = fork [5] %104 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %105#4, %102#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %105#3, %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %105#2, %91#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %105#1, %94#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %105#0, %97#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %106:2 = fork [2] %falseResult_45 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %107:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %108 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %109 = constant %108 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %110 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %111 = constant %110 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %112 = muli %107#2, %107#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %113 = cmpi slt, %112, %106#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %115 = addi %107#1, %111 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %116 = addi %107#0, %109 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %117 = select %114#1[%115, %falseResult_47] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %118:2 = fork [2] %117 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %119 = select %114#0[%falseResult_49, %116] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %120:2 = fork [2] %119 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %121 = cmpi sgt, %118#1, %120#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %122:4 = fork [4] %121 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %122#3, %120#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %122#2, %falseResult_43 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %122#1, %106#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %122#0, %118#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %123:2 = fork [2] %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %124:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %125:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %126 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %127 = constant %126 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %128 = addi %124#1, %125#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %129 = shrsi %128, %127 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer27"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer28"} : <i32>
    %132:3 = fork [3] %131 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %133 = muli %132#1, %132#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %134 = cmpi eq, %133, %123#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %135:5 = fork [5] %134 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %135#4, %132#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %135#3, %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %135#2, %123#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %135#1, %124#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %135#0, %125#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %136 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer29"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer30"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %139 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer31"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer32"} : <i32>
    %141:4 = fork [4] %140 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %142 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %143 = constant %142 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %144 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %145 = constant %144 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %146 = muli %141#2, %141#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %147 = cmpi slt, %146, %138#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %148:2 = fork [2] %147 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %149 = addi %141#1, %145 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %150 = addi %141#0, %143 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %151 = select %148#1[%149, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer33"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer34"} : <i32>
    %154:2 = fork [2] %153 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %155 = select %148#0[%falseResult_67, %150] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer35"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer36"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %159 = cmpi sgt, %154#1, %158#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %160:4 = fork [4] %159 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %160#3, %158#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %160#2, %falseResult_61 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %160#1, %138#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %160#0, %154#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %161:2 = fork [2] %falseResult_73 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %162:2 = fork [2] %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %163:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %164 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %165 = constant %164 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %166 = addi %162#1, %163#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer37"} : <i32>
    %168 = shrsi %167, %165 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %169:3 = fork [3] %168 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %170 = muli %169#1, %169#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %171 = cmpi eq, %170, %161#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %172:5 = fork [5] %171 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %172#4, %169#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %172#3, %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %172#2, %161#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %172#1, %162#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %172#0, %163#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %173:2 = fork [2] %falseResult_81 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %174:4 = fork [4] %falseResult_77 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %175 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %176 = constant %175 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %177 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %178 = constant %177 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %179 = muli %174#2, %174#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %180 = cmpi slt, %179, %173#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %182 = addi %174#1, %178 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %183 = addi %174#0, %176 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %184 = select %181#1[%182, %falseResult_83] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %185:2 = fork [2] %184 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %186 = select %181#0[%falseResult_85, %183] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %187:2 = fork [2] %186 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %188 = cmpi sgt, %185#1, %187#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %189:4 = fork [4] %188 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %189#3, %187#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %189#2, %falseResult_79 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %189#1, %173#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %189#0, %185#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %190 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer38"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer39"} : <i32>
    %192:2 = fork [2] %191 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %193:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %194 = buffer %falseResult_87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer40"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer41"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %197 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %198 = constant %197 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %199 = addi %193#1, %196#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer42"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer43"} : <i32>
    %202 = shrsi %201, %198 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %203:3 = fork [3] %202 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %204 = muli %203#1, %203#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %205 = cmpi eq, %204, %192#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %206:5 = fork [5] %205 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %trueResult_94, %falseResult_95 = cond_br %206#4, %203#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %206#3, %falseResult_89 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %206#2, %192#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %206#1, %193#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %206#0, %196#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %207:2 = fork [2] %falseResult_99 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %208:4 = fork [4] %falseResult_95 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %209 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %210 = constant %209 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %211 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %212 = constant %211 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %213 = muli %208#2, %208#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %214 = cmpi slt, %213, %207#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %215:2 = fork [2] %214 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %216 = addi %208#1, %212 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %217 = addi %208#0, %210 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %218 = select %215#1[%216, %falseResult_101] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer44"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer45"} : <i32>
    %221:2 = fork [2] %220 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %222 = select %215#0[%falseResult_103, %217] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer46"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer47"} : <i32>
    %225:2 = fork [2] %224 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %226 = cmpi sgt, %221#1, %225#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %227:4 = fork [4] %226 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %227#3, %225#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %227#2, %falseResult_97 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %227#1, %207#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %227#0, %221#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %228 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer48"} : <i32>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer49"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %231:2 = fork [2] %falseResult_111 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %232:2 = fork [2] %falseResult_105 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %233 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %234 = constant %233 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %235 = addi %231#1, %232#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer52"} : <i32>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer53"} : <i32>
    %238 = shrsi %237, %234 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %239:3 = fork [3] %238 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %240 = muli %239#1, %239#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %241 = cmpi eq, %240, %230#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer54"} : <i1>
    %243:5 = fork [5] %242 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %trueResult_112, %falseResult_113 = cond_br %243#4, %239#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %244 = buffer %falseResult_107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer50"} : <>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer51"} : <>
    %trueResult_114, %falseResult_115 = cond_br %243#3, %245 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %243#2, %230#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %243#1, %231#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %243#0, %232#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %246:2 = fork [2] %falseResult_117 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %247:4 = fork [4] %falseResult_113 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %248 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %249 = constant %248 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %250 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %251 = constant %250 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %252 = muli %247#2, %247#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer55"} : <i32>
    %254 = cmpi slt, %253, %246#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer56"} : <i1>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer57"} : <i1>
    %257:2 = fork [2] %256 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %258 = addi %247#1, %251 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %259 = addi %247#0, %249 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %260 = select %257#1[%258, %falseResult_119] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %261:2 = fork [2] %260 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %262 = select %257#0[%falseResult_121, %259] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %263:2 = fork [2] %262 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %264 = cmpi sgt, %261#1, %263#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer58"} : <i1>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer59"} : <i1>
    %267:4 = fork [4] %266 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %267#3, %263#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %267#2, %falseResult_115 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %267#1, %246#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %267#0, %261#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %268 = buffer %falseResult_127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer61"} : <i32>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer62"} : <i32>
    %270:2 = fork [2] %269 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %271:2 = fork [2] %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %272:2 = fork [2] %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %273 = buffer %falseResult_125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer60"} : <>
    %274 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %275 = constant %274 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %276 = addi %271#1, %272#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer63"} : <i32>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer64"} : <i32>
    %279 = shrsi %278, %275 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %280:3 = fork [3] %279 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %281 = muli %280#1, %280#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %282 = cmpi eq, %281, %270#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %283:5 = fork [5] %282 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %trueResult_130, %falseResult_131 = cond_br %283#4, %280#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %283#3, %273 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_134, %falseResult_135 = cond_br %283#2, %270#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %283#1, %271#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %283#0, %272#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %284:2 = fork [2] %falseResult_135 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %285:4 = fork [4] %falseResult_131 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %286 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %287 = constant %286 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %288 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %289 = constant %288 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %290 = muli %285#2, %285#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %291 = cmpi slt, %290, %284#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %292:2 = fork [2] %291 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %293 = addi %285#1, %289 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %294 = addi %285#0, %287 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %295 = select %292#1[%293, %falseResult_137] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %296:2 = fork [2] %295 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %297 = select %292#0[%falseResult_139, %294] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %298:2 = fork [2] %297 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %299 = cmpi sgt, %296#1, %298#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer65"} : <i1>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer66"} : <i1>
    %302:4 = fork [4] %301 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %302#3, %298#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_142, %falseResult_143 = cond_br %302#2, %falseResult_133 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %302#1, %296#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %302#0, %284#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %303 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %303, %0#1 : <i32>, <>
  }
}

