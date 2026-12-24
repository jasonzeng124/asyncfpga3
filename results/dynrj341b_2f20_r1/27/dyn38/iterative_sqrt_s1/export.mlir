module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 6 : ui32, 7 : ui32, 8 : ui32, 9 : ui32, 10 : ui32, 11 : ui32, 12 : ui32, 13 : ui32, 14 : ui32, 15 : ui32, 16 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %8 = mux %20#0 [%5#1, %falseResult_141] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %12 = mux %20#1 [%7, %falseResult_145] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %16 = mux %20#2 [%5#0, %falseResult_147] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_143]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %23 = addi %15#1, %11#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %24 = shrsi %23, %22 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %25:3 = fork [3] %24 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %26 = muli %25#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %27 = cmpi eq, %26, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %29:5 = fork [5] %28 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %29#4, %25#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %30 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_6, %falseResult_7 = cond_br %29#3, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %29#2, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %29#1, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %29#0, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %31:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %32 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %33:4 = fork [4] %32 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %38 = muli %33#2, %33#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %39 = cmpi slt, %38, %31#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %41 = addi %33#1, %37 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %42 = addi %33#0, %35 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %43 = select %40#1[%41, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %46 = select %40#0[%falseResult_11, %42] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %49 = cmpi sgt, %45#1, %48#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i1>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %51#3, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %51#2, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %51#1, %31#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %51#0, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %52 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %54:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %55:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %58 = addi %54#1, %55#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %60 = shrsi %59, %57 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %61:3 = fork [3] %60 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %62 = muli %61#1, %61#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %63 = cmpi eq, %62, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %64:5 = fork [5] %63 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %64#4, %61#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %64#3, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %64#2, %53#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %64#1, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %64#0, %55#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %65 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %67 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i32>
    %68:4 = fork [4] %67 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %69 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %70 = constant %69 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %71 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %72 = constant %71 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %73 = muli %68#2, %68#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %74 = cmpi slt, %73, %66#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %76 = addi %68#1, %72 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %77 = addi %68#0, %70 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %78 = select %75#1[%76, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %81 = select %75#0[%falseResult_31, %77] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %84 = cmpi sgt, %80#1, %83#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %85:4 = fork [4] %84 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %85#3, %83#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %85#2, %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %85#1, %66#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %85#0, %80#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %86 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %88 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %90 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %92 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %93 = constant %92 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %94 = addi %89#1, %91#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %95 = shrsi %94, %93 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %96:3 = fork [3] %95 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %97 = muli %96#1, %96#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %98 = cmpi eq, %97, %87#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i1>
    %100:5 = fork [5] %99 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %100#4, %96#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %100#3, %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %100#2, %87#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %100#1, %89#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %100#0, %91#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %101:2 = fork [2] %falseResult_45 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %102 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %103:4 = fork [4] %102 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %104 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %105 = constant %104 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %106 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %107 = constant %106 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %108 = muli %103#2, %103#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %109 = cmpi slt, %108, %101#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %111 = addi %103#1, %107 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %112 = addi %103#0, %105 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %113 = select %110#1[%111, %falseResult_47] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %116 = select %110#0[%falseResult_49, %112] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %119 = cmpi sgt, %115#1, %118#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i1>
    %121:4 = fork [4] %120 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %121#3, %118#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %121#2, %falseResult_43 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %121#1, %101#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %121#0, %115#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %122:2 = fork [2] %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %123:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %124:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %125 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %126 = constant %125 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %127 = addi %123#1, %124#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %128 = shrsi %127, %126 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %129:3 = fork [3] %128 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %130 = muli %129#1, %129#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %131 = cmpi eq, %130, %122#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer27"} : <i1>
    %133:5 = fork [5] %132 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %134 = buffer %129#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %133#4, %134 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %133#3, %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %133#2, %122#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %133#1, %123#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %133#0, %124#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %135 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer28"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %137 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer29"} : <i32>
    %138:4 = fork [4] %137 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %139 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %140 = constant %139 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %141 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %142 = constant %141 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %143 = muli %138#2, %138#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %144 = cmpi slt, %143, %136#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %145:2 = fork [2] %144 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %146 = addi %138#1, %142 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %147 = addi %138#0, %140 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %148 = select %145#1[%146, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer30"} : <i32>
    %150:2 = fork [2] %149 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %151 = select %145#0[%falseResult_67, %147] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer31"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %154 = cmpi sgt, %150#1, %153#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer32"} : <i1>
    %156:4 = fork [4] %155 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %156#3, %153#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %156#2, %falseResult_61 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %156#1, %136#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %156#0, %150#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %157 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer33"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %159:2 = fork [2] %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %160:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %161 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %162 = constant %161 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %163 = addi %159#1, %160#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %164 = shrsi %163, %162 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %165:3 = fork [3] %164 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %166 = muli %165#1, %165#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %167 = cmpi eq, %166, %158#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer35"} : <i1>
    %169:5 = fork [5] %168 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %170 = buffer %165#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer34"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %169#4, %170 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %169#3, %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %169#2, %158#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %169#1, %159#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %169#0, %160#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %171:2 = fork [2] %falseResult_81 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %172 = buffer %falseResult_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer36"} : <i32>
    %173:4 = fork [4] %172 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %174 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %175 = constant %174 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %176 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %177 = constant %176 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %178 = muli %173#2, %173#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %179 = cmpi slt, %178, %171#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %180:2 = fork [2] %179 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %181 = addi %173#1, %177 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %182 = addi %173#0, %175 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %183 = select %180#1[%181, %falseResult_83] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer37"} : <i32>
    %185:2 = fork [2] %184 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %186 = select %180#0[%falseResult_85, %182] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer38"} : <i32>
    %188:2 = fork [2] %187 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %189 = cmpi sgt, %185#1, %188#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer39"} : <i1>
    %191:4 = fork [4] %190 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %191#3, %188#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %191#2, %falseResult_79 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %191#1, %171#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %191#0, %185#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %192 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer40"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer41"} : <i32>
    %194:2 = fork [2] %193 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %195:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %196:2 = fork [2] %falseResult_87 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %197 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %198 = constant %197 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %199 = addi %195#1, %196#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %200 = shrsi %199, %198 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %201:3 = fork [3] %200 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %202 = muli %201#1, %201#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %203 = cmpi eq, %202, %194#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer43"} : <i1>
    %205:5 = fork [5] %204 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %206 = buffer %201#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer42"} : <i32>
    %trueResult_94, %falseResult_95 = cond_br %205#4, %206 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %205#3, %falseResult_89 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %205#2, %194#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %205#1, %195#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %205#0, %196#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %207:2 = fork [2] %falseResult_99 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %208 = buffer %falseResult_95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer44"} : <i32>
    %209:4 = fork [4] %208 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %210 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %211 = constant %210 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %212 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %213 = constant %212 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %214 = muli %209#2, %209#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %215 = cmpi slt, %214, %207#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %216:2 = fork [2] %215 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %217 = addi %209#1, %213 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %218 = addi %209#0, %211 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %219 = select %216#1[%217, %falseResult_101] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer45"} : <i32>
    %221:2 = fork [2] %220 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %222 = select %216#0[%falseResult_103, %218] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer46"} : <i32>
    %224:2 = fork [2] %223 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %225 = cmpi sgt, %221#1, %224#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %226:4 = fork [4] %225 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %226#3, %224#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %226#2, %falseResult_97 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %226#1, %207#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %226#0, %221#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %227 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer47"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %229 = buffer %falseResult_111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer48"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %231 = buffer %falseResult_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer49"} : <i32>
    %232:2 = fork [2] %231 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %233 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %234 = constant %233 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %235 = addi %230#1, %232#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %236 = shrsi %235, %234 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %237:3 = fork [3] %236 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %238 = muli %237#1, %237#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %239 = cmpi eq, %238, %228#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %240:5 = fork [5] %239 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %trueResult_112, %falseResult_113 = cond_br %240#4, %237#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %trueResult_114, %falseResult_115 = cond_br %240#3, %falseResult_107 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %240#2, %228#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %240#1, %230#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %240#0, %232#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %241:2 = fork [2] %falseResult_117 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %242 = buffer %falseResult_113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer51"} : <i32>
    %243:4 = fork [4] %242 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %244 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %245 = constant %244 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %246 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %247 = constant %246 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %248 = muli %243#2, %243#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %249 = buffer %241#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer50"} : <i32>
    %250 = cmpi slt, %248, %249 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %251:2 = fork [2] %250 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %252 = addi %243#1, %247 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %253 = addi %243#0, %245 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %254 = select %251#1[%252, %falseResult_119] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer52"} : <i32>
    %256:2 = fork [2] %255 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %257 = select %251#0[%falseResult_121, %253] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer53"} : <i32>
    %259:2 = fork [2] %258 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %260 = cmpi sgt, %256#1, %259#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer54"} : <i1>
    %262:4 = fork [4] %261 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %262#3, %259#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %262#2, %falseResult_115 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %262#1, %241#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %262#0, %256#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %263:2 = fork [2] %falseResult_127 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %264:2 = fork [2] %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %265:2 = fork [2] %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %266 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %267 = constant %266 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %268 = addi %264#1, %265#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %269 = shrsi %268, %267 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %270:3 = fork [3] %269 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %271 = muli %270#1, %270#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %272 = buffer %263#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer55"} : <i32>
    %273 = cmpi eq, %271, %272 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %274:5 = fork [5] %273 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %275 = buffer %270#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer56"} : <i32>
    %trueResult_130, %falseResult_131 = cond_br %274#4, %275 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %274#3, %falseResult_125 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_134, %falseResult_135 = cond_br %274#2, %263#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %274#1, %264#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %274#0, %265#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %276 = buffer %falseResult_135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer57"} : <i32>
    %277:2 = fork [2] %276 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %278 = buffer %falseResult_131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer58"} : <i32>
    %279:4 = fork [4] %278 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %280 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %281 = constant %280 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %282 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %283 = constant %282 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %284 = muli %279#2, %279#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %285 = cmpi slt, %284, %277#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %286:2 = fork [2] %285 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %287 = addi %279#1, %283 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %288 = addi %279#0, %281 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %289 = select %286#1[%287, %falseResult_137] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer59"} : <i32>
    %291:2 = fork [2] %290 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %292 = select %286#0[%falseResult_139, %288] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer60"} : <i32>
    %294:2 = fork [2] %293 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %295 = cmpi sgt, %291#1, %294#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %296:4 = fork [4] %295 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %296#3, %294#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_142, %falseResult_143 = cond_br %296#2, %falseResult_133 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %296#1, %291#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %296#0, %277#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %297 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %297, %0#1 : <i32>, <>
  }
}

