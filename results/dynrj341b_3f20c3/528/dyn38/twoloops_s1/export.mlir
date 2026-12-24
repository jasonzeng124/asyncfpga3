module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64, "1" = 0.11111111 : f64, "2" = 0.33333332999999998 : f64, "3" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [3 : ui32], "2" = [12 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %11:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %19 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %20 = cmpi ult, %19, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %22:5 = fork [5] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %24 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %26 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#4, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %27 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i2>
    %trueResult_8, %falseResult_9 = cond_br %22#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %22#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %22#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %28 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i2>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %31:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -4 : i32} : <>, <i32>
    %37 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %38 = subi %37, %30 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %41 = addi %40#1, %36 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %43 = shrui %42, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %44 = shli %43, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %45 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %47 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %48 = mux %62#1 [%47, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %52 = mux %62#2 [%46, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %55:5 = fork [5] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %56 = mux %62#0 [%29#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %57 = mux %62#3 [%40#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %61 = mux %62#4 [%44, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%31#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %62:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %69:4 = fork [4] %68 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %74 = shli %51#1, %69#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %75 = xori %51#0, %74 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %77 = addi %76, %55#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %80 = addi %55#3, %66 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %81 = buffer %69#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %82 = shli %79#1, %81 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %83 = xori %79#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %84 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %85 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %86 = addi %85, %84 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %88:2 = fork [2] %87 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %89 = addi %55#2, %71 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %90 = buffer %69#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %91 = shli %88#1, %90 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %92 = xori %88#0, %91 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %93 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %94 = buffer %92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %95 = addi %94, %93 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %98 = addi %55#1, %73 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %99 = buffer %69#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %100 = shli %97#1, %99 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %101 = xori %97#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %102 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %103 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %104 = addi %103, %102 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %105 = addi %55#0, %64 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %108 = cmpi ne, %107#1, %60#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %110:6 = fork [6] %109 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %111 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %110#5, %111 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %112 = buffer %107#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %110#4, %112 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %113 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i2>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %110#0, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    %115 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %110#3, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %116 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %110#2, %117 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %118 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %trueResult_24, %falseResult_25 = cond_br %110#1, %118 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %119 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %120 = constant %119 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %121 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i32>
    %122 = addi %121, %120 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %123 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %124:2 = fork [2] %123 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %125 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i32>
    %126 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i2>
    %127 = mux %133#1 [%25#0, %124#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %128 = mux %133#2 [%trueResult_6, %124#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %129 = mux %133#3 [%25#1, %125] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = mux %133#0 [%trueResult_8, %126] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i2>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i2>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %133:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %134:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %135 = constant %134#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %136 = cmpi ne, %132#1, %135 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i1>
    %138:6 = fork [6] %137 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %139 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %138#1, %139 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %140 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %138#2, %140 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %141 = constant %134#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %138#5, %141 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %142 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %138#0, %132#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink11"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %138#3, %134#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %143 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %138#4, %143 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %144 = mux %158#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %147:2 = fork [2] %146 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %148 = mux %158#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %151:2 = fork [2] %150 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %152 = mux %158#3 [%142, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = mux %158#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i2>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i2>
    %156:2 = fork [2] %155 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %157 = extui %156#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %158:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %159 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %160 = constant %159 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %161:2 = fork [2] %160 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %162 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %163 = constant %162 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %164 = shli %147#1, %163 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %165 = xori %147#0, %164 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i32>
    %167 = addi %166, %151#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %168 = buffer %161#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %169 = addi %151#0, %168 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %170 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %172 = addi %171, %161#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <i32>
    %174:2 = fork [2] %173 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %175 = cmpi ne, %174#1, %157 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer65"} : <i1>
    %177:5 = fork [5] %176 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %178 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %177#4, %178 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %179 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %177#3, %179 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %180 = buffer %174#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %177#2, %180 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %181 = buffer %156#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i2>
    %trueResult_48, %falseResult_49 = cond_br %177#0, %181 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink15"} : <i2>
    %182 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <>
    %trueResult_50, %falseResult_51 = cond_br %177#1, %182 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %183 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer66"} : <i32>
    %185:2 = fork [2] %184 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i32>
    %186 = trunci %185#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %187 = constant %188 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %188 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %189 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %190 = andi %186, %187 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer67"} : <i8>
    %192:2 = fork [2] %191 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i8>
    %193 = constant %189 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %194 = cmpi ugt, %192#1, %193 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer68"} : <i1>
    %196:3 = fork [3] %195 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %196#1, %185#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %196#0, %192#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %196#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %197 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer70"} : <i8>
    %198:3 = fork [3] %197 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i8>
    %199 = extui %198#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %200 = constant %206 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %201 = trunci %198#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i2>
    %202 = constant %205#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i2} : <>, <i2>
    %203:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <>
    %204 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %205:2 = fork [2] %204 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <>
    %206 = source {handshake.bb = 8 : ui32, handshake.name = "source16"} : <>
    %207 = addi %199, %200 {handshake.bb = 8 : ui32, handshake.name = "addi14"} : <i10>
    %208 = andi %201, %202 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i2>
    %209 = constant %205#0 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 3 : i10} : <>, <i10>
    %210 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer71"} : <i10>
    %211 = cmpi ult, %210, %209 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer73"} : <i1>
    %213:5 = fork [5] %212 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %214 = constant %203#0 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %213#3, %214 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %215 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %216 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer69"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %213#1, %216 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %217 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer72"} : <i2>
    %trueResult_64, %falseResult_65 = cond_br %213#4, %217 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i2>
    %trueResult_66, %falseResult_67 = cond_br %213#2, %203#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %213#0, %198#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %218 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer75"} : <i8>
    %219 = extui %218 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %220 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer76"} : <i2>
    %221:2 = fork [2] %220 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i2>
    %222 = extui %221#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i2> to <i9>
    %223:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <>
    %224 = subi %219, %222 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %225 = constant %223#0 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %226 = extui %225 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %227 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer74"} : <i32>
    %228 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer77"} : <i9>
    %229 = mux %240#2 [%226, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %230 = mux %240#3 [%227, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer80"} : <i32>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer81"} : <i32>
    %233:2 = fork [2] %232 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i32>
    %234 = mux %240#1 [%221#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %235 = mux %240#0 [%228, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer84"} : <i9>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer85"} : <i9>
    %238:2 = fork [2] %237 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i9>
    %239 = extsi %238#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%223#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %240:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i1>
    %241 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %242 = constant %241 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 40503 : i32} : <>, <i32>
    %243:4 = fork [4] %242 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i32>
    %244 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %245 = constant %244 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %246 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %247 = constant %246 {handshake.bb = 10 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %248:4 = fork [4] %247 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %249 = shrui %233#1, %248#3 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %250 = xori %233#0, %249 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer94"} : <i32>
    %252 = addi %251, %243#3 {handshake.bb = 10 : ui32, handshake.name = "addi15"} : <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer95"} : <i32>
    %254:2 = fork [2] %253 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i32>
    %255 = buffer %248#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer93"} : <i32>
    %256 = shrui %254#1, %255 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %257 = xori %254#0, %256 {handshake.bb = 10 : ui32, handshake.name = "xori6"} : <i32>
    %258 = buffer %243#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer90"} : <i32>
    %259 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer96"} : <i32>
    %260 = addi %259, %258 {handshake.bb = 10 : ui32, handshake.name = "addi16"} : <i32>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer97"} : <i32>
    %262:2 = fork [2] %261 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i32>
    %263 = buffer %248#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer92"} : <i32>
    %264 = shrui %262#1, %263 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %265 = xori %262#0, %264 {handshake.bb = 10 : ui32, handshake.name = "xori7"} : <i32>
    %266 = buffer %243#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer89"} : <i32>
    %267 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer98"} : <i32>
    %268 = addi %267, %266 {handshake.bb = 10 : ui32, handshake.name = "addi17"} : <i32>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer99"} : <i32>
    %270:2 = fork [2] %269 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %271 = buffer %248#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer91"} : <i32>
    %272 = shrui %270#1, %271 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %273 = xori %270#0, %272 {handshake.bb = 10 : ui32, handshake.name = "xori8"} : <i32>
    %274 = buffer %243#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer88"} : <i32>
    %275 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer100"} : <i32>
    %276 = addi %275, %274 {handshake.bb = 10 : ui32, handshake.name = "addi18"} : <i32>
    %277 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer78"} : <i32>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer79"} : <i32>
    %279 = addi %278, %245 {handshake.bb = 10 : ui32, handshake.name = "addi19"} : <i32>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer102"} : <i32>
    %281:2 = fork [2] %280 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %282 = cmpi ne, %281#1, %239 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer104"} : <i1>
    %284:5 = fork [5] %283 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i1>
    %285 = buffer %281#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer103"} : <i32>
    %trueResult_72, %falseResult_73 = cond_br %284#4, %285 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %286 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer101"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %284#3, %286 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %287:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %288 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer82"} : <i2>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer83"} : <i2>
    %trueResult_76, %falseResult_77 = cond_br %284#1, %289 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i2>
    %290 = buffer %238#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer86"} : <i9>
    %trueResult_78, %falseResult_79 = cond_br %284#0, %290 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %291 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer87"} : <>
    %trueResult_80, %falseResult_81 = cond_br %284#2, %291 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %292 = mux %297#1 [%215, %287#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %293 = mux %297#2 [%trueResult_62, %287#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %294 = mux %297#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i2>, <i2>] to <i2>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer106"} : <i2>
    %296:2 = fork [2] %295 {handshake.bb = 11 : ui32, handshake.name = "fork54"} : <i2>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %297:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork55"} : <i1>
    %298:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork56"} : <>
    %299 = constant %298#0 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 0 : i2} : <>, <i2>
    %300 = cmpi ne, %296#1, %299 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i2>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer107"} : <i1>
    %302:5 = fork [5] %301 {handshake.bb = 11 : ui32, handshake.name = "fork57"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %302#1, %293 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %303 = constant %298#1 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %302#4, %303 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %304 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %302#0, %296#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i2>
    sink %falseResult_89 {handshake.name = "sink25"} : <i2>
    %trueResult_90, %falseResult_91 = cond_br %302#2, %298#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %305 = buffer %292, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer105"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %302#3, %305 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %306 = buffer %trueResult_84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer108"} : <i32>
    %307 = mux %317#1 [%306, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer109"} : <i32>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer110"} : <i32>
    %310:2 = fork [2] %309 {handshake.bb = 12 : ui32, handshake.name = "fork58"} : <i32>
    %311 = mux %317#2 [%304, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %312 = mux %317#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i2>, <i2>] to <i2>
    %313 = buffer %312, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer113"} : <i2>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer114"} : <i2>
    %315:2 = fork [2] %314 {handshake.bb = 12 : ui32, handshake.name = "fork59"} : <i2>
    %316 = extui %315#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %317:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork60"} : <i1>
    %318 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %319 = constant %318 {handshake.bb = 12 : ui32, handshake.name = "constant35", value = 40503 : i32} : <>, <i32>
    %320 = source {handshake.bb = 12 : ui32, handshake.name = "source21"} : <>
    %321 = constant %320 {handshake.bb = 12 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %322 = source {handshake.bb = 12 : ui32, handshake.name = "source22"} : <>
    %323 = constant %322 {handshake.bb = 12 : ui32, handshake.name = "constant37", value = 3 : i32} : <>, <i32>
    %324 = shrui %310#1, %323 {handshake.bb = 12 : ui32, handshake.name = "shrui5"} : <i32>
    %325 = xori %310#0, %324 {handshake.bb = 12 : ui32, handshake.name = "xori9"} : <i32>
    %326 = buffer %325, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer117"} : <i32>
    %327 = addi %326, %319 {handshake.bb = 12 : ui32, handshake.name = "addi20"} : <i32>
    %328 = buffer %311, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer111"} : <i32>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer112"} : <i32>
    %330 = addi %329, %321 {handshake.bb = 12 : ui32, handshake.name = "addi21"} : <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer119"} : <i32>
    %332:2 = fork [2] %331 {handshake.bb = 12 : ui32, handshake.name = "fork61"} : <i32>
    %333 = cmpi ne, %332#1, %316 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %334 = buffer %333, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer121"} : <i1>
    %335:4 = fork [4] %334 {handshake.bb = 12 : ui32, handshake.name = "fork62"} : <i1>
    %336 = buffer %327, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer118"} : <i32>
    %trueResult_96, %falseResult_97 = cond_br %335#3, %336 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %337 = buffer %332#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer120"} : <i32>
    %trueResult_98, %falseResult_99 = cond_br %335#2, %337 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %338 = buffer %315#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer115"} : <i2>
    %trueResult_100, %falseResult_101 = cond_br %335#0, %338 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i2>
    sink %falseResult_101 {handshake.name = "sink28"} : <i2>
    %339 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer116"} : <>
    %trueResult_102, %falseResult_103 = cond_br %335#1, %339 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %340 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %340, %0#0 : <i32>, <>
  }
}

