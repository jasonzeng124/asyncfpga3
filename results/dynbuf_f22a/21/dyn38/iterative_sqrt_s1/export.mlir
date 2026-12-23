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
    %8 = mux %16#0 [%5#1, %falseResult_141] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %10 = mux %16#1 [%7, %falseResult_145] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %12 = mux %16#2 [%5#0, %falseResult_147] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_143]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %19 = addi %11#1, %9#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %22 = shrsi %21, %18 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %24 = muli %23#1, %23#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %25 = cmpi eq, %24, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26:5 = fork [5] %25 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %26#4, %23#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %26#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %26#2, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %26#1, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %26#0, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %27:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %28 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %30:4 = fork [4] %29 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %35 = muli %30#2, %30#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %36 = cmpi slt, %35, %27#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i1>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i1>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %40 = addi %30#1, %34 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %41 = addi %30#0, %32 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %42 = select %39#1[%40, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %44 = select %39#0[%falseResult_11, %41] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %46 = buffer %43#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %48 = cmpi sgt, %47, %45#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %49:4 = fork [4] %48 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %49#3, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %49#2, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %49#1, %27#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %49#0, %43#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %50 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %53 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %56 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %61 = addi %55#1, %58#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %62 = shrsi %61, %60 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %63:3 = fork [3] %62 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %64 = muli %63#1, %63#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %67 = cmpi eq, %66, %52#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %68:5 = fork [5] %67 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %68#4, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %68#3, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %68#2, %52#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %68#1, %55#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %68#0, %58#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %69:2 = fork [2] %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %70:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %71 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <>
    %73 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %74 = constant %73 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %77 = muli %70#2, %70#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %78 = cmpi slt, %77, %69#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %80 = addi %70#1, %76 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %81 = addi %70#0, %74 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %82 = select %79#1[%80, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %86 = select %79#0[%falseResult_31, %81] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %90 = cmpi sgt, %85#1, %89#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %91:4 = fork [4] %90 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %91#3, %89#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %91#2, %72 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %91#1, %69#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %91#0, %85#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %92 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %94:2 = fork [2] %falseResult_39 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %95:2 = fork [2] %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %96 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %97 = constant %96 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %98 = addi %94#1, %95#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %99 = shrsi %98, %97 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %101:3 = fork [3] %100 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %102 = muli %101#1, %101#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %103 = cmpi eq, %102, %93#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %104:5 = fork [5] %103 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %104#4, %101#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %104#3, %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %104#2, %93#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %104#1, %94#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %104#0, %95#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %105 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %108:4 = fork [4] %falseResult_41 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %109 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %110 = constant %109 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %111 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %112 = constant %111 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %113 = muli %108#2, %108#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %114 = cmpi slt, %113, %107#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %116 = addi %108#1, %112 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %117 = addi %108#0, %110 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %118 = select %115#1[%116, %falseResult_47] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %122 = select %115#0[%falseResult_49, %117] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %125:2 = fork [2] %124 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %126 = cmpi sgt, %121#1, %125#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %127:4 = fork [4] %126 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %127#3, %125#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %127#2, %falseResult_43 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %127#1, %107#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %127#0, %121#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %128:2 = fork [2] %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %129:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %130:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %131 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %132 = constant %131 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %133 = addi %129#1, %130#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %134 = shrsi %133, %132 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer32"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer33"} : <i32>
    %137:3 = fork [3] %136 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %138 = muli %137#1, %137#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %139 = cmpi eq, %138, %128#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %140:5 = fork [5] %139 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %140#4, %137#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %140#3, %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %140#2, %128#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %140#1, %129#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %140#0, %130#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %141 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer35"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer36"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %144:4 = fork [4] %falseResult_59 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %145 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer34"} : <>
    %146 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %147 = constant %146 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %148 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %149 = constant %148 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %150 = muli %144#2, %144#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %151 = cmpi slt, %150, %143#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %153 = addi %144#1, %149 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %154 = addi %144#0, %147 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %155 = select %152#1[%153, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer37"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer38"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %159 = select %152#0[%falseResult_67, %154] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer39"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer40"} : <i32>
    %162:2 = fork [2] %161 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %163 = cmpi sgt, %158#1, %162#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %164:4 = fork [4] %163 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %164#3, %162#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %164#2, %145 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %164#1, %143#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %164#0, %158#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %165 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer41"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer42"} : <i32>
    %167:2 = fork [2] %166 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %168:2 = fork [2] %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %169:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %170 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %171 = constant %170 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %172 = addi %168#1, %169#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer43"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer44"} : <i32>
    %175 = shrsi %174, %171 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %176:3 = fork [3] %175 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %177 = muli %176#1, %176#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer45"} : <i32>
    %179 = cmpi eq, %178, %167#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer46"} : <i1>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer47"} : <i1>
    %182:5 = fork [5] %181 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %183 = buffer %182#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %183, %176#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %182#3, %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %trueResult_80, %falseResult_81 = cond_br %182#2, %167#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %182#1, %168#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %182#0, %169#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %184:2 = fork [2] %falseResult_81 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %185:4 = fork [4] %falseResult_77 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %186 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %187 = constant %186 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %188 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %189 = constant %188 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %190 = muli %185#2, %185#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %191 = cmpi slt, %190, %184#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %192:2 = fork [2] %191 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %193 = addi %185#1, %189 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %194 = addi %185#0, %187 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %195 = select %192#1[%193, %falseResult_83] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer49"} : <i32>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer50"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %199 = select %192#0[%falseResult_85, %194] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %200:2 = fork [2] %199 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %201 = cmpi sgt, %198#1, %200#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %202:4 = fork [4] %201 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %202#3, %200#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %202#2, %falseResult_79 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %202#1, %184#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %203 = buffer %202#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer51"} : <i1>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_92, %falseResult_93 = cond_br %204, %198#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %205 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer53"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer54"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %208:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %209 = buffer %falseResult_87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer56"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer57"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %212 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %213 = constant %212 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %214 = addi %208#1, %211#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer58"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer59"} : <i32>
    %217 = shrsi %216, %213 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %218:3 = fork [3] %217 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %219 = muli %218#1, %218#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %220 = cmpi eq, %219, %207#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %221:5 = fork [5] %220 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %trueResult_94, %falseResult_95 = cond_br %221#4, %218#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %221#3, %falseResult_89 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %221#2, %207#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %222 = buffer %208#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer55"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %221#1, %222 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %221#0, %211#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %223:2 = fork [2] %falseResult_99 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %224:4 = fork [4] %falseResult_95 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %225 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %226 = constant %225 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %227 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %228 = constant %227 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %229 = muli %224#2, %224#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %230 = cmpi slt, %229, %223#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %231:2 = fork [2] %230 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %232 = addi %224#1, %228 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %233 = addi %224#0, %226 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %234 = select %231#1[%232, %falseResult_101] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %235:2 = fork [2] %234 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %236 = select %231#0[%falseResult_103, %233] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %237:2 = fork [2] %236 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %238 = buffer %237#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer60"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer61"} : <i32>
    %240 = cmpi sgt, %235#1, %239 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %241:4 = fork [4] %240 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %241#3, %237#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %241#2, %falseResult_97 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %241#1, %223#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %241#0, %235#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %242 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer64"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer65"} : <i32>
    %244:2 = fork [2] %243 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %245 = buffer %falseResult_111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer66"} : <i32>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer67"} : <i32>
    %247:2 = fork [2] %246 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %248 = buffer %falseResult_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer62"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer63"} : <i32>
    %250:2 = fork [2] %249 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %251 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %252 = constant %251 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %253 = addi %247#1, %250#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer70"} : <i32>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer71"} : <i32>
    %256 = shrsi %255, %252 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %257:3 = fork [3] %256 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %258 = muli %257#1, %257#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %259 = cmpi eq, %258, %244#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer72"} : <i1>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer73"} : <i1>
    %262:5 = fork [5] %261 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %trueResult_112, %falseResult_113 = cond_br %262#4, %257#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %263 = buffer %falseResult_107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer68"} : <>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer69"} : <>
    %trueResult_114, %falseResult_115 = cond_br %262#3, %264 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %262#2, %244#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %262#1, %247#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %262#0, %250#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %265:2 = fork [2] %falseResult_117 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %266 = buffer %falseResult_113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer74"} : <i32>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer75"} : <i32>
    %268:4 = fork [4] %267 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %269 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %270 = constant %269 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %271 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %272 = constant %271 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %273 = muli %268#2, %268#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %274 = cmpi slt, %273, %265#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer76"} : <i1>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer77"} : <i1>
    %277:2 = fork [2] %276 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %278 = addi %268#1, %272 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %279 = addi %268#0, %270 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %280 = select %277#1[%278, %falseResult_119] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %281:2 = fork [2] %280 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %282 = select %277#0[%falseResult_121, %279] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %283:2 = fork [2] %282 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %284 = cmpi sgt, %281#1, %283#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer78"} : <i1>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer79"} : <i1>
    %287:4 = fork [4] %286 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %trueResult_122, %falseResult_123 = cond_br %287#3, %283#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %287#2, %falseResult_115 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %287#1, %265#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %287#0, %281#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %288 = buffer %falseResult_127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer81"} : <i32>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer82"} : <i32>
    %290:2 = fork [2] %289 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %291:2 = fork [2] %falseResult_129 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %292:2 = fork [2] %falseResult_123 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %293 = buffer %falseResult_125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer80"} : <>
    %294 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %295 = constant %294 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %296 = addi %291#1, %292#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer83"} : <i32>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer84"} : <i32>
    %299 = shrsi %298, %295 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %300:3 = fork [3] %299 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %301 = muli %300#1, %300#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %302 = cmpi eq, %301, %290#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %303 = buffer %302, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer85"} : <i1>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer86"} : <i1>
    %305:5 = fork [5] %304 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %trueResult_130, %falseResult_131 = cond_br %305#4, %300#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %305#3, %293 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_134, %falseResult_135 = cond_br %305#2, %290#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %305#1, %291#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %305#0, %292#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %306:2 = fork [2] %falseResult_135 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %307:4 = fork [4] %falseResult_131 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %308 = buffer %falseResult_133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer87"} : <>
    %309 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %310 = constant %309 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %311 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %312 = constant %311 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %313 = muli %307#2, %307#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %314 = cmpi slt, %313, %306#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %315:2 = fork [2] %314 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %316 = addi %307#1, %312 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %317 = addi %307#0, %310 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %318 = select %315#1[%316, %falseResult_137] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer88"} : <i32>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer89"} : <i32>
    %321:2 = fork [2] %320 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %322 = select %315#0[%falseResult_139, %317] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %323 = buffer %322, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer90"} : <i32>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer91"} : <i32>
    %325:2 = fork [2] %324 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %326 = cmpi sgt, %321#1, %325#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %327:4 = fork [4] %326 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %327#3, %325#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_142, %falseResult_143 = cond_br %327#2, %308 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %327#1, %321#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %327#0, %306#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %328 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %328, %0#1 : <i32>, <>
  }
}

