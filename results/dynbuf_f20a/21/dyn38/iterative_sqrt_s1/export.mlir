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
    %28 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %26#3, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %26#2, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %29 = buffer %10#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %26#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %30 = buffer %13#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %26#0, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %31 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %33 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %34:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %39 = muli %34#2, %34#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %40 = cmpi slt, %39, %32#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %42 = addi %34#1, %38 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %43 = buffer %34#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %44 = addi %43, %36 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %45 = select %41#1[%42, %33] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %47 = select %41#0[%falseResult_11, %44] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %49 = cmpi sgt, %46#1, %48#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %50:4 = fork [4] %49 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %50#3, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %51 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_16, %falseResult_17 = cond_br %50#2, %51 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %50#1, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %50#0, %46#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %52 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %54:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %55:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %58 = addi %54#1, %55#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %59 = shrsi %58, %57 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %61 = muli %60#1, %60#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %62 = cmpi eq, %61, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %63:5 = fork [5] %62 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %64 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %63#4, %64 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %65 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_24, %falseResult_25 = cond_br %63#3, %65 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %63#2, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %66 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %63#1, %66 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %67 = buffer %55#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %63#0, %67 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %68 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %70 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i32>
    %71:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %72 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <>
    %73 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %74 = constant %73 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %77 = muli %71#2, %71#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %78 = cmpi slt, %77, %69#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %80 = addi %71#1, %76 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %81 = buffer %71#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i32>
    %82 = addi %81, %74 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %83 = select %79#1[%80, %70] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %84:2 = fork [2] %83 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %85 = select %79#0[%falseResult_31, %82] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %86:2 = fork [2] %85 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %87 = cmpi sgt, %84#1, %86#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %88:4 = fork [4] %87 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %88#3, %86#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %88#2, %72 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %88#1, %69#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %88#0, %84#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %89 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %91:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %92:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %93 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %94 = constant %93 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %95 = addi %91#1, %92#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %96 = shrsi %95, %94 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %97:3 = fork [3] %96 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %98 = muli %97#1, %97#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %99 = cmpi eq, %98, %90#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %100:5 = fork [5] %99 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %101 = buffer %97#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %100#4, %101 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %102 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <>
    %trueResult_42, %falseResult_43 = cond_br %100#3, %102 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %100#2, %90#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %103 = buffer %91#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %100#1, %103 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %104 = buffer %92#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %100#0, %104 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %105 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %107:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %108 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %109 = constant %108 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %110 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %111 = constant %110 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %112 = muli %107#2, %107#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %113 = cmpi slt, %112, %106#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %115 = addi %107#1, %111 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %116 = buffer %107#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %117 = addi %116, %109 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %118 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i32>
    %119 = select %114#1[%115, %118] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %120:2 = fork [2] %119 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %121 = select %114#0[%falseResult_49, %117] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %122:2 = fork [2] %121 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %123 = cmpi sgt, %120#1, %122#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %124:4 = fork [4] %123 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %124#3, %122#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %125 = buffer %falseResult_43, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_52, %falseResult_53 = cond_br %124#2, %125 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %124#1, %106#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %124#0, %120#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %126 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer30"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %128:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %129:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %130 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %131 = constant %130 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %132 = addi %128#1, %129#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %133 = shrsi %132, %131 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %134:3 = fork [3] %133 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %135 = muli %134#1, %134#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %136 = cmpi eq, %135, %127#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %137:5 = fork [5] %136 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %138 = buffer %134#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer34"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %137#4, %138 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %139 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer33"} : <>
    %trueResult_60, %falseResult_61 = cond_br %137#3, %139 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %137#2, %127#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %140 = buffer %128#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %137#1, %140 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %141 = buffer %129#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %137#0, %141 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %142 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer35"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %144:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %145 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %146 = constant %145 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %147 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %148 = constant %147 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %149 = muli %144#2, %144#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %150 = cmpi slt, %149, %143#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %151:2 = fork [2] %150 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %152 = addi %144#1, %148 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %153 = buffer %144#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer37"} : <i32>
    %154 = addi %153, %146 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %155 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer36"} : <i32>
    %156 = select %151#1[%152, %155] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %157:2 = fork [2] %156 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %158 = select %151#0[%falseResult_67, %154] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %159:2 = fork [2] %158 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %160 = cmpi sgt, %157#1, %159#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %161:4 = fork [4] %160 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %161#3, %159#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %162 = buffer %falseResult_61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer38"} : <>
    %trueResult_70, %falseResult_71 = cond_br %161#2, %162 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %161#1, %143#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %161#0, %157#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %163 = buffer %falseResult_73, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer39"} : <i32>
    %164:2 = fork [2] %163 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %165:2 = fork [2] %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %166:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %167 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %168 = constant %167 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %169 = addi %165#1, %166#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %170 = shrsi %169, %168 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %171:3 = fork [3] %170 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %172 = muli %171#1, %171#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %173 = cmpi eq, %172, %164#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %174:5 = fork [5] %173 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %175 = buffer %171#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %174#4, %175 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %176 = buffer %falseResult_71, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer42"} : <>
    %trueResult_78, %falseResult_79 = cond_br %174#3, %176 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %174#2, %164#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %177 = buffer %165#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %174#1, %177 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %178 = buffer %166#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %174#0, %178 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %179 = buffer %falseResult_81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer44"} : <i32>
    %180:2 = fork [2] %179 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %181:4 = fork [4] %falseResult_77 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %182 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %183 = constant %182 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %184 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %185 = constant %184 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %186 = muli %181#2, %181#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %187 = cmpi slt, %186, %180#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %188:2 = fork [2] %187 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %189 = addi %181#1, %185 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %190 = addi %181#0, %183 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %191 = buffer %falseResult_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer45"} : <i32>
    %192 = select %188#1[%189, %191] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %193:2 = fork [2] %192 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %194 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer47"} : <i32>
    %195 = select %188#0[%falseResult_85, %194] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %196:2 = fork [2] %195 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %197 = cmpi sgt, %193#1, %196#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %198:4 = fork [4] %197 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %198#3, %196#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %199 = buffer %falseResult_79, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer46"} : <>
    %trueResult_88, %falseResult_89 = cond_br %198#2, %199 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %198#1, %180#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %198#0, %193#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %200 = buffer %falseResult_91, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer48"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %202:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %203:2 = fork [2] %falseResult_87 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %204 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %205 = constant %204 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %206 = addi %202#1, %203#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %207 = shrsi %206, %205 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %208:3 = fork [3] %207 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %209 = muli %208#1, %208#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %210 = cmpi eq, %209, %201#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %211:5 = fork [5] %210 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %212 = buffer %208#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer52"} : <i32>
    %trueResult_94, %falseResult_95 = cond_br %211#4, %212 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %213 = buffer %falseResult_89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer51"} : <>
    %trueResult_96, %falseResult_97 = cond_br %211#3, %213 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %211#2, %201#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %214 = buffer %202#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %211#1, %214 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %215 = buffer %203#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer50"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %211#0, %215 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %216 = buffer %falseResult_99, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer54"} : <i32>
    %217:2 = fork [2] %216 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %218 = buffer %falseResult_101, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer55"} : <i32>
    %219:4 = fork [4] %falseResult_95 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %220 = buffer %falseResult_97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer53"} : <>
    %221 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %222 = constant %221 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %223 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %224 = constant %223 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %225 = muli %219#2, %219#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %226 = cmpi slt, %225, %217#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %227:2 = fork [2] %226 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %228 = addi %219#1, %224 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %229 = buffer %219#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer56"} : <i32>
    %230 = addi %229, %222 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %231 = select %227#1[%228, %218] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %232:2 = fork [2] %231 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %233 = select %227#0[%falseResult_103, %230] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %234:2 = fork [2] %233 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %235 = cmpi sgt, %232#1, %234#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %236:4 = fork [4] %235 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %236#3, %234#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %236#2, %220 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %236#1, %217#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %236#0, %232#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %237 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer57"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %239:2 = fork [2] %falseResult_111 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %240:2 = fork [2] %falseResult_105 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %241 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %242 = constant %241 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %243 = addi %239#1, %240#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %244 = shrsi %243, %242 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %245:3 = fork [3] %244 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %246 = muli %245#1, %245#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %247 = cmpi eq, %246, %238#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %248:5 = fork [5] %247 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %249 = buffer %245#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %248#4, %249 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %250 = buffer %falseResult_107, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer60"} : <>
    %trueResult_114, %falseResult_115 = cond_br %248#3, %250 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %248#2, %238#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %251 = buffer %239#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer58"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %248#1, %251 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %252 = buffer %240#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer59"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %248#0, %252 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %253 = buffer %falseResult_117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer62"} : <i32>
    %254:2 = fork [2] %253 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %255:4 = fork [4] %falseResult_113 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %256 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %257 = constant %256 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %258 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %259 = constant %258 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %260 = muli %255#2, %255#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %261 = cmpi slt, %260, %254#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %262:2 = fork [2] %261 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %263 = addi %255#1, %259 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %264 = buffer %255#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer64"} : <i32>
    %265 = addi %264, %257 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %266 = buffer %falseResult_119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer63"} : <i32>
    %267 = select %262#1[%263, %266] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %268:2 = fork [2] %267 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %269 = select %262#0[%falseResult_121, %265] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %270:2 = fork [2] %269 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %271 = cmpi sgt, %268#1, %270#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %272:4 = fork [4] %271 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %272#3, %270#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %273 = buffer %falseResult_115, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer65"} : <>
    %trueResult_124, %falseResult_125 = cond_br %272#2, %273 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %272#1, %254#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %272#0, %268#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %274 = buffer %falseResult_127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer66"} : <i32>
    %275:2 = fork [2] %274 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %276:2 = fork [2] %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %277:2 = fork [2] %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %278 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %279 = constant %278 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %280 = addi %276#1, %277#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %281 = shrsi %280, %279 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %282:3 = fork [3] %281 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %283 = muli %282#1, %282#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %284 = cmpi eq, %283, %275#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %285:5 = fork [5] %284 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %286 = buffer %282#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer70"} : <i32>
    %trueResult_130, %falseResult_131 = cond_br %285#4, %286 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %287 = buffer %falseResult_125, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer69"} : <>
    %trueResult_132, %falseResult_133 = cond_br %285#3, %287 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_134, %falseResult_135 = cond_br %285#2, %275#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %288 = buffer %276#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %285#1, %288 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %289 = buffer %277#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %285#0, %289 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %290 = buffer %falseResult_135, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer72"} : <i32>
    %291:2 = fork [2] %290 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %292 = buffer %falseResult_137, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer71"} : <i32>
    %293:4 = fork [4] %falseResult_131 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %294 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %295 = constant %294 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %296 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %297 = constant %296 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %298 = muli %293#2, %293#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %299 = cmpi slt, %298, %291#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %300:2 = fork [2] %299 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %301 = addi %293#1, %297 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %302 = buffer %293#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer73"} : <i32>
    %303 = addi %302, %295 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %304 = select %300#1[%301, %292] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %305:2 = fork [2] %304 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %306 = select %300#0[%falseResult_139, %303] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %307:2 = fork [2] %306 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %308 = cmpi sgt, %305#1, %307#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %309:4 = fork [4] %308 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %309#3, %307#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %310 = buffer %falseResult_133, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer74"} : <>
    %trueResult_142, %falseResult_143 = cond_br %309#2, %310 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %309#1, %305#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %309#0, %291#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %311 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %311, %0#1 : <i32>, <>
  }
}

