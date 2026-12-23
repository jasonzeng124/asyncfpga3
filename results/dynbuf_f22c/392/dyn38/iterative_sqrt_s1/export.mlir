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
    %12 = mux %15#2 [%5#0, %falseResult_75] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_71]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %18 = addi %11#1, %9#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = shrsi %18, %17 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %20:3 = fork [3] %19 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %21 = muli %20#1, %20#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %22 = cmpi eq, %21, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %24 = buffer %20#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %23#4, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %25 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_6, %falseResult_7 = cond_br %23#3, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %23#2, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %26 = buffer %9#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %23#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %27 = buffer %11#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %23#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %28 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %30:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %35 = muli %30#2, %30#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %36 = cmpi slt, %35, %29#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %38 = addi %30#1, %34 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %39 = addi %30#0, %32 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %40 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %41 = select %37#1[%38, %40] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %43 = buffer %39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %44 = select %37#0[%falseResult_11, %43] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %46 = cmpi sgt, %42#1, %45#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %47#3, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %48 = buffer %falseResult_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_16, %falseResult_17 = cond_br %47#2, %48 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %47#1, %29#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %47#0, %42#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %49 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %52 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %55 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %58 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %61 = addi %54#1, %57#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %63 = shrsi %62, %60 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %65 = muli %64#1, %64#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %66 = cmpi eq, %65, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %67:5 = fork [5] %66 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %68 = buffer %64#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %67#4, %68 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %69 = buffer %67#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %69, %58 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %67#2, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %70 = buffer %54#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %67#1, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %71 = buffer %57#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %67#0, %71 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %72 = buffer %falseResult_27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %74:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %78 = constant %77 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %79 = muli %74#2, %74#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %80 = cmpi slt, %79, %73#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %82 = addi %74#1, %78 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %83 = addi %74#0, %76 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %84 = buffer %falseResult_29, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i32>
    %85 = select %81#1[%82, %84] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %86:2 = fork [2] %85 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %87 = buffer %83, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %88 = select %81#0[%falseResult_31, %87] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %89:2 = fork [2] %88 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %90 = cmpi sgt, %86#1, %89#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %91:4 = fork [4] %90 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %91#3, %89#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %91#2, %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %91#1, %73#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %91#0, %86#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %92 = buffer %falseResult_37, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %94:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %95:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %96 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <>
    %97 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %98 = constant %97 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %99 = addi %94#1, %95#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %100 = shrsi %99, %98 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %102 = muli %101#1, %101#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %103 = cmpi eq, %102, %93#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %104:5 = fork [5] %103 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %105 = buffer %101#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %104#4, %105 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %104#3, %96 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %104#2, %93#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %106 = buffer %94#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %104#1, %106 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %107 = buffer %95#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %104#0, %107 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %108 = buffer %falseResult_45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %110 = buffer %falseResult_47, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %111:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %112 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %113 = constant %112 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %114 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %115 = constant %114 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %116 = muli %111#2, %111#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %117 = cmpi slt, %116, %109#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %119 = addi %111#1, %115 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %120 = buffer %111#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %121 = addi %120, %113 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %122 = select %118#1[%119, %110] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %123:2 = fork [2] %122 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %124 = select %118#0[%falseResult_49, %121] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %125:2 = fork [2] %124 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %126 = cmpi sgt, %123#1, %125#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %127:4 = fork [4] %126 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %127#3, %125#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %128 = buffer %falseResult_43, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <>
    %trueResult_52, %falseResult_53 = cond_br %127#2, %128 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %127#1, %109#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %127#0, %123#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %129 = buffer %falseResult_55, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer33"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %131:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %132:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %133 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %134 = constant %133 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %135 = addi %131#1, %132#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %136 = shrsi %135, %134 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %137:3 = fork [3] %136 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %138 = muli %137#1, %137#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %139 = cmpi eq, %138, %130#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %140:5 = fork [5] %139 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %141 = buffer %137#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %140#4, %141 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %142 = buffer %falseResult_53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer36"} : <>
    %trueResult_60, %falseResult_61 = cond_br %140#3, %142 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %140#2, %130#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %143 = buffer %131#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer34"} : <i32>
    %144 = buffer %140#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %144, %143 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %145 = buffer %132#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %140#0, %145 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %146 = buffer %falseResult_63, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer41"} : <i32>
    %147:2 = fork [2] %146 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %148:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %149 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer39"} : <>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer40"} : <>
    %151 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %152 = constant %151 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %153 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %154 = constant %153 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %155 = muli %148#2, %148#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %156 = cmpi slt, %155, %147#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %158 = addi %148#1, %154 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %159 = addi %148#0, %152 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %160 = select %157#1[%158, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %161:2 = fork [2] %160 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %162 = buffer %159, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer42"} : <i32>
    %163 = select %157#0[%falseResult_67, %162] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %164:2 = fork [2] %163 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %165 = cmpi sgt, %161#1, %164#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %166:4 = fork [4] %165 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %166#3, %164#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %166#2, %150 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %166#1, %161#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %166#0, %147#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %167 = mux %index_77 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %167, %0#1 : <i32>, <>
  }
}

