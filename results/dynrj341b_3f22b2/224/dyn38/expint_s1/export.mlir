module {
  handshake.func @expint(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [8 : ui32, 11 : ui32, 6 : ui32], "1" = [9 : ui32], "2" = [3 : ui32, 2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork2"} : <i32>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %4 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 1 : i64} : <>, <i64>
    %7 = addi %2#1, %4 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %8 = cmpi sgt, %1#1, %6 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer129"} : <i1>
    %10:4 = fork [4] %9 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %10#3, %2#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %10#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %10#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %10#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %11 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer132"} : <i64>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %13:4 = fork [4] %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer131"} : <i32>
    %15 = extsi %14 {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i32> to <i64>
    %16 = addi %15, %12#1 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %17 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %18 = extui %17 {handshake.bb = 3 : ui32, handshake.name = "extui1"} : <i1> to <i7>
    %19 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -3554432 : i23} : <>, <i23>
    %20 = extsi %19 {handshake.bb = 1 : ui32, handshake.name = "extsi6"} : <i23> to <i25>
    %21 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i25> to <i64>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %23 = constant %13#2 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -97152 : i18} : <>, <i18>
    %24 = extsi %23 {handshake.bb = 1 : ui32, handshake.name = "extsi7"} : <i18> to <i21>
    %25 = extui %24 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i21> to <i32>
    %26 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i8>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %28 = trunci %27#0 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %29:2 = fork [2] %falseResult_29 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 101 : i8} : <>, <i8>
    %32 = cmpi ult, %27#1, %31 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %33:9 = fork [9] %32 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %33#0, %28 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_7 {handshake.name = "sink2"} : <i7>
    %34 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i64>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i64>
    %36 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %36, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %falseResult_9 {handshake.name = "sink3"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %33#2, %falseResult_35 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %33#3, %falseResult_33 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink5"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %33#4, %falseResult_31 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_15 {handshake.name = "sink6"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %33#5, %falseResult_27 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink7"} : <i64>
    %37 = buffer %falseResult_39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i32>
    %38 = buffer %33#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %38, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %33#7, %29#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %39 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %33#8, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_22 {handshake.name = "sink9"} : <i1>
    %40 = extui %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %41 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i7>
    %42 = mux %71#0 [%18, %41] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i7>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i7>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %46 = extui %45#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %47 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i8} : <>, <i8>
    %48 = extui %45#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %50 = buffer %71#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i1>
    %51 = mux %50 [%22#0, %trueResult_8] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %52 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i64>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i64>
    %54 = mux %71#2 [%16, %53] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %55 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i32>
    %57 = buffer %71#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i1>
    %58 = mux %57 [%25, %56] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i64>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i64>
    %61 = mux %71#4 [%22#1, %60] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %62 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i64>
    %64 = mux %71#5 [%12#0, %63] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %65 = mux %71#6 [%trueResult_2, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %69 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <>
    %result, %index = control_merge [%13#3, %70]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %71:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %83 = addi %68#1, %49#0 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %84 = muli %49#1, %83 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %85 = subi %77, %84 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %88 = extsi %87#1 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %89 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i64>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i64>
    %91 = addi %90, %75 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %92:3 = fork [3] %91 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %93 = buffer %61, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i64>
    %94 = muli %93, %88 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %95 = addi %94, %92#2 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer115"} : <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i64>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %99 = shli %98#1, %80 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %100 = shli %98#0, %82 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %101 = addi %99, %100 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i64>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i64>
    %104:2 = fork [2] %103 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %105 = divsi %87#0, %58 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i32>
    %107 = extsi %106 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %108 = buffer %92#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i64>
    %109 = addi %108, %107 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %110:2 = fork [2] %109 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %111 = muli %110#1, %104#1 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %112:2 = fork [2] %111 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %113 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i64>
    %114 = buffer %112#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i64>
    %116 = muli %113, %115 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %117 = cmpi slt, %112#0, %73 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer123"} : <i1>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer124"} : <i1>
    %120:8 = fork [8] %119 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %121 = addi %46, %47 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i8>
    %122 = trunci %110#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %123 = buffer %120#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer125"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %123, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %124 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i64>
    %trueResult_26, %falseResult_27 = cond_br %120#6, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %125 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <>
    %trueResult_28, %falseResult_29 = cond_br %120#5, %125 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %126 = buffer %104#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <i64>
    %trueResult_30, %falseResult_31 = cond_br %120#4, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink10"} : <i64>
    %127 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer127"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer128"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %120#3, %128 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink11"} : <i32>
    %129 = buffer %92#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer113"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %120#2, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink12"} : <i64>
    %130 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer126"} : <i8>
    %trueResult_36, %falseResult_37 = cond_br %120#0, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_36 {handshake.name = "sink13"} : <i8>
    %131 = buffer %68#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %120#1, %131 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink14"} : <i32>
    %132 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %133 = constant %132 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %134 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %135 = constant %134 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %136 = muli %trueResult_24, %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %137 = subi %135, %136 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer133"} : <i64>
    %139:2 = fork [2] %138 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %140 = shrui %139#1, %133 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %141 = xori %140, %139#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer134"} : <i64>
    %143 = trunci %142 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %144:2 = fork [2] %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i64>
    %145 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer130"} : <i32>
    %146:2 = fork [2] %145 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %147:3 = fork [3] %falseResult_5 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %148 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %149 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %150 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %151 = constant %150 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %152:2 = fork [2] %151 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %153 = cmpi eq, %146#1, %152#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %154 = constant %149 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %155 = constant %148 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %156 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer136"} : <i1>
    %157 = select %156[%154, %155] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i10>
    %158 = trunci %144#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %159 = subi %152#0, %158 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %160 = extui %157 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %161 = constant %147#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %162 = extui %161 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %163 = constant %147#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %164 = extui %163 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %165 = buffer %190#1, bufferType = FIFO_BREAK_NONE, numSlots = 14, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer9"} : <i1>
    %166 = mux %165 [%160, %trueResult_104] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %167 = mux %190#0 [%162, %trueResult_106] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer0"} : <i7>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer1"} : <i7>
    %170:2 = fork [2] %169 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i7>
    %171 = extui %170#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %172:2 = fork [2] %171 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %173 = buffer %190#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer10"} : <i1>
    %174 = buffer %173, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer11"} : <i1>
    %175 = buffer %trueResult_108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i64>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i64>
    %177 = mux %174 [%164, %176] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %178 = mux %190#3 [%falseResult, %trueResult_110] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %179 = buffer %190#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <i1>
    %180 = buffer %trueResult_112, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i64>
    %181 = mux %179 [%144#0, %180] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %182 = mux %190#5 [%146#0, %trueResult_114] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer4"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer5"} : <i32>
    %185:2 = fork [2] %184 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %186 = mux %190#6 [%159, %trueResult_116] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer6"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer7"} : <i32>
    %189:2 = fork [2] %188 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %result_40, %index_41 = control_merge [%147#2, %trueResult_118]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %190:7 = fork [7] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %191 = divsi %189#1, %172#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %192 = extsi %191 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %193 = muli %177, %192 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %194 = cmpi eq, %172#1, %185#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %195:8 = fork [8] %194 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %196 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer2"} : <i32>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %195#7, %197 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %195#6, %181 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %trueResult_46, %falseResult_47 = cond_br %195#5, %185#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %198 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %199 = buffer %195#4, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %199, %189#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %200 = buffer %195#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i1>
    %201 = buffer %200, bufferType = FIFO_BREAK_NONE, numSlots = 13, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %201, %166 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %trueResult_52, %falseResult_53 = cond_br %195#0, %170#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i7>
    %202 = buffer %195#2, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %202, %193 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %203 = buffer %result_40, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_56, %falseResult_57 = cond_br %195#1, %203 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %204:2 = fork [2] %trueResult_42 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %205:4 = fork [4] %trueResult_56 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <>
    %206 = constant %205#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %207 = cmpi sgt, %204#1, %206 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer137"} : <i1>
    %209:10 = fork [10] %208 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %210 = constant %205#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_58, %falseResult_59 = cond_br %209#2, %210 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %211 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer138"} : <i1>
    %212 = extsi %211 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %213 = extsi %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %214 = extui %212 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %215 = extui %213 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %216 = constant %205#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %209#3, %216 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %217 = extui %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %209#9, %204#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %209#8, %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_66, %falseResult_67 = cond_br %209#0, %198 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i7>
    %trueResult_68, %falseResult_69 = cond_br %209#7, %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %209#6, %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_72, %falseResult_73 = cond_br %209#1, %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i7>
    %trueResult_74, %falseResult_75 = cond_br %209#5, %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %209#4, %205#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %218 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer17"} : <i32>
    %219 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer18"} : <i64>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer19"} : <i64>
    %221 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer20"} : <i32>
    %222:2 = fork [2] %221 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %223 = buffer %falseResult_49, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer21"} : <i32>
    %224 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer22"} : <i64>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer23"} : <i64>
    %226 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer28"} : <i7>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer29"} : <i7>
    %228:2 = fork [2] %227 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i7>
    %229 = extui %228#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %230 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer24"} : <i64>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer25"} : <i64>
    %232:2 = fork [2] %231 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i64>
    %233 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer26"} : <>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer27"} : <>
    %235 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %236 = constant %235 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %237 = trunci %232#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %238 = subi %236, %237 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %239 = subi %229, %222#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer30"} : <i32>
    %241 = buffer %240, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer31"} : <i32>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer32"} : <i32>
    %243 = divsi %238, %242 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %244 = extsi %243 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %245 = mux %261#2 [%215, %trueResult_80] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %246 = mux %261#3 [%217, %trueResult_82] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer60"} : <i32>
    %248:2 = fork [2] %247 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %249 = mux %261#4 [%trueResult_62, %trueResult_84] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer61"} : <i32>
    %251:2 = fork [2] %250 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %252 = mux %261#5 [%trueResult_64, %trueResult_86] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %253 = mux %261#0 [%trueResult_66, %trueResult_88] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer65"} : <i7>
    %255:2 = fork [2] %254 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i7>
    %256 = extui %255#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %257 = mux %261#6 [%trueResult_68, %trueResult_90] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %258 = mux %261#7 [%trueResult_70, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %259 = mux %261#1 [%trueResult_72, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %260 = mux %261#8 [%trueResult_74, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_78, %index_79 = control_merge [%trueResult_76, %trueResult_98]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %261:9 = fork [9] %index_79 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i1>
    %262 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %263 = constant %262 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %264 = addi %248#1, %256 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %265 = extsi %264 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %266 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer59"} : <i64>
    %267 = addi %266, %265 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %268 = addi %248#0, %263 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %270 = cmpi slt, %269#1, %251#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer80"} : <i1>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer81"} : <i1>
    %273:10 = fork [10] %272 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %274 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer77"} : <i64>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer78"} : <i64>
    %trueResult_80, %falseResult_81 = cond_br %273#9, %275 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %276 = buffer %269#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer79"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %273#8, %276 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink20"} : <i32>
    %277 = buffer %251#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer62"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %273#7, %277 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %278 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer63"} : <i64>
    %279 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer64"} : <i64>
    %trueResult_86, %falseResult_87 = cond_br %273#6, %279 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %280 = buffer %255#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer66"} : <i7>
    %trueResult_88, %falseResult_89 = cond_br %273#0, %280 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i7>
    %281 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer67"} : <i32>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %273#5, %282 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %283 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer69"} : <i64>
    %284 = buffer %283, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer70"} : <i64>
    %trueResult_92, %falseResult_93 = cond_br %273#4, %284 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %285 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer71"} : <i7>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer72"} : <i7>
    %trueResult_94, %falseResult_95 = cond_br %273#1, %286 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    %287 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer73"} : <i64>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer74"} : <i64>
    %trueResult_96, %falseResult_97 = cond_br %273#3, %288 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %289 = buffer %result_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer75"} : <>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer76"} : <>
    %trueResult_98, %falseResult_99 = cond_br %273#2, %290 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %291 = mux %310#2 [%214, %falseResult_81] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %292 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer139"} : <i32>
    %293 = mux %310#3 [%292, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %294 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer140"} : <i64>
    %295 = mux %310#4 [%294, %falseResult_87] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer147"} : <i64>
    %297:4 = fork [4] %296 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i64>
    %298 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer141"} : <i7>
    %299 = mux %310#0 [%298, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %300 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer142"} : <i32>
    %301 = mux %310#5 [%300, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %302 = buffer %falseResult_71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer143"} : <i64>
    %303 = mux %310#6 [%302, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %304 = buffer %falseResult_73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer144"} : <i7>
    %305 = mux %310#1 [%304, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %306 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer145"} : <i64>
    %307 = mux %310#7 [%306, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %308:2 = fork [2] %307 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %result_100, %index_101 = control_merge [%falseResult_77, %falseResult_99]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %309 = buffer %index_101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer149"} : <i1>
    %310:8 = fork [8] %309 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i1>
    %311 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %312 = constant %311 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %313 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %314 = constant %313 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %315 = addi %297#3, %314 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %316 = muli %315, %297#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %317 = subi %312, %297#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer150"} : <i64>
    %319 = shli %316, %318 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %320 = buffer %308#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer148"} : <i64>
    %321 = buffer %319, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer151"} : <i64>
    %322 = muli %320, %321 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %323 = buffer %291, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer146"} : <i64>
    %324 = addi %323, %322 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %325 = extui %299 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %326 = buffer %341#1, bufferType = FIFO_BREAK_NONE, numSlots = 14, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer46"} : <i1>
    %327 = mux %326 [%244, %324] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %328 = mux %341#2 [%218, %293] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %329 = mux %341#3 [%220, %297#0] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %330 = mux %341#4 [%222#0, %325] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %331 = mux %341#5 [%223, %301] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %332 = buffer %341#6, bufferType = FIFO_BREAK_NONE, numSlots = 13, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer47"} : <i1>
    %333 = mux %332 [%225, %303] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %334 = mux %341#0 [%228#0, %305] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %335 = extui %334 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %336 = constant %342 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %337 = buffer %341#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer48"} : <i1>
    %338 = buffer %337, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer49"} : <i1>
    %339 = mux %338 [%232#0, %308#0] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %340 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer33"} : <>
    %result_102, %index_103 = control_merge [%340, %result_100]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %341:8 = fork [8] %index_103 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %342 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %343 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %344 = buffer %327, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer34"} : <i64>
    %345 = buffer %344, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer35"} : <i64>
    %346 = buffer %333, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer43"} : <i64>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer44"} : <i64>
    %348 = addi %347, %345 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %349 = addi %335, %336 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %350:2 = fork [2] %349 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i8>
    %351 = trunci %350#0 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %352 = constant %343 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %353 = cmpi ult, %350#1, %352 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer52"} : <i1>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer53"} : <i1>
    %356:8 = fork [8] %355 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i1>
    %357 = buffer %356#1, bufferType = FIFO_BREAK_NONE, numSlots = 14, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer54"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %357, %348 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %358 = buffer %351, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer50"} : <i7>
    %359 = buffer %358, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer51"} : <i7>
    %trueResult_106, %falseResult_107 = cond_br %356#0, %359 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i7>
    sink %falseResult_107 {handshake.name = "sink21"} : <i7>
    %360 = buffer %356#2, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer55"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %360, %339 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    sink %falseResult_109 {handshake.name = "sink22"} : <i64>
    %361 = buffer %328, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %356#3, %361 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_111 {handshake.name = "sink23"} : <i32>
    %362 = buffer %329, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer37"} : <i64>
    %363 = buffer %362, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer38"} : <i64>
    %trueResult_112, %falseResult_113 = cond_br %356#4, %363 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink24"} : <i64>
    %364 = buffer %330, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer39"} : <i32>
    %365 = buffer %364, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %356#5, %365 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink25"} : <i32>
    %366 = buffer %331, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer41"} : <i32>
    %367 = buffer %366, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer42"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %356#6, %367 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_117 {handshake.name = "sink26"} : <i32>
    %368 = buffer %result_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_118, %falseResult_119 = cond_br %356#7, %368 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %369 = mux %index_121 [%40, %falseResult_105] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %370 = buffer %369, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer152"} : <i64>
    %371:2 = fork [2] %370 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i64>
    %result_120, %index_121 = control_merge [%falseResult_21, %falseResult_119]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %372 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %373 = constant %372 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %374 = shrui %371#1, %373 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %375 = xori %371#0, %374 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %376 = trunci %375 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %377 = buffer %376, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer153"} : <i32>
    %378 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer135"} : <i32>
    %379 = mux %index_123 [%378, %377] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_122, %index_123 = control_merge [%trueResult_28, %result_120]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_122 {handshake.name = "sink27"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %379, %0#0 : <i32>, <>
  }
}

