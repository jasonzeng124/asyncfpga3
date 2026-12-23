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
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer131"} : <i1>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer132"} : <i1>
    %11:4 = fork [4] %10 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %11#3, %2#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %11#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %11#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %11#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %12:2 = fork [2] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %13:4 = fork [4] %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = extsi %trueResult {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i32> to <i64>
    %15 = addi %14, %12#1 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %16 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %17 = extui %16 {handshake.bb = 3 : ui32, handshake.name = "extui1"} : <i1> to <i7>
    %18 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -3554432 : i23} : <>, <i23>
    %19 = extsi %18 {handshake.bb = 1 : ui32, handshake.name = "extsi6"} : <i23> to <i25>
    %20 = extui %19 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i25> to <i64>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %22 = constant %13#2 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -97152 : i18} : <>, <i18>
    %23 = extsi %22 {handshake.bb = 1 : ui32, handshake.name = "extsi7"} : <i18> to <i21>
    %24 = extui %23 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i21> to <i32>
    %25 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer129"} : <i64>
    %26:2 = fork [2] %falseResult_37 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %27 = trunci %26#0 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %28 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer130"} : <i32>
    %29:2 = fork [2] %falseResult_29 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 101 : i8} : <>, <i8>
    %32 = cmpi ult, %26#1, %31 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i1>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i1>
    %35:9 = fork [9] %34 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %36 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i7>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i7>
    %trueResult_6, %falseResult_7 = cond_br %35#0, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_7 {handshake.name = "sink2"} : <i7>
    %38 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i64>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i64>
    %40 = buffer %35#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %40, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %falseResult_9 {handshake.name = "sink3"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %35#2, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %41 = buffer %falseResult_33, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %35#3, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink5"} : <i32>
    %42 = buffer %falseResult_31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %35#4, %42 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_15 {handshake.name = "sink6"} : <i64>
    %43 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %35#5, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink7"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %35#6, %28 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %45 = buffer %29#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <>
    %trueResult_20, %falseResult_21 = cond_br %35#7, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %47 = buffer %29#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %35#8, %48 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_22 {handshake.name = "sink9"} : <i1>
    %49 = extui %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %50 = mux %69#0 [%17, %trueResult_6] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i7>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i7>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %54 = extui %53#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %55 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i8} : <>, <i8>
    %56 = extui %53#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %58 = buffer %69#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i1>
    %59 = mux %58 [%21#0, %trueResult_8] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %60 = mux %69#2 [%15, %trueResult_10] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %61 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %62 = buffer %69#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i1>
    %63 = mux %62 [%24, %61] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = mux %69#4 [%21#1, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %65 = mux %69#5 [%12#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %66 = mux %69#6 [%trueResult_2, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%13#3, %trueResult_20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %69:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %81 = addi %68#1, %57#0 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %82 = muli %57#1, %81 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i32>
    %84 = subi %75, %83 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %86 = extsi %85#1 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %87 = addi %60, %73 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer113"} : <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i64>
    %90:3 = fork [3] %89 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %91 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i64>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i64>
    %93 = muli %92, %86 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %94 = addi %93, %90#2 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i64>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i64>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %98 = shli %97#1, %78 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %99 = shli %97#0, %80 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %100 = addi %98, %99 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <i64>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %103 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i32>
    %104 = divsi %85#0, %103 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %105 = extsi %104 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %106 = buffer %90#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer116"} : <i64>
    %107 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i64>
    %108 = addi %106, %107 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %110 = muli %109#1, %102#1 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %112 = buffer %111#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer123"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer124"} : <i64>
    %114 = muli %59, %113 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %115 = cmpi slt, %111#0, %71 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer125"} : <i1>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer126"} : <i1>
    %118:8 = fork [8] %117 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %119 = addi %54, %55 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i8>
    %120 = buffer %109#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i64>
    %121 = trunci %120 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %122 = buffer %118#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer127"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %122, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %123 = buffer %65, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i64>
    %trueResult_26, %falseResult_27 = cond_br %118#6, %123 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %124 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <>
    %trueResult_28, %falseResult_29 = cond_br %118#5, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %125 = buffer %102#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i64>
    %trueResult_30, %falseResult_31 = cond_br %118#4, %125 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink10"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %118#3, %121 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink11"} : <i32>
    %126 = buffer %90#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer115"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %118#2, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink12"} : <i64>
    %127 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer128"} : <i8>
    %trueResult_36, %falseResult_37 = cond_br %118#0, %127 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_36 {handshake.name = "sink13"} : <i8>
    %128 = buffer %68#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %118#1, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink14"} : <i32>
    %130 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %131 = constant %130 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %132 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %133 = constant %132 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %134 = muli %trueResult_24, %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %135 = subi %133, %134 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer133"} : <i64>
    %137:2 = fork [2] %136 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %138 = shrui %137#1, %131 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %139 = xori %138, %137#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %140 = trunci %139 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %141:2 = fork [2] %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i64>
    %142:2 = fork [2] %falseResult_3 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %143:3 = fork [3] %falseResult_5 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %144 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %145 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %146 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %147 = constant %146 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %148:2 = fork [2] %147 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %149 = cmpi eq, %142#1, %148#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %150 = constant %145 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %151 = constant %144 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %152 = select %149[%150, %151] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i10>
    %153 = trunci %141#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %154 = subi %148#0, %153 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %155 = extui %152 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %156 = constant %143#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %157 = extui %156 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %158 = constant %143#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %159 = extui %158 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %160 = buffer %187#1, bufferType = FIFO_BREAK_NONE, numSlots = 15, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer9"} : <i1>
    %161 = mux %160 [%155, %trueResult_104] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %162 = buffer %trueResult_106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i7>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i7>
    %164 = mux %187#0 [%157, %163] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %165:2 = fork [2] %164 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i7>
    %166 = extui %165#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %167:2 = fork [2] %166 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %168 = buffer %187#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer10"} : <i1>
    %169 = buffer %168, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer11"} : <i1>
    %170 = mux %169 [%159, %trueResult_108] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %171 = buffer %187#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <i1>
    %172 = buffer %trueResult_110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %174 = mux %171 [%falseResult, %173] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %175 = buffer %trueResult_112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i64>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i64>
    %177 = mux %187#4 [%141#0, %176] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %178 = buffer %trueResult_114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <i32>
    %179 = mux %187#5 [%142#0, %178] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer5"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %182 = buffer %trueResult_116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <i32>
    %183 = mux %187#6 [%154, %182] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %184:2 = fork [2] %183 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %185 = buffer %trueResult_118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer62"} : <>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer63"} : <>
    %result_40, %index_41 = control_merge [%143#2, %186]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %187:7 = fork [7] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %188 = divsi %184#1, %167#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer14"} : <i32>
    %191 = extsi %190 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %192 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer2"} : <i64>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer3"} : <i64>
    %194 = muli %193, %191 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %195 = cmpi eq, %167#1, %181#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i1>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i1>
    %198:8 = fork [8] %197 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %198#7, %174 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %199 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer4"} : <i64>
    %trueResult_44, %falseResult_45 = cond_br %198#6, %199 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %200 = buffer %181#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %198#5, %200 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %201 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %202 = buffer %184#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %198#4, %202 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %203 = buffer %198#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i1>
    %204 = buffer %203, bufferType = FIFO_BREAK_NONE, numSlots = 12, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i1>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %205, %161 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %206 = buffer %165#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer0"} : <i7>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer1"} : <i7>
    %trueResult_52, %falseResult_53 = cond_br %198#0, %207 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i7>
    %208 = buffer %198#2, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %208, %194 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %209 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_56, %falseResult_57 = cond_br %198#1, %209 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %210:2 = fork [2] %trueResult_42 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %211:4 = fork [4] %trueResult_56 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <>
    %212 = constant %211#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %213 = cmpi sgt, %210#1, %212 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer135"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer136"} : <i1>
    %216:10 = fork [10] %215 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %217 = constant %211#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_58, %falseResult_59 = cond_br %216#2, %217 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %218 = extsi %falseResult_59 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %219 = extsi %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %220 = extui %218 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %221 = extui %219 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %222 = constant %211#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %216#3, %222 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %223 = extui %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %216#9, %210#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %216#8, %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_66, %falseResult_67 = cond_br %216#0, %201 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i7>
    %trueResult_68, %falseResult_69 = cond_br %216#7, %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %216#6, %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_72, %falseResult_73 = cond_br %216#1, %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i7>
    %trueResult_74, %falseResult_75 = cond_br %216#5, %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %216#4, %211#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %224 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer21"} : <i32>
    %225 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer25"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer26"} : <i32>
    %227:2 = fork [2] %226 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %228 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer22"} : <i64>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer23"} : <i64>
    %230 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer27"} : <i7>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer28"} : <i7>
    %232:2 = fork [2] %231 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i7>
    %233 = extui %232#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %234:2 = fork [2] %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i64>
    %235 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %236 = constant %235 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %237 = trunci %234#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %238 = subi %236, %237 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %239 = subi %233, %227#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer30"} : <i32>
    %241 = buffer %240, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer31"} : <i32>
    %242 = divsi %238, %241 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer32"} : <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer33"} : <i32>
    %245 = extsi %244 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %246 = buffer %falseResult_45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer24"} : <i64>
    %247 = buffer %234#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer29"} : <i64>
    %248 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer66"} : <i64>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer67"} : <i64>
    %250 = mux %281#2 [%221, %249] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %251 = buffer %trueResult_82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer68"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer69"} : <i32>
    %253 = mux %281#3 [%223, %252] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %254:2 = fork [2] %253 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %255 = buffer %trueResult_84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer70"} : <i32>
    %256 = mux %281#4 [%trueResult_62, %255] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer64"} : <i32>
    %258:2 = fork [2] %257 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %259 = buffer %trueResult_86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer71"} : <i64>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer72"} : <i64>
    %261 = mux %281#5 [%trueResult_64, %260] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %262 = buffer %trueResult_88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer73"} : <i7>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer74"} : <i7>
    %264 = mux %281#0 [%trueResult_66, %263] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %265:2 = fork [2] %264 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i7>
    %266 = extui %265#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %267 = buffer %trueResult_90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer75"} : <i32>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer76"} : <i32>
    %269 = mux %281#6 [%trueResult_68, %268] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %270 = buffer %trueResult_92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer77"} : <i64>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer78"} : <i64>
    %272 = mux %281#7 [%trueResult_70, %271] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %273 = buffer %trueResult_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer79"} : <i7>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer80"} : <i7>
    %275 = mux %281#1 [%trueResult_72, %274] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %276 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer81"} : <i64>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer82"} : <i64>
    %278 = mux %281#8 [%trueResult_74, %277] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %279 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer83"} : <>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer84"} : <>
    %result_78, %index_79 = control_merge [%trueResult_76, %280]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %281:9 = fork [9] %index_79 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i1>
    %282 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %283 = constant %282 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %284 = addi %254#1, %266 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %285 = extsi %284 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %286 = addi %250, %285 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %287 = addi %254#0, %283 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %288:2 = fork [2] %287 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %289 = buffer %288#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer65"} : <i32>
    %290 = cmpi slt, %289, %258#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %291:10 = fork [10] %290 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %291#9, %286 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %trueResult_82, %falseResult_83 = cond_br %291#8, %288#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink20"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %291#7, %258#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %291#6, %261 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %trueResult_88, %falseResult_89 = cond_br %291#0, %265#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i7>
    %trueResult_90, %falseResult_91 = cond_br %291#5, %269 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %trueResult_92, %falseResult_93 = cond_br %291#4, %272 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %trueResult_94, %falseResult_95 = cond_br %291#1, %275 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    %trueResult_96, %falseResult_97 = cond_br %291#3, %278 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %trueResult_98, %falseResult_99 = cond_br %291#2, %result_78 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %292 = mux %307#2 [%220, %falseResult_81] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %293 = mux %307#3 [%falseResult_63, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %294 = mux %307#4 [%falseResult_65, %falseResult_87] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %295 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer138"} : <i64>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer139"} : <i64>
    %297:4 = fork [4] %296 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i64>
    %298 = mux %307#0 [%falseResult_67, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %299 = mux %307#5 [%falseResult_69, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %300 = mux %307#6 [%falseResult_71, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %301 = mux %307#1 [%falseResult_73, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %302 = mux %307#7 [%falseResult_75, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %303 = buffer %302, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer140"} : <i64>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer141"} : <i64>
    %305:2 = fork [2] %304 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %306 = buffer %falseResult_77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer137"} : <>
    %result_100, %index_101 = control_merge [%306, %falseResult_99]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %307:8 = fork [8] %index_101 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i1>
    %308 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %309 = constant %308 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %310 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %311 = constant %310 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %312 = addi %297#3, %311 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %313 = muli %312, %297#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %314 = subi %309, %297#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %315 = shli %313, %314 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer142"} : <i64>
    %317 = muli %305#1, %316 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %318 = addi %292, %317 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %319 = extui %298 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %320 = buffer %340#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer39"} : <i1>
    %321 = buffer %320, bufferType = FIFO_BREAK_NONE, numSlots = 13, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer40"} : <i1>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer41"} : <i1>
    %323 = mux %322 [%245, %318] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %324 = mux %340#2 [%224, %293] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %325 = mux %340#3 [%246, %297#0] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %326 = mux %340#4 [%227#0, %319] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %327 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer34"} : <i32>
    %328 = mux %340#5 [%327, %299] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %329 = buffer %340#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer42"} : <i1>
    %330 = buffer %329, bufferType = FIFO_BREAK_NONE, numSlots = 13, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer43"} : <i1>
    %331 = mux %330 [%229, %300] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %332 = mux %340#0 [%232#0, %301] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %333 = extui %332 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %334 = constant %341 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %335 = buffer %340#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer44"} : <i1>
    %336 = buffer %335, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer45"} : <i1>
    %337 = mux %336 [%247, %305#0] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %338 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer35"} : <>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer36"} : <>
    %result_102, %index_103 = control_merge [%339, %result_100]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %340:8 = fork [8] %index_103 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %341 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %342 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %343 = buffer %331, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer38"} : <i64>
    %344 = addi %343, %323 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %345 = addi %333, %334 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %346:2 = fork [2] %345 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i8>
    %347 = trunci %346#0 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %348 = constant %342 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %349 = cmpi ult, %346#1, %348 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %350:8 = fork [8] %349 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i1>
    %351 = buffer %344, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer46"} : <i64>
    %352 = buffer %350#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer47"} : <i1>
    %353 = buffer %352, bufferType = FIFO_BREAK_NONE, numSlots = 13, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer48"} : <i1>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %354, %351 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %trueResult_106, %falseResult_107 = cond_br %350#0, %347 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i7>
    sink %falseResult_107 {handshake.name = "sink21"} : <i7>
    %355 = buffer %350#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer50"} : <i1>
    %356 = buffer %355, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %356, %337 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    sink %falseResult_109 {handshake.name = "sink22"} : <i64>
    %trueResult_110, %falseResult_111 = cond_br %350#3, %324 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_111 {handshake.name = "sink23"} : <i32>
    %trueResult_112, %falseResult_113 = cond_br %350#4, %325 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink24"} : <i64>
    %trueResult_114, %falseResult_115 = cond_br %350#5, %326 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink25"} : <i32>
    %357 = buffer %328, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer37"} : <i32>
    %358 = buffer %350#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer52"} : <i1>
    %359 = buffer %358, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer53"} : <i1>
    %trueResult_116, %falseResult_117 = cond_br %359, %357 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_117 {handshake.name = "sink26"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %350#7, %result_102 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %360 = mux %index_121 [%49, %falseResult_105] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %361:2 = fork [2] %360 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i64>
    %result_120, %index_121 = control_merge [%falseResult_21, %falseResult_119]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %362 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %363 = constant %362 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %364 = shrui %361#1, %363 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %365 = xori %361#0, %364 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %366 = trunci %365 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %367 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer134"} : <i32>
    %368 = buffer %366, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer143"} : <i32>
    %369 = mux %index_123 [%367, %368] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_122, %index_123 = control_merge [%trueResult_28, %result_120]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_122 {handshake.name = "sink27"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %369, %0#0 : <i32>, <>
  }
}

