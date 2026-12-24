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
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_71]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %19 = addi %11#1, %9#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %21 = shrsi %20, %18 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %23 = muli %22#1, %22#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %24 = cmpi eq, %23, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %25:5 = fork [5] %24 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %26 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %25#4, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %27 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %28 = buffer %25#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %28, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %25#2, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %29 = buffer %9#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %25#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %30 = buffer %11#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %31 = buffer %25#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %31, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %32 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %34 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %40 = muli %35#2, %35#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %41 = cmpi slt, %40, %33#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %43 = addi %35#1, %39 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %44 = buffer %35#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %45 = addi %44, %37 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %46 = select %42#1[%43, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %48 = select %42#0[%falseResult_11, %45] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %50 = cmpi sgt, %47#1, %49#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %51#3, %49#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %51#2, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %51#1, %33#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %51#0, %47#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %52 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %54:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %55:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %56 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %59 = addi %54#1, %55#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %60 = shrsi %59, %58 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %61:3 = fork [3] %60 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %62 = muli %61#1, %61#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %63 = cmpi eq, %62, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %64:5 = fork [5] %63 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %65 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %66 = buffer %64#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %66, %65 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %64#3, %56 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %64#2, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %67 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %64#1, %67 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %68 = buffer %55#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %64#0, %68 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %69 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %71:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %72 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <>
    %73 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %74 = constant %73 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %77 = muli %71#2, %71#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %78 = buffer %70#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i32>
    %79 = cmpi slt, %77, %78 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %81 = addi %71#1, %76 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %82 = addi %71#0, %74 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %83 = buffer %falseResult_29, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i32>
    %84 = select %80#1[%81, %83] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %85:2 = fork [2] %84 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %86 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %88 = select %80#0[%falseResult_31, %87] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %89:2 = fork [2] %88 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %90 = cmpi sgt, %85#1, %89#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %91:4 = fork [4] %90 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %92 = buffer %89#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %91#3, %92 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %93 = buffer %91#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %93, %72 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %94 = buffer %91#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %94, %70#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %91#0, %85#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %95 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %97:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %98:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %99 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %100 = constant %99 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %101 = addi %97#1, %98#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %102 = shrsi %101, %100 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i32>
    %104:3 = fork [3] %103 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %105 = muli %104#1, %104#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %106 = cmpi eq, %105, %96#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i1>
    %108:5 = fork [5] %107 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %109 = buffer %104#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i32>
    %110 = buffer %109, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %108#4, %110 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %111 = buffer %108#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %111, %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %112 = buffer %108#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %112, %96#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %113 = buffer %97#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %108#1, %113 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %114 = buffer %98#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %108#0, %114 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %115:2 = fork [2] %falseResult_45 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %116 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i32>
    %118:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %119 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %120 = constant %119 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %121 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %122 = constant %121 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %123 = muli %118#2, %118#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %124 = buffer %115#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i32>
    %125 = cmpi slt, %123, %124 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %127 = addi %118#1, %122 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %128 = addi %118#0, %120 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %129 = select %126#1[%127, %117] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %130:2 = fork [2] %129 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %131 = buffer %128, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i32>
    %132 = select %126#0[%falseResult_49, %131] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %133:2 = fork [2] %132 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %134 = cmpi sgt, %130#1, %133#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %135:4 = fork [4] %134 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %135#3, %133#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %135#2, %falseResult_43 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %136 = buffer %115#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %137 = buffer %135#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %137, %136 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %135#0, %130#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %138:2 = fork [2] %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %139 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer46"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer48"} : <i32>
    %141:2 = fork [2] %140 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %142 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer42"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer43"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %145 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer44"} : <>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer45"} : <>
    %147 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %148 = constant %147 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %149 = addi %141#1, %144#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %150 = shrsi %149, %148 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %151:3 = fork [3] %150 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %152 = muli %151#1, %151#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %153 = cmpi eq, %152, %138#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %154:5 = fork [5] %153 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %155 = buffer %151#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer51"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %154#4, %155 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %154#3, %146 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %156 = buffer %138#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer47"} : <i32>
    %157 = buffer %154#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_62, %falseResult_63 = cond_br %157, %156 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %158 = buffer %141#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %154#1, %158 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %159 = buffer %144#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer50"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %154#0, %159 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %160:2 = fork [2] %falseResult_63 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %161:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %162 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer53"} : <>
    %163 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %164 = constant %163 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %165 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %166 = constant %165 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %167 = muli %161#2, %161#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %168 = cmpi slt, %167, %160#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %169:2 = fork [2] %168 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %170 = addi %161#1, %166 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %171 = buffer %161#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer55"} : <i32>
    %172 = addi %171, %164 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %173 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer54"} : <i32>
    %174 = select %169#1[%170, %173] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %175:2 = fork [2] %174 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %176 = select %169#0[%falseResult_67, %172] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %177:2 = fork [2] %176 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %178 = cmpi sgt, %175#1, %177#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %179:4 = fork [4] %178 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %179#3, %177#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %179#2, %162 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %179#1, %175#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %179#0, %160#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %180 = mux %index_77 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %180, %0#1 : <i32>, <>
  }
}

