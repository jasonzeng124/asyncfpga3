module {
  handshake.func @horner(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %11 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %12 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %20 = addi %9#2, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %21 = andi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %22 = cmpi ult, %20, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i1>
    %25:5 = fork [5] %24 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %26 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %25#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %27 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %29:3 = fork [3] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %30 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %25#4, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %25#0, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    %trueResult_12, %falseResult_13 = cond_br %25#3, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %25#2, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %32:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %33 = extui %32#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %34:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = -2 : i32} : <>, <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %40 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %42 = subi %falseResult_15, %41 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %45 = buffer %44#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %46 = addi %45, %36 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %47 = shrui %46, %39#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %48 = shli %47, %39#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %49 = constant %34#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %52 = mux %67#1 [%51#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %56 = mux %67#2 [%51#1, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = mux %67#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %60:3 = fork [3] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %61 = mux %67#0 [%32#0, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %62 = mux %67#4 [%44#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %66 = mux %67#5 [%48, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%34#1, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %67:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 90 : i32} : <>, <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %75 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %77 = muli %76, %60#2 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %78 = xori %55#2, %72#1 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %79 = addi %77, %78 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %80 = addi %55#1, %74 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %81 = buffer %60#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %82 = muli %79, %81 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %83 = xori %80, %72#0 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %84 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %86 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %88 = addi %85, %87 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %89 = addi %55#0, %69 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %91 = cmpi ne, %90#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %94:7 = fork [7] %93 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %95 = buffer %90#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %94#6, %95 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %94#5, %88 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %96 = buffer %60#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %94#4, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %97 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i1>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %94#0, %98 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    %99 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %94#3, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %100 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %94#2, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %102 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_28, %falseResult_29 = cond_br %94#1, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %104 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %105 = constant %104 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 2 : i32} : <>, <i32>
    %106 = addi %falseResult_27, %105 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %107:2 = fork [2] %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %108 = mux %117#1 [%29#0, %107#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %110 = mux %117#2 [%29#1, %109] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %111 = mux %117#3 [%29#2, %107#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %112 = mux %117#4 [%trueResult_8, %falseResult_21] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %113 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i1>
    %114 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i1>
    %115 = mux %117#0 [%113, %114] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i1>, <i1>] to <i1>
    %result_30, %index_31 = control_merge [%trueResult_12, %falseResult_29]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %116 = buffer %index_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i1>
    %117:5 = fork [5] %116 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i1>
    %118 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %119 = constant %118 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 90 : i32} : <>, <i32>
    %120 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %121 = constant %120 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %122 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i1>
    %123 = cmpi ne, %122, %121 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i1>
    %124 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %125 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %126 = muli %124, %125 {handshake.bb = 5 : ui32, handshake.name = "muli2"} : <i32>
    %127 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %128 = xori %127, %119 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %129 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %130 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i32>
    %131 = addi %129, %130 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %132 = select %123[%131, %108] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %135 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %136 = buffer %index_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i1>
    %137 = mux %136 [%135, %134] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%falseResult_3, %result_30]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink10"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %137, %0#1 : <i32>, <>
  }
}

