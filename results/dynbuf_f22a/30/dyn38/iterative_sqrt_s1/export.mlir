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
    %8 = buffer %falseResult_141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i32>
    %10 = mux %22#0 [%5#1, %9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %12 = buffer %falseResult_145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer135"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer136"} : <i32>
    %14 = mux %22#1 [%7, %13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %16 = mux %22#2 [%5#0, %falseResult_147] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %20 = buffer %falseResult_143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer133"} : <>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer134"} : <>
    %result, %index = control_merge [%falseResult_1, %21]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %25 = addi %15#1, %11#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %28 = shrsi %27, %24 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %29:3 = fork [3] %28 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %30 = muli %29#1, %29#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %31 = cmpi eq, %30, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %34:5 = fork [5] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %35 = buffer %29#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %34#4, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %34#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %34#2, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %34#1, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %34#0, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %36:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %37:4 = fork [4] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %42 = muli %37#2, %37#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %43 = cmpi slt, %42, %36#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %45 = addi %37#1, %41 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %46 = addi %37#0, %39 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %47 = select %44#1[%45, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %49 = select %44#0[%falseResult_11, %46] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %53 = buffer %48#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %55 = cmpi sgt, %54, %52#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %56#3, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %56#2, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %56#1, %36#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %56#0, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink6"} : <i32>
    %57 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %60 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %63 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %68 = addi %62#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %71 = shrsi %70, %67 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %73:3 = fork [3] %72 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %74 = muli %73#1, %73#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %77 = cmpi eq, %76, %59#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %79:5 = fork [5] %78 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %79#4, %73#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %79#3, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %79#2, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink8"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %79#1, %62#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %79#0, %65#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink10"} : <i32>
    %80:2 = fork [2] %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %81:4 = fork [4] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %82 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <>
    %83 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %84 = constant %83 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %85 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %86 = constant %85 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %87 = muli %81#2, %81#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %88 = buffer %80#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %89 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %90 = cmpi slt, %89, %88 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %92 = addi %81#1, %86 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %93 = addi %81#0, %84 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %94 = select %91#1[%92, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %97 = select %91#0[%falseResult_31, %93] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %98:2 = fork [2] %97 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %99 = buffer %98#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %100 = cmpi sgt, %96#1, %99 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i1>
    %102:4 = fork [4] %101 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %102#3, %98#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %102#2, %82 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_36, %falseResult_37 = cond_br %102#1, %80#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_36 {handshake.name = "sink12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %102#0, %96#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %103 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %106 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %109 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %112 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %113 = constant %112 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %114 = addi %108#1, %111#1 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %115 = shrsi %114, %113 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %118:3 = fork [3] %117 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %119 = muli %118#1, %118#2 {handshake.bb = 5 : ui32, handshake.name = "muli4"} : <i32>
    %120 = cmpi eq, %119, %105#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i1>
    %122:5 = fork [5] %121 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %122#4, %118#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_42, %falseResult_43 = cond_br %122#3, %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_44, %falseResult_45 = cond_br %122#2, %105#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %122#1, %108#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_46 {handshake.name = "sink16"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %122#0, %111#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink17"} : <i32>
    %123 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i32>
    %125:2 = fork [2] %124 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %126 = buffer %falseResult_41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i32>
    %127:4 = fork [4] %126 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i32>
    %128 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %129 = constant %128 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %130 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %131 = constant %130 {handshake.bb = 6 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %132 = muli %127#2, %127#3 {handshake.bb = 6 : ui32, handshake.name = "muli5"} : <i32>
    %133 = cmpi slt, %132, %125#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %134:2 = fork [2] %133 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %135 = addi %127#1, %131 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %136 = addi %127#0, %129 {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i32>
    %137 = select %134#1[%135, %falseResult_47] {handshake.bb = 6 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %141 = select %134#0[%falseResult_49, %136] {handshake.bb = 6 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %145 = cmpi sgt, %140#1, %144#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi9"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i1>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i1>
    %148:4 = fork [4] %147 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %148#3, %144#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %149 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <>
    %trueResult_52, %falseResult_53 = cond_br %148#2, %150 {handshake.bb = 6 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %148#1, %125#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink19"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %148#0, %140#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_56 {handshake.name = "sink20"} : <i32>
    %151:2 = fork [2] %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %152:2 = fork [2] %falseResult_57 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %153:2 = fork [2] %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i32>
    %154 = source {handshake.bb = 7 : ui32, handshake.name = "source9"} : <>
    %155 = constant %154 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %156 = addi %152#1, %153#1 {handshake.bb = 7 : ui32, handshake.name = "addi9"} : <i32>
    %157 = shrsi %156, %155 {handshake.bb = 7 : ui32, handshake.name = "shrsi3"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer49"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer50"} : <i32>
    %160:3 = fork [3] %159 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i32>
    %161 = muli %160#1, %160#2 {handshake.bb = 7 : ui32, handshake.name = "muli6"} : <i32>
    %162 = cmpi eq, %161, %151#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi10"} : <i32>
    %163:5 = fork [5] %162 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_58, %falseResult_59 = cond_br %163#4, %160#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %163#3, %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "cond_br48"} : <i1>, <>
    %trueResult_62, %falseResult_63 = cond_br %163#2, %151#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink22"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %163#1, %152#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink23"} : <i32>
    %trueResult_66, %falseResult_67 = cond_br %163#0, %153#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink24"} : <i32>
    %164 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer53"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer54"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i32>
    %167 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer55"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer56"} : <i32>
    %169:4 = fork [4] %168 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %170 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer51"} : <>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer52"} : <>
    %172 = source {handshake.bb = 8 : ui32, handshake.name = "source10"} : <>
    %173 = constant %172 {handshake.bb = 8 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %174 = source {handshake.bb = 8 : ui32, handshake.name = "source11"} : <>
    %175 = constant %174 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %176 = muli %169#2, %169#3 {handshake.bb = 8 : ui32, handshake.name = "muli7"} : <i32>
    %177 = cmpi slt, %176, %166#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi11"} : <i32>
    %178:2 = fork [2] %177 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i1>
    %179 = addi %169#1, %175 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i32>
    %180 = addi %169#0, %173 {handshake.bb = 8 : ui32, handshake.name = "addi11"} : <i32>
    %181 = select %178#1[%179, %falseResult_65] {handshake.bb = 8 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer57"} : <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer58"} : <i32>
    %184:2 = fork [2] %183 {handshake.bb = 8 : ui32, handshake.name = "fork46"} : <i32>
    %185 = select %178#0[%falseResult_67, %180] {handshake.bb = 8 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer59"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer60"} : <i32>
    %188:2 = fork [2] %187 {handshake.bb = 8 : ui32, handshake.name = "fork47"} : <i32>
    %189 = cmpi sgt, %184#1, %188#1 {handshake.bb = 8 : ui32, handshake.name = "cmpi12"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer61"} : <i1>
    %191:4 = fork [4] %190 {handshake.bb = 8 : ui32, handshake.name = "fork48"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %191#3, %188#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %191#2, %171 {handshake.bb = 8 : ui32, handshake.name = "cond_br53"} : <i1>, <>
    %trueResult_72, %falseResult_73 = cond_br %191#1, %166#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %trueResult_72 {handshake.name = "sink26"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %191#0, %184#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br55"} : <i1>, <i32>
    sink %trueResult_74 {handshake.name = "sink27"} : <i32>
    %192 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer62"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer63"} : <i32>
    %194:2 = fork [2] %193 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %195:2 = fork [2] %falseResult_75 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i32>
    %196:2 = fork [2] %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %197 = source {handshake.bb = 9 : ui32, handshake.name = "source12"} : <>
    %198 = constant %197 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %199 = addi %195#1, %196#1 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer64"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer65"} : <i32>
    %202 = shrsi %201, %198 {handshake.bb = 9 : ui32, handshake.name = "shrsi4"} : <i32>
    %203:3 = fork [3] %202 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %204 = muli %203#1, %203#2 {handshake.bb = 9 : ui32, handshake.name = "muli8"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer66"} : <i32>
    %206 = cmpi eq, %205, %194#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer67"} : <i1>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer68"} : <i1>
    %209:5 = fork [5] %208 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %209#4, %203#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br56"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %209#3, %falseResult_71 {handshake.bb = 9 : ui32, handshake.name = "cond_br57"} : <i1>, <>
    %210 = buffer %209#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer69"} : <i1>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer70"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %211, %194#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br58"} : <i1>, <i32>
    sink %trueResult_80 {handshake.name = "sink29"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %209#1, %195#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %trueResult_82 {handshake.name = "sink30"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %209#0, %196#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    sink %trueResult_84 {handshake.name = "sink31"} : <i32>
    %212:2 = fork [2] %falseResult_81 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %213 = buffer %falseResult_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer71"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer72"} : <i32>
    %215:4 = fork [4] %214 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %216 = source {handshake.bb = 10 : ui32, handshake.name = "source13"} : <>
    %217 = constant %216 {handshake.bb = 10 : ui32, handshake.name = "constant16", value = -1 : i32} : <>, <i32>
    %218 = source {handshake.bb = 10 : ui32, handshake.name = "source14"} : <>
    %219 = constant %218 {handshake.bb = 10 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %220 = muli %215#2, %215#3 {handshake.bb = 10 : ui32, handshake.name = "muli9"} : <i32>
    %221 = cmpi slt, %220, %212#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi14"} : <i32>
    %222:2 = fork [2] %221 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i1>
    %223 = addi %215#1, %219 {handshake.bb = 10 : ui32, handshake.name = "addi13"} : <i32>
    %224 = addi %215#0, %217 {handshake.bb = 10 : ui32, handshake.name = "addi14"} : <i32>
    %225 = select %222#1[%223, %falseResult_83] {handshake.bb = 10 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer74"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer75"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %229 = select %222#0[%falseResult_85, %224] {handshake.bb = 10 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer76"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer77"} : <i32>
    %232:2 = fork [2] %231 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %233 = cmpi sgt, %228#1, %232#1 {handshake.bb = 10 : ui32, handshake.name = "cmpi15"} : <i32>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer78"} : <i1>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer79"} : <i1>
    %236:4 = fork [4] %235 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %236#3, %232#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %237 = buffer %falseResult_79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer73"} : <>
    %trueResult_88, %falseResult_89 = cond_br %236#2, %237 {handshake.bb = 10 : ui32, handshake.name = "cond_br62"} : <i1>, <>
    %trueResult_90, %falseResult_91 = cond_br %236#1, %212#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br63"} : <i1>, <i32>
    sink %trueResult_90 {handshake.name = "sink33"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %236#0, %228#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink34"} : <i32>
    %238 = buffer %falseResult_91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer80"} : <i32>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer81"} : <i32>
    %240:2 = fork [2] %239 {handshake.bb = 11 : ui32, handshake.name = "fork60"} : <i32>
    %241:2 = fork [2] %falseResult_93 {handshake.bb = 11 : ui32, handshake.name = "fork61"} : <i32>
    %242:2 = fork [2] %falseResult_87 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i32>
    %243 = source {handshake.bb = 11 : ui32, handshake.name = "source15"} : <>
    %244 = constant %243 {handshake.bb = 11 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %245 = addi %241#1, %242#1 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer82"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer83"} : <i32>
    %248 = shrsi %247, %244 {handshake.bb = 11 : ui32, handshake.name = "shrsi5"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer84"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer85"} : <i32>
    %251:3 = fork [3] %250 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i32>
    %252 = muli %251#1, %251#2 {handshake.bb = 11 : ui32, handshake.name = "muli10"} : <i32>
    %253 = cmpi eq, %252, %240#1 {handshake.bb = 11 : ui32, handshake.name = "cmpi16"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer86"} : <i1>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer87"} : <i1>
    %256:5 = fork [5] %255 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i1>
    %trueResult_94, %falseResult_95 = cond_br %256#4, %251#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_96, %falseResult_97 = cond_br %256#3, %falseResult_89 {handshake.bb = 11 : ui32, handshake.name = "cond_br66"} : <i1>, <>
    %trueResult_98, %falseResult_99 = cond_br %256#2, %240#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br67"} : <i1>, <i32>
    sink %trueResult_98 {handshake.name = "sink36"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %256#1, %241#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br68"} : <i1>, <i32>
    sink %trueResult_100 {handshake.name = "sink37"} : <i32>
    %trueResult_102, %falseResult_103 = cond_br %256#0, %242#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br69"} : <i1>, <i32>
    sink %trueResult_102 {handshake.name = "sink38"} : <i32>
    %257:2 = fork [2] %falseResult_99 {handshake.bb = 12 : ui32, handshake.name = "fork65"} : <i32>
    %258:4 = fork [4] %falseResult_95 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %259 = source {handshake.bb = 12 : ui32, handshake.name = "source16"} : <>
    %260 = constant %259 {handshake.bb = 12 : ui32, handshake.name = "constant19", value = -1 : i32} : <>, <i32>
    %261 = source {handshake.bb = 12 : ui32, handshake.name = "source17"} : <>
    %262 = constant %261 {handshake.bb = 12 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %263 = muli %258#2, %258#3 {handshake.bb = 12 : ui32, handshake.name = "muli11"} : <i32>
    %264 = cmpi slt, %263, %257#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi17"} : <i32>
    %265:2 = fork [2] %264 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i1>
    %266 = addi %258#1, %262 {handshake.bb = 12 : ui32, handshake.name = "addi16"} : <i32>
    %267 = addi %258#0, %260 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i32>
    %268 = select %265#1[%266, %falseResult_101] {handshake.bb = 12 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer88"} : <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer89"} : <i32>
    %271:2 = fork [2] %270 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i32>
    %272 = select %265#0[%falseResult_103, %267] {handshake.bb = 12 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer90"} : <i32>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer91"} : <i32>
    %275:2 = fork [2] %274 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %276 = cmpi sgt, %271#1, %275#1 {handshake.bb = 12 : ui32, handshake.name = "cmpi18"} : <i32>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer92"} : <i1>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer93"} : <i1>
    %279:4 = fork [4] %278 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %280 = buffer %279#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer94"} : <i1>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer95"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %281, %275#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %279#2, %falseResult_97 {handshake.bb = 12 : ui32, handshake.name = "cond_br71"} : <i1>, <>
    %trueResult_108, %falseResult_109 = cond_br %279#1, %257#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    sink %trueResult_108 {handshake.name = "sink40"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %279#0, %271#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    sink %trueResult_110 {handshake.name = "sink41"} : <i32>
    %282 = buffer %falseResult_109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer96"} : <i32>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer97"} : <i32>
    %284:2 = fork [2] %283 {handshake.bb = 13 : ui32, handshake.name = "fork71"} : <i32>
    %285:2 = fork [2] %falseResult_111 {handshake.bb = 13 : ui32, handshake.name = "fork72"} : <i32>
    %286:2 = fork [2] %falseResult_105 {handshake.bb = 13 : ui32, handshake.name = "fork73"} : <i32>
    %287 = source {handshake.bb = 13 : ui32, handshake.name = "source18"} : <>
    %288 = constant %287 {handshake.bb = 13 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %289 = addi %285#1, %286#1 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer100"} : <i32>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer101"} : <i32>
    %292 = shrsi %291, %288 {handshake.bb = 13 : ui32, handshake.name = "shrsi6"} : <i32>
    %293:3 = fork [3] %292 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %294 = muli %293#1, %293#2 {handshake.bb = 13 : ui32, handshake.name = "muli12"} : <i32>
    %295 = cmpi eq, %294, %284#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi19"} : <i32>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer103"} : <i1>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer104"} : <i1>
    %298:5 = fork [5] %297 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i1>
    %299 = buffer %293#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer102"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %298#4, %299 {handshake.bb = 13 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %300 = buffer %falseResult_107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer98"} : <>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer99"} : <>
    %trueResult_114, %falseResult_115 = cond_br %298#3, %301 {handshake.bb = 13 : ui32, handshake.name = "cond_br75"} : <i1>, <>
    %trueResult_116, %falseResult_117 = cond_br %298#2, %284#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    sink %trueResult_116 {handshake.name = "sink43"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %298#1, %285#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    sink %trueResult_118 {handshake.name = "sink44"} : <i32>
    %trueResult_120, %falseResult_121 = cond_br %298#0, %286#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    sink %trueResult_120 {handshake.name = "sink45"} : <i32>
    %302:2 = fork [2] %falseResult_117 {handshake.bb = 14 : ui32, handshake.name = "fork76"} : <i32>
    %303:4 = fork [4] %falseResult_113 {handshake.bb = 14 : ui32, handshake.name = "fork77"} : <i32>
    %304 = source {handshake.bb = 14 : ui32, handshake.name = "source19"} : <>
    %305 = constant %304 {handshake.bb = 14 : ui32, handshake.name = "constant22", value = -1 : i32} : <>, <i32>
    %306 = source {handshake.bb = 14 : ui32, handshake.name = "source20"} : <>
    %307 = constant %306 {handshake.bb = 14 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %308 = muli %303#2, %303#3 {handshake.bb = 14 : ui32, handshake.name = "muli13"} : <i32>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer105"} : <i32>
    %310 = cmpi slt, %309, %302#1 {handshake.bb = 14 : ui32, handshake.name = "cmpi20"} : <i32>
    %311:2 = fork [2] %310 {handshake.bb = 14 : ui32, handshake.name = "fork78"} : <i1>
    %312 = addi %303#1, %307 {handshake.bb = 14 : ui32, handshake.name = "addi19"} : <i32>
    %313 = addi %303#0, %305 {handshake.bb = 14 : ui32, handshake.name = "addi20"} : <i32>
    %314 = select %311#1[%312, %falseResult_119] {handshake.bb = 14 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %315:2 = fork [2] %314 {handshake.bb = 14 : ui32, handshake.name = "fork79"} : <i32>
    %316 = select %311#0[%falseResult_121, %313] {handshake.bb = 14 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %317:2 = fork [2] %316 {handshake.bb = 14 : ui32, handshake.name = "fork80"} : <i32>
    %318 = buffer %315#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer106"} : <i32>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer107"} : <i32>
    %320 = buffer %317#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer110"} : <i32>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer111"} : <i32>
    %322 = cmpi sgt, %319, %321 {handshake.bb = 14 : ui32, handshake.name = "cmpi21"} : <i32>
    %323:4 = fork [4] %322 {handshake.bb = 14 : ui32, handshake.name = "fork81"} : <i1>
    %324 = buffer %317#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 14 : ui32, handshake.name = "buffer108"} : <i32>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 14 : ui32, handshake.name = "buffer109"} : <i32>
    %trueResult_122, %falseResult_123 = cond_br %323#3, %325 {handshake.bb = 14 : ui32, handshake.name = "cond_br79"} : <i1>, <i32>
    %trueResult_124, %falseResult_125 = cond_br %323#2, %falseResult_115 {handshake.bb = 14 : ui32, handshake.name = "cond_br80"} : <i1>, <>
    %trueResult_126, %falseResult_127 = cond_br %323#1, %302#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    sink %trueResult_126 {handshake.name = "sink47"} : <i32>
    %trueResult_128, %falseResult_129 = cond_br %323#0, %315#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    sink %trueResult_128 {handshake.name = "sink48"} : <i32>
    %326 = buffer %falseResult_127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer116"} : <i32>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer117"} : <i32>
    %328:2 = fork [2] %327 {handshake.bb = 15 : ui32, handshake.name = "fork82"} : <i32>
    %329 = buffer %falseResult_129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer114"} : <i32>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer115"} : <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer118"} : <i32>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer119"} : <i32>
    %333:2 = fork [2] %332 {handshake.bb = 15 : ui32, handshake.name = "fork83"} : <i32>
    %334 = buffer %falseResult_123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer120"} : <i32>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer121"} : <i32>
    %336:2 = fork [2] %335 {handshake.bb = 15 : ui32, handshake.name = "fork84"} : <i32>
    %337 = buffer %falseResult_125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer112"} : <>
    %338 = buffer %337, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer113"} : <>
    %339 = source {handshake.bb = 15 : ui32, handshake.name = "source21"} : <>
    %340 = constant %339 {handshake.bb = 15 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %341 = addi %333#1, %336#1 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %342 = buffer %341, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer122"} : <i32>
    %343 = shrsi %342, %340 {handshake.bb = 15 : ui32, handshake.name = "shrsi7"} : <i32>
    %344:3 = fork [3] %343 {handshake.bb = 15 : ui32, handshake.name = "fork85"} : <i32>
    %345 = muli %344#1, %344#2 {handshake.bb = 15 : ui32, handshake.name = "muli14"} : <i32>
    %346 = cmpi eq, %345, %328#1 {handshake.bb = 15 : ui32, handshake.name = "cmpi22"} : <i32>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 15 : ui32, handshake.name = "buffer123"} : <i1>
    %348 = buffer %347, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 15 : ui32, handshake.name = "buffer124"} : <i1>
    %349:5 = fork [5] %348 {handshake.bb = 15 : ui32, handshake.name = "fork86"} : <i1>
    %trueResult_130, %falseResult_131 = cond_br %349#4, %344#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br83"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %349#3, %338 {handshake.bb = 15 : ui32, handshake.name = "cond_br84"} : <i1>, <>
    %trueResult_134, %falseResult_135 = cond_br %349#2, %328#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    sink %trueResult_134 {handshake.name = "sink50"} : <i32>
    %trueResult_136, %falseResult_137 = cond_br %349#1, %333#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    sink %trueResult_136 {handshake.name = "sink51"} : <i32>
    %trueResult_138, %falseResult_139 = cond_br %349#0, %336#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    sink %trueResult_138 {handshake.name = "sink52"} : <i32>
    %350:2 = fork [2] %falseResult_135 {handshake.bb = 16 : ui32, handshake.name = "fork87"} : <i32>
    %351 = buffer %falseResult_131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer125"} : <i32>
    %352 = buffer %351, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer126"} : <i32>
    %353:4 = fork [4] %352 {handshake.bb = 16 : ui32, handshake.name = "fork88"} : <i32>
    %354 = source {handshake.bb = 16 : ui32, handshake.name = "source22"} : <>
    %355 = constant %354 {handshake.bb = 16 : ui32, handshake.name = "constant25", value = -1 : i32} : <>, <i32>
    %356 = source {handshake.bb = 16 : ui32, handshake.name = "source23"} : <>
    %357 = constant %356 {handshake.bb = 16 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %358 = muli %353#2, %353#3 {handshake.bb = 16 : ui32, handshake.name = "muli15"} : <i32>
    %359 = cmpi slt, %358, %350#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi23"} : <i32>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer127"} : <i1>
    %361 = buffer %360, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer128"} : <i1>
    %362:2 = fork [2] %361 {handshake.bb = 16 : ui32, handshake.name = "fork89"} : <i1>
    %363 = addi %353#1, %357 {handshake.bb = 16 : ui32, handshake.name = "addi22"} : <i32>
    %364 = addi %353#0, %355 {handshake.bb = 16 : ui32, handshake.name = "addi23"} : <i32>
    %365 = select %362#1[%363, %falseResult_137] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %366:2 = fork [2] %365 {handshake.bb = 16 : ui32, handshake.name = "fork90"} : <i32>
    %367 = select %362#0[%falseResult_139, %364] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %368:2 = fork [2] %367 {handshake.bb = 16 : ui32, handshake.name = "fork91"} : <i32>
    %369 = buffer %368#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 16 : ui32, handshake.name = "buffer129"} : <i32>
    %370 = buffer %369, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 16 : ui32, handshake.name = "buffer130"} : <i32>
    %371 = cmpi sgt, %366#1, %370 {handshake.bb = 16 : ui32, handshake.name = "cmpi24"} : <i32>
    %372:4 = fork [4] %371 {handshake.bb = 16 : ui32, handshake.name = "fork92"} : <i1>
    %trueResult_140, %falseResult_141 = cond_br %372#3, %368#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_142, %falseResult_143 = cond_br %372#2, %falseResult_133 {handshake.bb = 16 : ui32, handshake.name = "cond_br89"} : <i1>, <>
    %trueResult_144, %falseResult_145 = cond_br %372#1, %366#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br90"} : <i1>, <i32>
    sink %trueResult_144 {handshake.name = "sink54"} : <i32>
    %trueResult_146, %falseResult_147 = cond_br %372#0, %350#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    sink %trueResult_146 {handshake.name = "sink55"} : <i32>
    %373 = mux %index_149 [%trueResult, %trueResult_4, %trueResult_14, %trueResult_22, %trueResult_32, %trueResult_40, %trueResult_50, %trueResult_58, %trueResult_68, %trueResult_76, %trueResult_86, %trueResult_94, %trueResult_104, %trueResult_112, %trueResult_122, %trueResult_130, %trueResult_140] {handshake.bb = 17 : ui32, handshake.name = "mux3"} : <i5>, [<i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_148, %index_149 = control_merge [%trueResult_0, %trueResult_6, %trueResult_16, %trueResult_24, %trueResult_34, %trueResult_42, %trueResult_52, %trueResult_60, %trueResult_70, %trueResult_78, %trueResult_88, %trueResult_96, %trueResult_106, %trueResult_114, %trueResult_124, %trueResult_132, %trueResult_142]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>, <>] to <>, <i5>
    sink %result_148 {handshake.name = "sink56"} : <>
    end {handshake.bb = 17 : ui32, handshake.name = "end0"} %373, %0#1 : <i32>, <>
  }
}

