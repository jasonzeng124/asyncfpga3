module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.33333332999999998 : f64, "2" = 1.000000e+00 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [3 : ui32], "2" = [12 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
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
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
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
    %19 = cmpi ult, %17, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %21:5 = fork [5] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %23 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %21#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %21#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %21#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %21#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %25:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %26 = extui %25#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %27:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -4 : i32} : <>, <i32>
    %33 = subi %falseResult_13, %26 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %36 = addi %35#1, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %37 = shrui %36, %30#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = shli %37, %30#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %39 = constant %27#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %41 = mux %58#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %45 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %46 = mux %58#2 [%40, %45] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %48:5 = fork [5] %47 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %49 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i2>
    %50 = mux %58#0 [%25#0, %49] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %51 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %52 = mux %58#3 [%35#0, %51] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %56 = mux %58#4 [%38, %55] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %result, %index = control_merge [%27#1, %57]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %65:4 = fork [4] %64 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %70 = shli %44#1, %65#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %71 = xori %44#0, %70 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %72 = buffer %48#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %73 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %74 = addi %73, %72 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %76 = addi %48#3, %62 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %77 = buffer %65#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %78 = shli %75#1, %77 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %79 = xori %75#0, %78 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %80 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %81 = addi %79, %80 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %83 = addi %48#2, %67 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %84 = buffer %65#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %85 = shli %82#1, %84 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %86 = xori %82#0, %85 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %87 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %88 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %89 = addi %88, %87 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %91 = addi %48#1, %69 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %92 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %93 = shli %90#1, %92 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %94 = xori %90#0, %93 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %95 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %96 = addi %94, %95 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %97 = addi %48#0, %60 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %99 = cmpi ne, %98#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %100:6 = fork [6] %99 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %101 = buffer %100#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %101, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %100#4, %98#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %102 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %100#0, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %100#3, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %103 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %100#2, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %100#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %104 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i32>
    %105 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i2>
    %106 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %107 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %108 = constant %107 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %109 = addi %106, %108 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %110:2 = fork [2] %104 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %111 = mux %117#1 [%24#0, %110#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = mux %117#2 [%trueResult_6, %110#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %113 = mux %117#3 [%24#1, %109] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %114 = mux %117#0 [%trueResult_8, %105] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i2>
    %116:2 = fork [2] %115 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i2>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %117:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %118 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <>
    %119:3 = fork [3] %118 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %120 = constant %119#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %121 = cmpi ne, %116#1, %120 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %122:6 = fork [6] %121 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %123 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %122#1, %123 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %124 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %122#2, %124 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %125 = constant %119#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %126 = buffer %122#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %126, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %127 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %122#0, %116#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink11"} : <i2>
    %128 = buffer %122#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %128, %119#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %122#4, %111 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %129 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i32>
    %130 = mux %144#1 [%trueResult_28, %129] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %133 = mux %144#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i32>
    %135:2 = fork [2] %134 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %136 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i32>
    %137 = mux %144#3 [%127, %136] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i2>
    %139 = mux %144#0 [%trueResult_34, %138] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i2>
    %141:2 = fork [2] %140 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %142 = extui %141#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %143 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <>
    %result_40, %index_41 = control_merge [%trueResult_36, %143]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %144:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %145 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %146 = constant %145 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %147:2 = fork [2] %146 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %148 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %149 = constant %148 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %150 = shli %132#1, %149 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %151 = xori %132#0, %150 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %152 = addi %151, %135#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %153 = buffer %135#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i32>
    %154 = buffer %147#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i32>
    %155 = addi %153, %154 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %156 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %157 = addi %156, %147#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %158 = buffer %157, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i32>
    %159:2 = fork [2] %158 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %160 = cmpi ne, %159#1, %142 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %161:5 = fork [5] %160 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %161#4, %152 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %162 = buffer %161#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %162, %155 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %161#2, %159#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %161#0, %141#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink15"} : <i2>
    %trueResult_50, %falseResult_51 = cond_br %161#1, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %163 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer34"} : <i32>
    %164 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer44"} : <i32>
    %165 = mux %index_53 [%falseResult, %163, %164] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer48"} : <i32>
    %167:2 = fork [2] %166 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i32>
    %168 = trunci %167#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %169 = constant %170 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %170 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %171 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %172 = andi %168, %169 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %173:2 = fork [2] %172 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i8>
    %174 = constant %171 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %175 = cmpi ugt, %173#1, %174 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %176:3 = fork [3] %175 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %176#1, %167#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %176#0, %173#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %176#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %177 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer50"} : <i8>
    %178:3 = fork [3] %177 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i8>
    %179 = extui %178#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %180 = constant %187 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %181 = trunci %178#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i2>
    %182 = constant %186#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i2} : <>, <i2>
    %183 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer51"} : <>
    %184:2 = fork [2] %183 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <>
    %185 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %186:2 = fork [2] %185 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <>
    %187 = source {handshake.bb = 8 : ui32, handshake.name = "source16"} : <>
    %188 = addi %179, %180 {handshake.bb = 8 : ui32, handshake.name = "addi14"} : <i10>
    %189 = andi %181, %182 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i2>
    %190 = constant %186#0 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 3 : i10} : <>, <i10>
    %191 = cmpi ult, %188, %190 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer52"} : <i1>
    %193:5 = fork [5] %192 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %194 = constant %184#0 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %193#3, %194 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %195 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %196 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %193#1, %196 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %193#4, %189 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i2>
    %trueResult_66, %falseResult_67 = cond_br %193#2, %184#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %193#0, %178#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %197 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %198:2 = fork [2] %falseResult_65 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i2>
    %199 = extui %198#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i2> to <i9>
    %200:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <>
    %201 = subi %197, %199 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %202 = constant %200#0 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %203 = extui %202 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %204 = buffer %trueResult_72, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer71"} : <i32>
    %205 = mux %217#2 [%203, %204] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %206 = mux %217#3 [%falseResult_63, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer54"} : <i32>
    %208:2 = fork [2] %207 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i32>
    %209 = mux %217#1 [%198#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %210 = buffer %217#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i1>
    %211 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer73"} : <i9>
    %212 = mux %210 [%201, %211] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <i9>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i9>
    %215:2 = fork [2] %214 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i9>
    %216 = extsi %215#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%200#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %217:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i1>
    %218 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %219 = constant %218 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 40503 : i32} : <>, <i32>
    %220:4 = fork [4] %219 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i32>
    %221 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %222 = constant %221 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %223 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %224 = constant %223 {handshake.bb = 10 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %225:4 = fork [4] %224 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %226 = shrui %208#1, %225#3 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %227 = xori %208#0, %226 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %228 = addi %227, %220#3 {handshake.bb = 10 : ui32, handshake.name = "addi15"} : <i32>
    %229:2 = fork [2] %228 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i32>
    %230 = shrui %229#1, %225#2 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %231 = buffer %229#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer66"} : <i32>
    %232 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer67"} : <i32>
    %233 = xori %231, %232 {handshake.bb = 10 : ui32, handshake.name = "xori6"} : <i32>
    %234 = buffer %220#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer63"} : <i32>
    %235 = addi %233, %234 {handshake.bb = 10 : ui32, handshake.name = "addi16"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer68"} : <i32>
    %237:2 = fork [2] %236 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i32>
    %238 = buffer %225#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer65"} : <i32>
    %239 = shrui %237#1, %238 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %240 = xori %237#0, %239 {handshake.bb = 10 : ui32, handshake.name = "xori7"} : <i32>
    %241 = buffer %220#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer62"} : <i32>
    %242 = addi %240, %241 {handshake.bb = 10 : ui32, handshake.name = "addi17"} : <i32>
    %243:2 = fork [2] %242 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %244 = buffer %225#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer64"} : <i32>
    %245 = shrui %243#1, %244 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %246 = xori %243#0, %245 {handshake.bb = 10 : ui32, handshake.name = "xori8"} : <i32>
    %247 = buffer %220#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i32>
    %248 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer69"} : <i32>
    %249 = addi %248, %247 {handshake.bb = 10 : ui32, handshake.name = "addi18"} : <i32>
    %250 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer53"} : <i32>
    %251 = addi %250, %222 {handshake.bb = 10 : ui32, handshake.name = "addi19"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer70"} : <i32>
    %253:2 = fork [2] %252 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %254 = cmpi ne, %253#1, %216 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %255:5 = fork [5] %254 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %255#4, %253#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %255#3, %249 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %256 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer72"} : <i32>
    %257:2 = fork [2] %256 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %258 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer55"} : <i2>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer56"} : <i2>
    %trueResult_76, %falseResult_77 = cond_br %255#1, %259 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i2>
    %trueResult_78, %falseResult_79 = cond_br %255#0, %215#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %260 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <>
    %trueResult_80, %falseResult_81 = cond_br %255#2, %260 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %261 = mux %267#1 [%195, %257#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %262 = mux %267#2 [%trueResult_62, %257#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %263 = mux %267#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i2>, <i2>] to <i2>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer75"} : <i2>
    %265:2 = fork [2] %264 {handshake.bb = 11 : ui32, handshake.name = "fork54"} : <i2>
    %266 = buffer %falseResult_81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer74"} : <>
    %result_82, %index_83 = control_merge [%trueResult_66, %266]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %267:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork55"} : <i1>
    %268:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork56"} : <>
    %269 = constant %268#0 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 0 : i2} : <>, <i2>
    %270 = cmpi ne, %265#1, %269 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i2>
    %271:5 = fork [5] %270 {handshake.bb = 11 : ui32, handshake.name = "fork57"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %271#1, %262 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %272 = constant %268#1 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %271#4, %272 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %273 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %271#0, %265#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i2>
    sink %falseResult_89 {handshake.name = "sink25"} : <i2>
    %trueResult_90, %falseResult_91 = cond_br %271#2, %268#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %271#3, %261 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %274 = buffer %285#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer81"} : <i1>
    %275 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer83"} : <i32>
    %276 = mux %274 [%trueResult_84, %275] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer76"} : <i32>
    %278:2 = fork [2] %277 {handshake.bb = 12 : ui32, handshake.name = "fork58"} : <i32>
    %279 = mux %285#2 [%273, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %280 = mux %285#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i2>, <i2>] to <i2>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer78"} : <i2>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer79"} : <i2>
    %283:2 = fork [2] %282 {handshake.bb = 12 : ui32, handshake.name = "fork59"} : <i2>
    %284 = extui %283#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %285:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork60"} : <i1>
    %286 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %287 = constant %286 {handshake.bb = 12 : ui32, handshake.name = "constant35", value = 40503 : i32} : <>, <i32>
    %288 = source {handshake.bb = 12 : ui32, handshake.name = "source21"} : <>
    %289 = constant %288 {handshake.bb = 12 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %290 = source {handshake.bb = 12 : ui32, handshake.name = "source22"} : <>
    %291 = constant %290 {handshake.bb = 12 : ui32, handshake.name = "constant37", value = 3 : i32} : <>, <i32>
    %292 = shrui %278#1, %291 {handshake.bb = 12 : ui32, handshake.name = "shrui5"} : <i32>
    %293 = xori %278#0, %292 {handshake.bb = 12 : ui32, handshake.name = "xori9"} : <i32>
    %294 = addi %293, %287 {handshake.bb = 12 : ui32, handshake.name = "addi20"} : <i32>
    %295 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer77"} : <i32>
    %296 = addi %295, %289 {handshake.bb = 12 : ui32, handshake.name = "addi21"} : <i32>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer82"} : <i32>
    %298:2 = fork [2] %297 {handshake.bb = 12 : ui32, handshake.name = "fork61"} : <i32>
    %299 = cmpi ne, %298#1, %284 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %300:4 = fork [4] %299 {handshake.bb = 12 : ui32, handshake.name = "fork62"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %300#3, %294 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %300#2, %298#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %300#0, %283#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i2>
    sink %falseResult_101 {handshake.name = "sink28"} : <i2>
    %301 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer80"} : <>
    %trueResult_102, %falseResult_103 = cond_br %300#1, %301 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %302 = buffer %falseResult_97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer84"} : <i32>
    %303 = mux %index_105 [%falseResult_55, %falseResult_93, %302] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %303, %0#0 : <i32>, <>
  }
}

