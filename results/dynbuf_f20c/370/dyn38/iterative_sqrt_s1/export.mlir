module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.027777777999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %27 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %26#4, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %28 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %26#3, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %26#2, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %29 = buffer %10#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %26#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %30 = buffer %13#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %26#0, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %31 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %33 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %34:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = buffer %falseResult_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %40 = muli %34#2, %34#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %41 = cmpi slt, %40, %32#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %43 = addi %34#1, %39 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %44 = addi %34#0, %37 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %45 = select %42#1[%43, %33] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %48 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %49 = select %42#0[%falseResult_11, %48] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %52 = cmpi sgt, %47#1, %51#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %53:4 = fork [4] %52 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %53#3, %51#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %54 = buffer %53#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %54, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %55 = buffer %32#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %53#1, %55 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %53#0, %47#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %56 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %58:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %59:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %62 = addi %58#1, %59#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %63 = shrsi %62, %61 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %65 = muli %64#1, %64#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %66 = cmpi eq, %65, %57#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %67:5 = fork [5] %66 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %68 = buffer %64#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %67#4, %68 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %67#3, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %67#2, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %69 = buffer %58#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %67#1, %69 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %70 = buffer %59#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %67#0, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %71:2 = fork [2] %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %72 = buffer %falseResult_29, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i32>
    %73:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %74 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %78 = constant %77 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %79 = muli %73#2, %73#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %80 = buffer %71#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %81 = cmpi slt, %79, %80 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %83 = buffer %73#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %84 = addi %83, %78 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %85 = buffer %73#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %86 = addi %85, %76 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %87 = select %82#1[%84, %72] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %90 = select %82#0[%falseResult_31, %86] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %92:2 = fork [2] %91 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %93 = cmpi sgt, %89#1, %92#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %94:4 = fork [4] %93 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %94#3, %92#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %94#2, %74 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %95 = buffer %71#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %94#1, %95 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %94#0, %89#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %96 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i32>
    %97:2 = fork [2] %96 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %98:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %99:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %100 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <>
    %101 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %102 = constant %101 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %103 = addi %98#1, %99#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %104 = shrsi %103, %102 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %105:3 = fork [3] %104 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %106 = muli %105#1, %105#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %107 = cmpi eq, %106, %97#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %108:5 = fork [5] %107 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %109 = buffer %105#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %108#4, %109 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %108#3, %100 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %108#2, %97#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %110 = buffer %98#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i32>
    %111 = buffer %108#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %111, %110 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %112 = buffer %99#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %108#0, %112 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %113 = buffer %falseResult_45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %115:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %116 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %117 = constant %116 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %118 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %119 = constant %118 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %120 = muli %115#2, %115#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %121 = cmpi slt, %120, %114#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %123 = addi %115#1, %119 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %124 = addi %115#0, %117 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %125 = select %122#1[%123, %falseResult_47] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %128 = buffer %124, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i32>
    %129 = select %122#0[%falseResult_49, %128] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %132 = cmpi sgt, %127#1, %131#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %133:4 = fork [4] %132 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %133#3, %131#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %134 = buffer %falseResult_43, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <>
    %135 = buffer %133#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %135, %134 {handshake.bb = 6 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %136 = buffer %114#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %133#1, %136 {handshake.bb = 6 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %133#0, %127#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %137 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer41"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %139:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %140:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %141 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %142 = constant %141 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %143 = addi %139#1, %140#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %144 = shrsi %143, %142 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %145:3 = fork [3] %144 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %146 = muli %145#1, %145#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %147 = cmpi eq, %146, %138#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %148:5 = fork [5] %147 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %149 = buffer %145#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %148#4, %149 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %148#3, %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %148#2, %138#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %150 = buffer %139#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer42"} : <i32>
    %151 = buffer %148#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %151, %150 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %152 = buffer %140#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %148#0, %152 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %153 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer47"} : <i32>
    %154:2 = fork [2] %153 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %155:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %156 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer46"} : <>
    %157 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %158 = constant %157 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %159 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %160 = constant %159 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %161 = muli %155#2, %155#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %162 = cmpi slt, %161, %154#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %163:2 = fork [2] %162 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %164 = addi %155#1, %160 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %165 = buffer %155#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer49"} : <i32>
    %166 = addi %165, %158 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %167 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer50"} : <i32>
    %168 = select %163#1[%167, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer51"} : <i32>
    %170:2 = fork [2] %169 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %171 = select %163#0[%falseResult_67, %166] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer52"} : <i32>
    %173:2 = fork [2] %172 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %174 = cmpi sgt, %170#1, %173#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %175:4 = fork [4] %174 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %175#3, %173#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %175#2, %156 {handshake.bb = 8 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %175#1, %170#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %176 = buffer %154#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %175#0, %176 {handshake.bb = 8 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %177 = mux %index_77 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68] {handshake.bb = 9 : ui32, handshake.name = "mux3"} : <i4>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_76, %index_77 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i4>
    sink %result_76 {handshake.name = "sink28"} : <>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %177, %0#1 : <i32>, <>
  }
}

