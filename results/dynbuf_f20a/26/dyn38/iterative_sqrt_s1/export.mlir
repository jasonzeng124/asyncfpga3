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
    %27 = buffer %23#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %26#4, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %28 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_6, %falseResult_7 = cond_br %26#3, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %29 = buffer %17#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %30 = buffer %26#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %30, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %31 = buffer %10#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %26#1, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %32 = buffer %13#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %33 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %33, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %34:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = buffer %falseResult_7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %41 = muli %35#2, %35#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %42 = cmpi slt, %41, %34#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %44 = addi %35#1, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %45 = buffer %35#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %46 = addi %45, %38 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %47 = select %43#1[%44, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %49 = select %43#0[%falseResult_11, %46] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %51 = cmpi sgt, %48#1, %50#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %52:4 = fork [4] %51 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %52#3, %50#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %52#2, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %53 = buffer %34#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %52#1, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %52#0, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %54 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %56:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %57:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %58 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %61 = addi %56#1, %57#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %62 = shrsi %61, %60 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %63:3 = fork [3] %62 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %64 = muli %63#1, %63#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %65 = cmpi eq, %64, %55#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %66:5 = fork [5] %65 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %67 = buffer %63#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %66#4, %67 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %68 = buffer %66#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %68, %58 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %66#2, %55#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %69 = buffer %56#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %66#1, %69 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %70 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %66#0, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %71:2 = fork [2] %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %72:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %73 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %74 = constant %73 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %77 = muli %72#2, %72#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %78 = buffer %71#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i32>
    %79 = cmpi slt, %77, %78 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %81 = addi %72#1, %76 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %82 = addi %72#0, %74 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %83 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i32>
    %84 = select %80#1[%81, %83] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %85:2 = fork [2] %84 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %86 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %87 = select %80#0[%falseResult_31, %86] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %88:2 = fork [2] %87 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %89 = cmpi sgt, %85#1, %88#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %90:4 = fork [4] %89 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %90#3, %88#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %90#2, %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %91 = buffer %71#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %90#1, %91 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %90#0, %85#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %92:2 = fork [2] %falseResult_37 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %93:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %94:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %95 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %96 = constant %95 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %97 = addi %93#1, %94#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %98 = shrsi %97, %96 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %99:3 = fork [3] %98 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %100 = muli %99#1, %99#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %101 = buffer %92#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %102 = cmpi eq, %100, %101 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %103:5 = fork [5] %102 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %104 = buffer %99#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %103#4, %104 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %105 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <>
    %trueResult_42, %falseResult_43 = cond_br %103#3, %105 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %106 = buffer %92#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %103#2, %106 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %107 = buffer %93#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %103#1, %107 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %108 = buffer %94#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %103#0, %108 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %109:2 = fork [2] %falseResult_45 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %110 = buffer %falseResult_47, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %111:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %112 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %113 = constant %112 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %114 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %115 = constant %114 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %116 = muli %111#2, %111#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %117 = buffer %109#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %118 = cmpi slt, %116, %117 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %119:2 = fork [2] %118 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %120 = addi %111#1, %115 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %121 = buffer %111#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %122 = addi %121, %113 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %123 = select %119#1[%120, %110] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %124:2 = fork [2] %123 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %125 = select %119#0[%falseResult_49, %122] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %126:2 = fork [2] %125 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %127 = cmpi sgt, %124#1, %126#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %128:4 = fork [4] %127 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %128#3, %126#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %129 = buffer %falseResult_43, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <>
    %trueResult_52, %falseResult_53 = cond_br %128#2, %129 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %130 = buffer %109#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %128#1, %130 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %128#0, %124#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %131 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer36"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %133:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %134:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %135 = buffer %falseResult_53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer35"} : <>
    %136 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %137 = constant %136 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %138 = buffer %133#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer39"} : <i32>
    %139 = buffer %134#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer41"} : <i32>
    %140 = addi %138, %139 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %141 = shrsi %140, %137 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %142:3 = fork [3] %141 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %143 = muli %142#1, %142#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %144 = cmpi eq, %143, %132#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer43"} : <i1>
    %146:5 = fork [5] %145 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %147 = buffer %142#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer42"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %146#4, %147 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %148 = buffer %146#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %148, %135 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %149 = buffer %132#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %146#2, %149 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %150 = buffer %133#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer38"} : <i32>
    %151 = buffer %146#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %151, %150 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %152 = buffer %134#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %146#0, %152 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %153:2 = fork [2] %falseResult_63 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %154:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %155 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %156 = constant %155 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %157 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %158 = constant %157 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %159 = muli %154#2, %154#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %160 = buffer %153#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer47"} : <i32>
    %161 = cmpi slt, %159, %160 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %162:2 = fork [2] %161 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %163 = addi %154#1, %158 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %164 = buffer %154#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer48"} : <i32>
    %165 = addi %164, %156 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %166 = select %162#1[%163, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %167:2 = fork [2] %166 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %168 = select %162#0[%falseResult_67, %165] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %169:2 = fork [2] %168 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %170 = cmpi sgt, %167#1, %169#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %171:4 = fork [4] %170 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %171#3, %169#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %172 = buffer %171#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %172, %falseResult_61 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %173 = buffer %153#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %171#1, %173 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %171#0, %167#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %174 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer50"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %176:2 = fork [2] %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %177:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %178 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %179 = constant %178 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %180 = addi %176#1, %177#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %181 = shrsi %180, %179 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %182:3 = fork [3] %181 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %183 = muli %182#1, %182#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %184 = cmpi eq, %183, %175#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %185:5 = fork [5] %184 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %186 = buffer %182#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer54"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %185#4, %186 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %185#3, %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %187 = buffer %175#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer51"} : <i32>
    %188 = buffer %185#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer56"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %188, %187 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %189 = buffer %176#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer52"} : <i32>
    %190 = buffer %185#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer55"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %190, %189 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %191 = buffer %177#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer53"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %185#0, %191 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %192:2 = fork [2] %falseResult_81 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %193:4 = fork [4] %falseResult_77 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %194 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %195 = constant %194 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %196 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %197 = constant %196 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %198 = muli %193#2, %193#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %199 = cmpi slt, %198, %192#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %200:2 = fork [2] %199 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %201 = addi %193#1, %197 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %202 = addi %193#0, %195 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %203 = select %200#1[%201, %falseResult_83] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %204 = buffer %203, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i32>
    %205:2 = fork [2] %204 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %206 = buffer %200#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i1>
    %207 = buffer %202, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <i32>
    %208 = select %206[%falseResult_85, %207] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %209:2 = fork [2] %208 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %210 = cmpi sgt, %205#1, %209#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %211:4 = fork [4] %210 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %211#3, %209#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %212 = buffer %falseResult_79, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <>
    %213 = buffer %211#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i1>
    %trueResult_88, %falseResult_89 = cond_br %213, %212 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %211#1, %192#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %211#0, %205#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %214 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer62"} : <i32>
    %215:2 = fork [2] %214 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %216:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %217:2 = fork [2] %falseResult_87 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %218 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %219 = constant %218 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %220 = addi %216#1, %217#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %221 = shrsi %220, %219 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %222:3 = fork [3] %221 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %223 = muli %222#1, %222#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %224 = cmpi eq, %223, %215#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %225:5 = fork [5] %224 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %226 = buffer %222#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_94, %falseResult_95 = cond_br %225#4, %226 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %225#3, %falseResult_89 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %225#2, %215#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %227 = buffer %216#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer63"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %225#1, %227 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %228 = buffer %217#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %225#0, %228 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %229 = buffer %falseResult_99, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer66"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %231:4 = fork [4] %falseResult_95 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %232 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %233 = constant %232 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %234 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %235 = constant %234 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %236 = muli %231#2, %231#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %237 = cmpi slt, %236, %230#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %239 = addi %231#1, %235 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %240 = addi %231#0, %233 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %241 = buffer %falseResult_101, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer67"} : <i32>
    %242 = select %238#1[%239, %241] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %243:2 = fork [2] %242 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %244 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer69"} : <i32>
    %245 = select %238#0[%falseResult_103, %244] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %246:2 = fork [2] %245 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %247 = cmpi sgt, %243#1, %246#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %248:4 = fork [4] %247 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %248#3, %246#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %249 = buffer %falseResult_97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer68"} : <>
    %250 = buffer %248#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer70"} : <i1>
    %trueResult_106, %falseResult_107 = cond_br %250, %249 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %248#1, %230#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %248#0, %243#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %251:2 = fork [2] %falseResult_109 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %252:2 = fork [2] %falseResult_111 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %253:2 = fork [2] %falseResult_105 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %254 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %255 = constant %254 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %256 = addi %252#1, %253#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %257 = shrsi %256, %255 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %258:3 = fork [3] %257 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %259 = muli %258#1, %258#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %260 = buffer %251#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer72"} : <i32>
    %261 = cmpi eq, %259, %260 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %262:5 = fork [5] %261 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %263 = buffer %258#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer75"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %262#4, %263 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %trueResult_114, %falseResult_115 = cond_br %262#3, %falseResult_107 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %264 = buffer %251#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer71"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %262#2, %264 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %265 = buffer %252#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer73"} : <i32>
    %266 = buffer %262#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer76"} : <i1>
    %trueResult_118, %falseResult_119 = cond_br %266, %265 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %267 = buffer %253#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer74"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %262#0, %267 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %268 = buffer %falseResult_117, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer77"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %270 = buffer %falseResult_113, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer79"} : <i32>
    %271:4 = fork [4] %270 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %272 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %273 = constant %272 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %274 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %275 = constant %274 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %276 = muli %271#2, %271#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %277 = cmpi slt, %276, %269#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %278:2 = fork [2] %277 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %279 = addi %271#1, %275 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %280 = buffer %271#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer80"} : <i32>
    %281 = addi %280, %273 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %282 = select %278#1[%279, %falseResult_119] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %283:2 = fork [2] %282 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %284 = select %278#0[%falseResult_121, %281] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %285:2 = fork [2] %284 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %286 = cmpi sgt, %283#1, %285#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %287:4 = fork [4] %286 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %287#3, %285#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %288 = buffer %falseResult_115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer81"} : <>
    %289 = buffer %287#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_124, %falseResult_125 = cond_br %289, %288 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %290 = buffer %269#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer78"} : <i32>
    %291 = buffer %287#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer82"} : <i1>
    %trueResult_126, %falseResult_127 = cond_br %291, %290 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %287#0, %283#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %292:2 = fork [2] %falseResult_127 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %293:2 = fork [2] %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %294:2 = fork [2] %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %295 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %296 = constant %295 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %297 = addi %293#1, %294#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %298 = shrsi %297, %296 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %299:3 = fork [3] %298 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %300 = muli %299#1, %299#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %301 = cmpi eq, %300, %292#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %302:5 = fork [5] %301 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %303 = buffer %299#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer86"} : <i32>
    %trueResult_130, %falseResult_131 = cond_br %302#4, %303 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %302#3, %falseResult_125 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_134, %falseResult_135 = cond_br %302#2, %292#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %304 = buffer %293#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer84"} : <i32>
    %305 = buffer %302#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer87"} : <i1>
    %trueResult_136, %falseResult_137 = cond_br %305, %304 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %306 = buffer %294#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer85"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %302#0, %306 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %307 = buffer %falseResult_135, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer89"} : <i32>
    %308:2 = fork [2] %307 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %309:4 = fork [4] %falseResult_131 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %310 = buffer %falseResult_133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer88"} : <>
    %311 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %312 = constant %311 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %313 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %314 = constant %313 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %315 = muli %309#2, %309#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %316 = cmpi slt, %315, %308#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %317:2 = fork [2] %316 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %318 = addi %309#1, %314 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %319 = buffer %309#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer90"} : <i32>
    %320 = addi %319, %312 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %321 = select %317#1[%318, %falseResult_137] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %322:2 = fork [2] %321 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %323 = select %317#0[%falseResult_139, %320] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %324:2 = fork [2] %323 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %325 = cmpi sgt, %322#1, %324#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %326:4 = fork [4] %325 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %326#3, %324#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_142, %falseResult_143 = cond_br %326#2, %310 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %326#1, %322#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %326#0, %308#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %327 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %327, %0#1 : <i32>, <>
  }
}

