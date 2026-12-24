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
    %8 = mux %14#0 [%5#1, %falseResult_141] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %10 = mux %14#1 [%7, %falseResult_145] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %12 = mux %14#2 [%5#0, %falseResult_147] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_143]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %17 = addi %11#1, %9#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %20 = shrsi %19, %16 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %21:3 = fork [3] %20 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %22 = muli %21#1, %21#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %23 = cmpi eq, %22, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %24:5 = fork [5] %23 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %24#4, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %24#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %24#2, %13#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %24#1, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %24#0, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %25:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %26:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %31 = muli %26#2, %26#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %32 = cmpi slt, %31, %25#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %34 = addi %26#1, %30 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %35 = addi %26#0, %28 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %36 = select %33#1[%34, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %38 = select %33#0[%falseResult_11, %35] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %40 = cmpi sgt, %37#1, %39#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %41:4 = fork [4] %40 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %41#3, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %41#2, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %41#1, %25#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %41#0, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %42:2 = fork [2] %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %43:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %44:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %47 = addi %43#1, %44#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %50 = shrsi %49, %46 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %51:3 = fork [3] %50 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %52 = muli %51#1, %51#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %53 = cmpi eq, %52, %42#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %54:5 = fork [5] %53 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %54#4, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %54#3, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %54#2, %42#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %54#1, %43#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %54#0, %44#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %55:2 = fork [2] %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %56:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %57 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %58 = constant %57 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %59 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %61 = muli %56#2, %56#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %62 = cmpi slt, %61, %55#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %64 = addi %56#1, %60 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %65 = addi %56#0, %58 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %66 = select %63#1[%64, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %67:2 = fork [2] %66 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %68 = select %63#0[%falseResult_31, %65] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %69:2 = fork [2] %68 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %70 = cmpi sgt, %67#1, %69#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %71:4 = fork [4] %70 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %71#3, %69#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %71#2, %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %71#1, %55#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %71#0, %67#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %72 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer7"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer8"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %75 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer9"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer10"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %78 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer4"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer5"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %81 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer6"} : <>
    %82 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %83 = constant %82 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %84 = addi %77#1, %80#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %85 = shrsi %84, %83 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer11"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i32>
    %88:3 = fork [3] %87 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %89 = muli %88#1, %88#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %90 = cmpi eq, %89, %74#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %91:5 = fork [5] %90 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %91#4, %88#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %91#3, %81 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %91#2, %74#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %91#1, %77#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %91#0, %80#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %92:2 = fork [2] %falseResult_45 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %93:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %94 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %95 = constant %94 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %96 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %97 = constant %96 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %98 = muli %93#2, %93#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %99 = cmpi slt, %98, %92#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %101 = addi %93#1, %97 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %102 = addi %93#0, %95 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %103 = select %100#1[%101, %falseResult_47] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %104:2 = fork [2] %103 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %105 = select %100#0[%falseResult_49, %102] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %106:2 = fork [2] %105 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %107 = cmpi sgt, %104#1, %106#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %108:4 = fork [4] %107 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %108#3, %106#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %108#2, %falseResult_43 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %108#1, %92#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %108#0, %104#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %109:2 = fork [2] %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %110:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %111:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %112 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %113 = constant %112 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %114 = addi %110#1, %111#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %115 = shrsi %114, %113 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer13"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer14"} : <i32>
    %118:3 = fork [3] %117 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %119 = muli %118#1, %118#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer15"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer16"} : <i32>
    %122 = cmpi eq, %121, %109#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %123:5 = fork [5] %122 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %123#4, %118#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %123#3, %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %123#2, %109#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %123#1, %110#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %123#0, %111#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %124:2 = fork [2] %falseResult_63 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %125:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %126 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %127 = constant %126 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %128 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %129 = constant %128 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %130 = muli %125#2, %125#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %131 = cmpi slt, %130, %124#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %133 = addi %125#1, %129 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %134 = addi %125#0, %127 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %135 = select %132#1[%133, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %136:2 = fork [2] %135 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %137 = select %132#0[%falseResult_67, %134] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %138:2 = fork [2] %137 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %139 = cmpi sgt, %136#1, %138#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %140:4 = fork [4] %139 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %140#3, %138#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %140#2, %falseResult_61 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %140#1, %124#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %140#0, %136#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %141:2 = fork [2] %falseResult_73 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %142:2 = fork [2] %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %143:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %144 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %145 = constant %144 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %146 = addi %142#1, %143#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer17"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer18"} : <i32>
    %149 = shrsi %148, %145 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %150:3 = fork [3] %149 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %151 = muli %150#1, %150#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %152 = cmpi eq, %151, %141#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %153:5 = fork [5] %152 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %153#4, %150#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %153#3, %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %153#2, %141#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %153#1, %142#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %153#0, %143#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %154:2 = fork [2] %falseResult_81 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %155:4 = fork [4] %falseResult_77 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %156 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %157 = constant %156 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %158 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %159 = constant %158 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %160 = muli %155#2, %155#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %161 = cmpi slt, %160, %154#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %162:2 = fork [2] %161 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %163 = addi %155#1, %159 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %164 = addi %155#0, %157 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %165 = select %162#1[%163, %falseResult_83] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %166:2 = fork [2] %165 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %167 = select %162#0[%falseResult_85, %164] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %168:2 = fork [2] %167 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %169 = cmpi sgt, %166#1, %168#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %170:4 = fork [4] %169 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %170#3, %168#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %170#2, %falseResult_79 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %170#1, %154#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %170#0, %166#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %171 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer19"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer20"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer21"} : <i32>
    %174:2 = fork [2] %173 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %175:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %176:2 = fork [2] %falseResult_87 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %177 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %178 = constant %177 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %179 = addi %175#1, %176#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer22"} : <i32>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer23"} : <i32>
    %182 = shrsi %181, %178 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %183:3 = fork [3] %182 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %184 = muli %183#1, %183#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %185 = cmpi eq, %184, %174#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %186:5 = fork [5] %185 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %trueResult_94, %falseResult_95 = cond_br %186#4, %183#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %186#3, %falseResult_89 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %187 = buffer %186#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer24"} : <i1>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_98, %falseResult_99 = cond_br %188, %174#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %186#1, %175#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %186#0, %176#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %189:2 = fork [2] %falseResult_99 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %190:4 = fork [4] %falseResult_95 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %191 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %192 = constant %191 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %193 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %194 = constant %193 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %195 = muli %190#2, %190#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %196 = cmpi slt, %195, %189#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %197:2 = fork [2] %196 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %198 = addi %190#1, %194 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %199 = addi %190#0, %192 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %200 = select %197#1[%198, %falseResult_101] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer26"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer27"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %204 = select %197#0[%falseResult_103, %199] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer28"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer29"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %208 = cmpi sgt, %203#1, %207#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %209:4 = fork [4] %208 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %209#3, %207#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %209#2, %falseResult_97 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %209#1, %189#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %209#0, %203#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %210 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer30"} : <i32>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer31"} : <i32>
    %212:2 = fork [2] %211 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %213:2 = fork [2] %falseResult_111 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %214:2 = fork [2] %falseResult_105 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %215 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %216 = constant %215 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %217 = addi %213#1, %214#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer34"} : <i32>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer35"} : <i32>
    %220 = shrsi %219, %216 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %221:3 = fork [3] %220 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %222 = muli %221#1, %221#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %223 = cmpi eq, %222, %212#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %224:5 = fork [5] %223 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %trueResult_112, %falseResult_113 = cond_br %224#4, %221#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %225 = buffer %falseResult_107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer32"} : <>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer33"} : <>
    %trueResult_114, %falseResult_115 = cond_br %224#3, %226 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %224#2, %212#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %224#1, %213#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %224#0, %214#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %227:2 = fork [2] %falseResult_117 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %228:4 = fork [4] %falseResult_113 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %229 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %230 = constant %229 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %231 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %232 = constant %231 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %233 = muli %228#2, %228#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %234 = cmpi slt, %233, %227#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %235:2 = fork [2] %234 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %236 = addi %228#1, %232 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %237 = addi %228#0, %230 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %238 = select %235#1[%236, %falseResult_119] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %239:2 = fork [2] %238 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %240 = select %235#0[%falseResult_121, %237] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %241:2 = fork [2] %240 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %242 = cmpi sgt, %239#1, %241#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer36"} : <i1>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer37"} : <i1>
    %245:4 = fork [4] %244 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %245#3, %241#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %245#2, %falseResult_115 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %245#1, %227#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %245#0, %239#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %246:2 = fork [2] %falseResult_127 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %247:2 = fork [2] %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %248:2 = fork [2] %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %249 = buffer %falseResult_125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer38"} : <>
    %250 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %251 = constant %250 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %252 = addi %247#1, %248#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer39"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer40"} : <i32>
    %255 = shrsi %254, %251 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %256:3 = fork [3] %255 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %257 = muli %256#1, %256#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %258 = cmpi eq, %257, %246#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer41"} : <i1>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer42"} : <i1>
    %261:5 = fork [5] %260 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %trueResult_130, %falseResult_131 = cond_br %261#4, %256#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %261#3, %249 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_134, %falseResult_135 = cond_br %261#2, %246#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %261#1, %247#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %261#0, %248#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %262:2 = fork [2] %falseResult_135 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %263:4 = fork [4] %falseResult_131 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %264 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %265 = constant %264 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %266 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %267 = constant %266 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %268 = muli %263#2, %263#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %269 = cmpi slt, %268, %262#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %270:2 = fork [2] %269 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %271 = addi %263#1, %267 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %272 = addi %263#0, %265 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %273 = select %270#1[%271, %falseResult_137] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %274:2 = fork [2] %273 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %275 = select %270#0[%falseResult_139, %272] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %276:2 = fork [2] %275 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %277 = cmpi sgt, %274#1, %276#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer43"} : <i1>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer44"} : <i1>
    %280:4 = fork [4] %279 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %280#3, %276#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_142, %falseResult_143 = cond_br %280#2, %falseResult_133 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %280#1, %274#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %280#0, %262#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %281 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %281, %0#1 : <i32>, <>
  }
}

