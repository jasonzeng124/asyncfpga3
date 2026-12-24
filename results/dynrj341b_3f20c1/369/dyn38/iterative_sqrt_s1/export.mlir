module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-02 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8 = mux %18#0 [%5#1, %falseResult_69] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %11 = mux %18#1 [%7, %falseResult_73] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %14 = mux %18#2 [%5#0, %falseResult_75] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_71]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %21 = addi %13#1, %10#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = shrsi %21, %20 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %24 = muli %23#1, %23#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %25 = cmpi eq, %24, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %27:5 = fork [5] %26 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %28 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %27#4, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %29 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %27#3, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %30 = buffer %17#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %27#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %31 = buffer %10#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %27#1, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %32 = buffer %13#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %27#0, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %33 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %40 = muli %35#2, %35#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %41 = cmpi slt, %40, %34#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %43 = addi %35#1, %39 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %44 = addi %35#0, %37 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %45 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %46 = select %42#1[%43, %45] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %49 = buffer %44, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %50 = select %42#0[%falseResult_11, %49] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %53 = cmpi sgt, %48#1, %52#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %54:4 = fork [4] %53 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %54#3, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %55 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %trueResult_16, %falseResult_17 = cond_br %54#2, %55 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %56 = buffer %34#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %54#1, %56 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %54#0, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %57 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %59:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %60:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %61 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %64 = addi %59#1, %60#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %65 = shrsi %64, %63 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %66:3 = fork [3] %65 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %67 = muli %66#1, %66#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %68 = cmpi eq, %67, %58#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %70:5 = fork [5] %69 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %71 = buffer %66#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %70#4, %71 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %70#3, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %72 = buffer %58#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %70#2, %72 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %73 = buffer %59#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %70#1, %73 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %74 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %70#0, %74 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %75:2 = fork [2] %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %76 = buffer %falseResult_29, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %77:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %78 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %79 = constant %78 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %80 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %81 = constant %80 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %82 = muli %77#2, %77#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %83 = buffer %75#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %84 = cmpi slt, %82, %83 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %86 = addi %77#1, %81 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %87 = buffer %77#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %88 = addi %87, %79 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %89 = select %85#1[%86, %76] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %92 = select %85#0[%falseResult_31, %88] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %94:2 = fork [2] %93 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %95 = cmpi sgt, %91#1, %94#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %96:4 = fork [4] %95 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %96#3, %94#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %97 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <>
    %trueResult_34, %falseResult_35 = cond_br %96#2, %97 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %98 = buffer %75#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %96#1, %98 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %96#0, %91#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %99 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %101:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %102:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %103 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <>
    %104 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %105 = constant %104 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %106 = addi %101#1, %102#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %107 = shrsi %106, %105 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %108:3 = fork [3] %107 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %109 = muli %108#1, %108#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %110 = cmpi eq, %109, %100#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i1>
    %112:5 = fork [5] %111 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %113 = buffer %108#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %112#4, %113 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %112#3, %103 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %114 = buffer %100#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %112#2, %114 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %115 = buffer %101#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %112#1, %115 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %116 = buffer %102#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %112#0, %116 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %117 = buffer %falseResult_45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %119:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %120 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <>
    %121 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %122 = constant %121 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %123 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %124 = constant %123 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %125 = muli %119#2, %119#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %126 = cmpi slt, %125, %118#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %128 = addi %119#1, %124 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %129 = addi %119#0, %122 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %130 = buffer %falseResult_47, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i32>
    %131 = select %127#1[%128, %130] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i32>
    %133:2 = fork [2] %132 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %134 = buffer %129, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i32>
    %135 = select %127#0[%falseResult_49, %134] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %138 = cmpi sgt, %133#1, %137#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %139:4 = fork [4] %138 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %139#3, %137#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %139#2, %120 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %140 = buffer %118#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %139#1, %140 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %139#0, %133#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %141 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer46"} : <i32>
    %142:2 = fork [2] %141 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %143:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %144:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %145 = buffer %falseResult_53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer45"} : <>
    %146 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %147 = constant %146 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %148 = addi %143#1, %144#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %149 = shrsi %148, %147 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %150:3 = fork [3] %149 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %151 = muli %150#1, %150#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %152 = cmpi eq, %151, %142#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer51"} : <i1>
    %154:5 = fork [5] %153 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %155 = buffer %150#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer50"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %154#4, %155 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %154#3, %145 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %156 = buffer %142#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer47"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %154#2, %156 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %157 = buffer %143#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer48"} : <i32>
    %158 = buffer %154#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %158, %157 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %159 = buffer %144#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %154#0, %159 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %160:2 = fork [2] %falseResult_63 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %161:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %162 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %163 = constant %162 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %164 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %165 = constant %164 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %166 = muli %161#2, %161#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %167 = buffer %160#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer54"} : <i32>
    %168 = cmpi slt, %166, %167 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %169:2 = fork [2] %168 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %170 = addi %161#1, %165 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %171 = addi %161#0, %163 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %172 = select %169#1[%170, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer57"} : <i32>
    %174:2 = fork [2] %173 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %175 = buffer %171, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer56"} : <i32>
    %176 = select %169#0[%falseResult_67, %175] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer58"} : <i32>
    %178:2 = fork [2] %177 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %179 = cmpi sgt, %174#1, %178#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %180:4 = fork [4] %179 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %180#3, %178#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %181 = buffer %falseResult_61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer55"} : <>
    %trueResult_70, %falseResult_71 = cond_br %180#2, %181 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %180#1, %174#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %182 = buffer %160#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer53"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %180#0, %182 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %183 = mux %index_77 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %183, %0#1 : <i32>, <>
  }
}

