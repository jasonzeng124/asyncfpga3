module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 0.33333332999999998 : f64, "2" = 1.000000e+00 : f64, "3" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [10 : ui32], "1" = [3 : ui32], "2" = [12 : ui32], "3" = [6 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %6 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %16 = addi %7#2, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %18 = cmpi ult, %16, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19:5 = fork [5] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %20 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %19#1, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %21 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %19#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %19#0, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %19#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %19#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %23:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %24 = extui %23#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %25:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %27 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -4 : i32} : <>, <i32>
    %31 = subi %falseResult_13, %24 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %34 = addi %33#1, %30 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %35 = shrui %34, %28#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %36 = shli %35, %28#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %37 = constant %25#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %39 = mux %53#1 [%falseResult_7, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %42 = mux %53#2 [%38, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %45:5 = fork [5] %44 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %46 = mux %53#0 [%23#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %47 = buffer %53#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i1>
    %48 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %49 = mux %47 [%33#0, %48] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %52 = mux %53#4 [%36, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%25#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %53:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 7 : i32} : <>, <i32>
    %60:4 = fork [4] %59 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 2 : i32} : <>, <i32>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %65 = shli %41#1, %60#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %66 = xori %41#0, %65 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %68 = addi %67, %45#4 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %70 = addi %45#3, %57 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %71 = buffer %60#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %72 = shli %69#1, %71 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %73 = xori %69#0, %72 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %74 = addi %73, %70 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %76 = addi %45#2, %62 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %77 = buffer %60#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %78 = shli %75#1, %77 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %79 = xori %75#0, %78 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %80 = addi %79, %76 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %82 = addi %45#1, %64 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %83 = buffer %60#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %84 = shli %81#1, %83 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %85 = buffer %81#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %86 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %87 = xori %85, %86 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %88 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %89 = addi %87, %88 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %90 = addi %45#0, %55 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %92 = buffer %51#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %93 = buffer %91#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %94 = cmpi ne, %93, %92 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %95:6 = fork [6] %94 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %96 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %95#5, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %97 = buffer %91#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %95#4, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %98 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i2>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %95#0, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    %100 = buffer %51#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %95#3, %100 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %101 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %95#2, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %103 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_24, %falseResult_25 = cond_br %95#1, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %104 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %105 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %106 = constant %105 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %107 = addi %104, %106 {handshake.bb = 4 : ui32, handshake.name = "addi10"} : <i32>
    %108:2 = fork [2] %falseResult_15 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %109 = mux %114#1 [%22#0, %108#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %114#2 [%trueResult_6, %108#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %111 = mux %114#3 [%22#1, %107] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = mux %114#0 [%trueResult_8, %falseResult_19] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %113:2 = fork [2] %112 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i2>
    %result_26, %index_27 = control_merge [%trueResult_10, %falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %114:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %115:3 = fork [3] %result_26 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <>
    %116 = constant %115#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %117 = cmpi ne, %113#1, %116 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i2>
    %118:6 = fork [6] %117 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %118#1, %110 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %119 = buffer %118#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %119, %111 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %120 = constant %115#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %118#5, %120 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %121 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %118#0, %113#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink11"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %118#3, %115#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %122 = buffer %118#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %122, %109 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %123 = mux %138#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i32>
    %125:2 = fork [2] %124 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %126 = buffer %138#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i1>
    %127 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i32>
    %128 = mux %126 [%trueResult_30, %127] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %131 = mux %138#3 [%121, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %132 = mux %138#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i2>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i2>
    %135:2 = fork [2] %134 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i2>
    %136 = extui %135#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %137 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <>
    %result_40, %index_41 = control_merge [%137, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %138:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %139 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %140 = constant %139 {handshake.bb = 6 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %141:2 = fork [2] %140 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %142 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %143 = constant %142 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 7 : i32} : <>, <i32>
    %144 = shli %125#1, %143 {handshake.bb = 6 : ui32, handshake.name = "shli5"} : <i32>
    %145 = xori %125#0, %144 {handshake.bb = 6 : ui32, handshake.name = "xori4"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %147 = addi %146, %130#1 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %148 = addi %130#0, %141#1 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %149 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i32>
    %151 = addi %150, %141#0 {handshake.bb = 6 : ui32, handshake.name = "addi13"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %154 = cmpi ne, %153#1, %136 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %155:5 = fork [5] %154 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i1>
    %156 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %155#4, %156 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %155#3, %148 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %155#2, %153#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %155#0, %135#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink15"} : <i2>
    %157 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <>
    %trueResult_50, %falseResult_51 = cond_br %155#1, %157 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %158 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %159:2 = fork [2] %158 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i32>
    %160 = trunci %159#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %161 = constant %163 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %162 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer29"} : <>
    %result_52, %index_53 = control_merge [%falseResult_3, %162, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %163 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %164 = source {handshake.bb = 7 : ui32, handshake.name = "source14"} : <>
    %165 = andi %160, %161 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer42"} : <i8>
    %167:2 = fork [2] %166 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <i8>
    %168 = constant %164 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %169 = cmpi ugt, %167#1, %168 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %170:3 = fork [3] %169 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %170#1, %159#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %170#0, %167#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %trueResult_58, %falseResult_59 = cond_br %170#2, %result_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %171 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer43"} : <i8>
    %172:3 = fork [3] %171 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i8>
    %173 = extui %172#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %174 = constant %180 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %175 = trunci %172#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i2>
    %176 = constant %179#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i2} : <>, <i2>
    %177:2 = fork [2] %trueResult_58 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <>
    %178 = source {handshake.bb = 8 : ui32, handshake.name = "source15"} : <>
    %179:2 = fork [2] %178 {handshake.bb = 8 : ui32, handshake.name = "fork39"} : <>
    %180 = source {handshake.bb = 8 : ui32, handshake.name = "source16"} : <>
    %181 = addi %173, %174 {handshake.bb = 8 : ui32, handshake.name = "addi14"} : <i10>
    %182 = andi %175, %176 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i2>
    %183 = constant %179#0 {handshake.bb = 8 : ui32, handshake.name = "constant38", value = 3 : i10} : <>, <i10>
    %184 = cmpi ult, %181, %183 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %185:5 = fork [5] %184 {handshake.bb = 8 : ui32, handshake.name = "fork40"} : <i1>
    %186 = constant %177#0 {handshake.bb = 8 : ui32, handshake.name = "constant39", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %185#3, %186 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %187 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %185#1, %trueResult_54 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %185#4, %182 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i2>
    %trueResult_66, %falseResult_67 = cond_br %185#2, %177#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %188 = buffer %185#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %188, %172#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %189 = extui %falseResult_69 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %190 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer45"} : <i2>
    %191:2 = fork [2] %190 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i2>
    %192 = extui %191#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i2> to <i9>
    %193:2 = fork [2] %falseResult_67 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <>
    %194 = subi %189, %192 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %195 = constant %193#0 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = false} : <>, <i1>
    %196 = extui %195 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %197 = buffer %193#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer46"} : <>
    %198 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer62"} : <i32>
    %199 = mux %212#2 [%196, %198] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer47"} : <i32>
    %201 = mux %212#3 [%200, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer49"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 10 : ui32, handshake.name = "fork43"} : <i32>
    %204 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer63"} : <i2>
    %205 = mux %212#1 [%191#1, %204] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i2>, <i2>] to <i2>
    %206 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer65"} : <i9>
    %207 = mux %212#0 [%194, %206] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer51"} : <i9>
    %209:2 = fork [2] %208 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i9>
    %210 = extsi %209#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %211 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer66"} : <>
    %result_70, %index_71 = control_merge [%197, %211]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %212:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i1>
    %213 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %214 = constant %213 {handshake.bb = 10 : ui32, handshake.name = "constant31", value = 40503 : i32} : <>, <i32>
    %215:4 = fork [4] %214 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i32>
    %216 = source {handshake.bb = 10 : ui32, handshake.name = "source18"} : <>
    %217 = constant %216 {handshake.bb = 10 : ui32, handshake.name = "constant32", value = 4 : i32} : <>, <i32>
    %218 = source {handshake.bb = 10 : ui32, handshake.name = "source19"} : <>
    %219 = constant %218 {handshake.bb = 10 : ui32, handshake.name = "constant33", value = 3 : i32} : <>, <i32>
    %220:4 = fork [4] %219 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %221 = shrui %203#1, %220#3 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %222 = xori %203#0, %221 {handshake.bb = 10 : ui32, handshake.name = "xori5"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i32>
    %224 = addi %223, %215#3 {handshake.bb = 10 : ui32, handshake.name = "addi15"} : <i32>
    %225:2 = fork [2] %224 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i32>
    %226 = buffer %220#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <i32>
    %227 = shrui %225#1, %226 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %228 = xori %225#0, %227 {handshake.bb = 10 : ui32, handshake.name = "xori6"} : <i32>
    %229 = addi %228, %215#2 {handshake.bb = 10 : ui32, handshake.name = "addi16"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i32>
    %231 = buffer %220#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer56"} : <i32>
    %232 = shrui %230#1, %231 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %233 = xori %230#0, %232 {handshake.bb = 10 : ui32, handshake.name = "xori7"} : <i32>
    %234 = addi %233, %215#1 {handshake.bb = 10 : ui32, handshake.name = "addi17"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <i32>
    %236:2 = fork [2] %235 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %237 = buffer %220#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer55"} : <i32>
    %238 = shrui %236#1, %237 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %239 = xori %236#0, %238 {handshake.bb = 10 : ui32, handshake.name = "xori8"} : <i32>
    %240 = buffer %215#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer54"} : <i32>
    %241 = addi %239, %240 {handshake.bb = 10 : ui32, handshake.name = "addi18"} : <i32>
    %242 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer48"} : <i32>
    %243 = addi %242, %217 {handshake.bb = 10 : ui32, handshake.name = "addi19"} : <i32>
    %244:2 = fork [2] %243 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %245 = cmpi ne, %244#1, %210 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %246:5 = fork [5] %245 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %246#4, %244#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %247 = buffer %246#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %247, %241 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %248:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %249 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer50"} : <i2>
    %trueResult_76, %falseResult_77 = cond_br %246#1, %249 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i2>
    %250 = buffer %209#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer52"} : <i9>
    %trueResult_78, %falseResult_79 = cond_br %246#0, %250 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %251 = buffer %result_70, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer53"} : <>
    %252 = buffer %246#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %252, %251 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %253 = mux %258#1 [%187, %248#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %254 = mux %258#2 [%trueResult_62, %248#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %255 = buffer %falseResult_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer64"} : <i2>
    %256 = mux %258#0 [%trueResult_64, %255] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i2>, <i2>] to <i2>
    %257:2 = fork [2] %256 {handshake.bb = 11 : ui32, handshake.name = "fork54"} : <i2>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %258:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork55"} : <i1>
    %259:3 = fork [3] %result_82 {handshake.bb = 11 : ui32, handshake.name = "fork56"} : <>
    %260 = constant %259#0 {handshake.bb = 11 : ui32, handshake.name = "constant41", value = 0 : i2} : <>, <i2>
    %261 = buffer %257#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer68"} : <i2>
    %262 = cmpi ne, %261, %260 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i2>
    %263:5 = fork [5] %262 {handshake.bb = 11 : ui32, handshake.name = "fork57"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %263#1, %254 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %264 = constant %259#1 {handshake.bb = 11 : ui32, handshake.name = "constant42", value = false} : <>, <i1>
    %265 = buffer %263#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer69"} : <i1>
    %trueResult_86, %falseResult_87 = cond_br %265, %264 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %266 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %267 = buffer %257#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer67"} : <i2>
    %trueResult_88, %falseResult_89 = cond_br %263#0, %267 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i2>
    sink %falseResult_89 {handshake.name = "sink25"} : <i2>
    %trueResult_90, %falseResult_91 = cond_br %263#2, %259#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %263#3, %253 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %268 = buffer %trueResult_84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer70"} : <i32>
    %269 = buffer %283#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer76"} : <i1>
    %270 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer78"} : <i32>
    %271 = mux %269 [%268, %270] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer71"} : <i32>
    %273:2 = fork [2] %272 {handshake.bb = 12 : ui32, handshake.name = "fork58"} : <i32>
    %274 = buffer %283#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer77"} : <i1>
    %275 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer80"} : <i32>
    %276 = mux %274 [%266, %275] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %277 = buffer %283#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer75"} : <i1>
    %278 = buffer %trueResult_100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer81"} : <i2>
    %279 = mux %277 [%trueResult_88, %278] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i2>, <i2>] to <i2>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer73"} : <i2>
    %281:2 = fork [2] %280 {handshake.bb = 12 : ui32, handshake.name = "fork59"} : <i2>
    %282 = extui %281#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i2> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %283:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork60"} : <i1>
    %284 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %285 = constant %284 {handshake.bb = 12 : ui32, handshake.name = "constant35", value = 40503 : i32} : <>, <i32>
    %286 = source {handshake.bb = 12 : ui32, handshake.name = "source21"} : <>
    %287 = constant %286 {handshake.bb = 12 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %288 = source {handshake.bb = 12 : ui32, handshake.name = "source22"} : <>
    %289 = constant %288 {handshake.bb = 12 : ui32, handshake.name = "constant37", value = 3 : i32} : <>, <i32>
    %290 = shrui %273#1, %289 {handshake.bb = 12 : ui32, handshake.name = "shrui5"} : <i32>
    %291 = xori %273#0, %290 {handshake.bb = 12 : ui32, handshake.name = "xori9"} : <i32>
    %292 = addi %291, %285 {handshake.bb = 12 : ui32, handshake.name = "addi20"} : <i32>
    %293 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer72"} : <i32>
    %294 = addi %293, %287 {handshake.bb = 12 : ui32, handshake.name = "addi21"} : <i32>
    %295:2 = fork [2] %294 {handshake.bb = 12 : ui32, handshake.name = "fork61"} : <i32>
    %296 = cmpi ne, %295#1, %282 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %297:4 = fork [4] %296 {handshake.bb = 12 : ui32, handshake.name = "fork62"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %297#3, %292 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %297#2, %295#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %297#0, %281#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i2>
    sink %falseResult_101 {handshake.name = "sink28"} : <i2>
    %298 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer74"} : <>
    %trueResult_102, %falseResult_103 = cond_br %297#1, %298 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %299 = buffer %falseResult_97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer79"} : <i32>
    %300 = buffer %index_105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer82"} : <i2>
    %301 = mux %300 [%falseResult_55, %falseResult_93, %299] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    sink %result_104 {handshake.name = "sink29"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %301, %0#0 : <i32>, <>
  }
}

