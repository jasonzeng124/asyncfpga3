module {
  handshake.func @expint(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64, "1" = 1.000000e+00 : f64, "2" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [8 : ui32, 11 : ui32, 6 : ui32], "1" = [9 : ui32], "2" = [3 : ui32, 2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork2"} : <i32>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %4 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 1 : i64} : <>, <i64>
    %7 = addi %2#1, %4 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %8 = cmpi sgt, %1#1, %6 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %9:4 = fork [4] %8 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %9#3, %2#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %9#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %9#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %9#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %10:2 = fork [2] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %11:4 = fork [4] %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %12 = extsi %trueResult {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i32> to <i64>
    %13 = addi %12, %10#1 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %14 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %15 = extui %14 {handshake.bb = 3 : ui32, handshake.name = "extui1"} : <i1> to <i7>
    %16 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -3554432 : i23} : <>, <i23>
    %17 = extsi %16 {handshake.bb = 1 : ui32, handshake.name = "extsi6"} : <i23> to <i25>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i25> to <i64>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %20 = constant %11#2 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -97152 : i18} : <>, <i18>
    %21 = extsi %20 {handshake.bb = 1 : ui32, handshake.name = "extsi7"} : <i18> to <i21>
    %22 = extui %21 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i21> to <i32>
    %23 = buffer %falseResult_31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i64>
    %24 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i64>
    %25 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i64>
    %26 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i8>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %28 = trunci %27#0 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %29 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i64>
    %30 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %31 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 101 : i8} : <>, <i8>
    %35 = cmpi ult, %27#1, %34 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %36:9 = fork [9] %35 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %36#0, %28 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_7 {handshake.name = "sink2"} : <i7>
    %trueResult_8, %falseResult_9 = cond_br %36#1, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %falseResult_9 {handshake.name = "sink3"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %36#2, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %36#3, %falseResult_33 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink5"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %36#4, %23 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_15 {handshake.name = "sink6"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %36#5, %29 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink7"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %36#6, %30 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %36#7, %32#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %37 = constant %32#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %36#8, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_22 {handshake.name = "sink9"} : <i1>
    %38 = extui %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %39 = mux %55#0 [%15, %trueResult_6] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i7>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %42 = extui %41#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %43 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i8} : <>, <i8>
    %44 = extui %41#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %46 = mux %55#1 [%19#0, %trueResult_8] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %47 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %48 = mux %55#2 [%13, %47] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %49 = mux %55#3 [%22, %trueResult_12] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %55#4 [%19#1, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %51 = mux %55#5 [%10#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %52 = mux %55#6 [%trueResult_2, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %result, %index = control_merge [%11#3, %trueResult_20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %67 = addi %54#1, %45#0 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %68 = muli %45#1, %67 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %69 = subi %61, %68 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %71 = extsi %70#1 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %72 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i64>
    %73 = addi %72, %59 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %74:3 = fork [3] %73 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %75 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %76 = muli %75, %71 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %77 = addi %76, %74#2 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %79 = shli %78#1, %64 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %80 = shli %78#0, %66 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %81 = addi %79, %80 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %83 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %84 = divsi %70#0, %83 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %85 = extsi %84 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %86 = addi %74#1, %85 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %88 = muli %87#1, %82#1 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %90 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i64>
    %91 = muli %90, %89#1 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %92 = cmpi slt, %89#0, %57 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %93:8 = fork [8] %92 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %94 = addi %42, %43 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i8>
    %95 = buffer %87#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %96 = trunci %95 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %trueResult_24, %falseResult_25 = cond_br %93#7, %91 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %97 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %trueResult_26, %falseResult_27 = cond_br %93#6, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_28, %falseResult_29 = cond_br %93#5, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %93#4, %82#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink10"} : <i64>
    %98 = buffer %93#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %98, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink11"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %93#2, %74#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink12"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %93#0, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_36 {handshake.name = "sink13"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %93#1, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink14"} : <i32>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %100 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %102 = constant %101 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %103 = muli %trueResult_24, %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %104 = subi %102, %103 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %105:2 = fork [2] %104 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %106 = shrui %105#1, %100 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %107 = xori %106, %105#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %108 = trunci %107 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %109:2 = fork [2] %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i64>
    %110:2 = fork [2] %falseResult_3 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %111:3 = fork [3] %falseResult_5 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %112 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %113 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %114 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %115 = constant %114 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %116:2 = fork [2] %115 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %117 = cmpi eq, %110#1, %116#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %118 = constant %113 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %119 = constant %112 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %120 = select %117[%118, %119] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i10>
    %121 = trunci %109#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %122 = subi %116#0, %121 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %123 = extui %120 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %124 = constant %111#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %125 = extui %124 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %126 = constant %111#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %127 = extui %126 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %128 = buffer %145#1, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i1>
    %129 = mux %128 [%123, %trueResult_104] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %130 = mux %145#0 [%125, %trueResult_106] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i7>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i7>
    %133 = extui %132#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %134:2 = fork [2] %133 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %135 = buffer %145#2, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i1>
    %136 = mux %135 [%127, %trueResult_108] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %137 = mux %145#3 [%falseResult, %trueResult_110] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = mux %145#4 [%109#0, %trueResult_112] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %139 = mux %145#5 [%110#0, %trueResult_114] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i32>
    %141:2 = fork [2] %140 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %142 = mux %145#6 [%122, %trueResult_116] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %result_40, %index_41 = control_merge [%111#2, %trueResult_118]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %145:7 = fork [7] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %146 = divsi %144#1, %134#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %147 = extsi %146 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %148 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i64>
    %149 = muli %148, %147 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %150 = cmpi eq, %134#1, %141#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %151:8 = fork [8] %150 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %152 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %153 = buffer %151#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %153, %152 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %154 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i64>
    %trueResult_44, %falseResult_45 = cond_br %151#6, %154 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %trueResult_46, %falseResult_47 = cond_br %151#5, %141#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %155 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %trueResult_48, %falseResult_49 = cond_br %151#4, %144#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %156 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i64>
    %157 = buffer %151#3, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %157, %156 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %trueResult_52, %falseResult_53 = cond_br %151#0, %132#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i7>
    %158 = buffer %151#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i1>
    %159 = buffer %158, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %159, %149 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %trueResult_56, %falseResult_57 = cond_br %151#1, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %160 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer30"} : <i32>
    %161:2 = fork [2] %160 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %162:4 = fork [4] %trueResult_56 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <>
    %163 = constant %162#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %164 = cmpi sgt, %161#1, %163 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %165:10 = fork [10] %164 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %166 = constant %162#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_58, %falseResult_59 = cond_br %165#2, %166 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %167 = extsi %falseResult_59 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %168 = extsi %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %169 = extui %167 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %170 = extui %168 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %171 = constant %162#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %165#3, %171 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %172 = extui %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %165#9, %161#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %165#8, %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_66, %falseResult_67 = cond_br %165#0, %155 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i7>
    %trueResult_68, %falseResult_69 = cond_br %165#7, %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %165#6, %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_72, %falseResult_73 = cond_br %165#1, %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i7>
    %trueResult_74, %falseResult_75 = cond_br %165#5, %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %165#4, %162#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %173:2 = fork [2] %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %174:2 = fork [2] %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i7>
    %175 = extui %174#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %176:2 = fork [2] %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i64>
    %177 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %178 = constant %177 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %179 = trunci %176#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %180 = subi %178, %179 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %181 = subi %175, %173#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %182 = buffer %181, bufferType = FIFO_BREAK_NONE, numSlots = 10, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer34"} : <i32>
    %183 = divsi %180, %182 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %184 = extsi %183 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %185 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer32"} : <i32>
    %186 = buffer %falseResult_49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer33"} : <i32>
    %187 = mux %208#2 [%170, %trueResult_80] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %188 = mux %208#3 [%172, %trueResult_82] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer38"} : <i32>
    %190 = buffer %189, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer39"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer40"} : <i32>
    %192:2 = fork [2] %191 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %193 = mux %208#4 [%trueResult_62, %trueResult_84] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer41"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer42"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %197 = mux %208#5 [%trueResult_64, %trueResult_86] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %198 = buffer %208#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer55"} : <i1>
    %199 = buffer %trueResult_88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer56"} : <i7>
    %200 = mux %198 [%trueResult_66, %199] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer45"} : <i7>
    %202:2 = fork [2] %201 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i7>
    %203 = extui %202#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %204 = mux %208#6 [%trueResult_68, %trueResult_90] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %205 = mux %208#7 [%trueResult_70, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %206 = mux %208#1 [%trueResult_72, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %207 = mux %208#8 [%trueResult_74, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_78, %index_79 = control_merge [%trueResult_76, %trueResult_98]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %208:9 = fork [9] %index_79 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i1>
    %209 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %210 = constant %209 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %211 = addi %192#1, %203 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %212 = extsi %211 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %213 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer36"} : <i64>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer37"} : <i64>
    %215 = addi %214, %212 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %216 = addi %192#0, %210 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %217:2 = fork [2] %216 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %218 = cmpi slt, %217#1, %196#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %219:10 = fork [10] %218 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %219#9, %215 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %trueResult_82, %falseResult_83 = cond_br %219#8, %217#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink20"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %219#7, %196#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %220 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer43"} : <i64>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer44"} : <i64>
    %trueResult_86, %falseResult_87 = cond_br %219#6, %221 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %trueResult_88, %falseResult_89 = cond_br %219#0, %202#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i7>
    %222 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer46"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer47"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %219#5, %223 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %224 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer48"} : <i64>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer49"} : <i64>
    %trueResult_92, %falseResult_93 = cond_br %219#4, %225 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %226 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer50"} : <i7>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer51"} : <i7>
    %trueResult_94, %falseResult_95 = cond_br %219#1, %227 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    %228 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer52"} : <i64>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer53"} : <i64>
    %trueResult_96, %falseResult_97 = cond_br %219#3, %229 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %230 = buffer %result_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer54"} : <>
    %trueResult_98, %falseResult_99 = cond_br %219#2, %230 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %231 = mux %244#2 [%169, %falseResult_81] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %232 = mux %244#3 [%falseResult_63, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %233 = mux %244#4 [%falseResult_65, %falseResult_87] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i64>
    %235:4 = fork [4] %234 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i64>
    %236 = mux %244#0 [%falseResult_67, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %237 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer31"} : <i32>
    %238 = mux %244#5 [%237, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %239 = mux %244#6 [%falseResult_71, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %240 = mux %244#1 [%falseResult_73, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %241 = mux %244#7 [%falseResult_75, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer63"} : <i64>
    %243:2 = fork [2] %242 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %result_100, %index_101 = control_merge [%falseResult_77, %falseResult_99]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %244:8 = fork [8] %index_101 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i1>
    %245 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %246 = constant %245 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %247 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %248 = constant %247 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %249 = addi %235#3, %248 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %250 = muli %249, %235#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %251 = subi %246, %235#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %252 = shli %250, %251 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %253 = muli %243#1, %252 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %254 = addi %231, %253 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %255 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <i32>
    %256 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <i7>
    %257 = extui %256 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %258 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i32>
    %259 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i64>
    %260 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer62"} : <i7>
    %261 = buffer %278#1, bufferType = FIFO_BREAK_NONE, numSlots = 19, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer75"} : <i1>
    %262 = mux %261 [%184, %254] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %263 = buffer %278#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer76"} : <i1>
    %264 = mux %263 [%185, %255] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %265 = mux %278#3 [%falseResult_45, %235#0] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %266 = buffer %173#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer35"} : <i32>
    %267 = mux %278#4 [%266, %257] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %268 = buffer %278#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer77"} : <i1>
    %269 = mux %268 [%186, %258] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %270 = buffer %278#6, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer78"} : <i1>
    %271 = mux %270 [%falseResult_51, %259] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %272 = mux %278#0 [%174#0, %260] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer72"} : <i7>
    %274 = extui %273 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %275 = constant %279 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %276 = buffer %278#7, bufferType = FIFO_BREAK_NONE, numSlots = 10, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer79"} : <i1>
    %277 = mux %276 [%176#0, %243#0] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_102, %index_103 = control_merge [%falseResult_57, %result_100]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %278:8 = fork [8] %index_103 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %279 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %280 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %281 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer70"} : <i64>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer71"} : <i64>
    %283 = addi %282, %262 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %284 = addi %274, %275 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %285:2 = fork [2] %284 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i8>
    %286 = buffer %285#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer80"} : <i8>
    %287 = trunci %286 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %288 = constant %280 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %289 = cmpi ult, %285#1, %288 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %290 = buffer %289, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer81"} : <i1>
    %291:8 = fork [8] %290 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i1>
    %292 = buffer %291#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer82"} : <i1>
    %293 = buffer %292, bufferType = FIFO_BREAK_NONE, numSlots = 17, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %293, %283 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %trueResult_106, %falseResult_107 = cond_br %291#0, %287 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i7>
    sink %falseResult_107 {handshake.name = "sink21"} : <i7>
    %294 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer73"} : <i64>
    %295 = buffer %291#2, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer84"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %295, %294 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    sink %falseResult_109 {handshake.name = "sink22"} : <i64>
    %296 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %291#3, %296 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_111 {handshake.name = "sink23"} : <i32>
    %297 = buffer %265, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer65"} : <i64>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer66"} : <i64>
    %trueResult_112, %falseResult_113 = cond_br %291#4, %298 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink24"} : <i64>
    %299 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer67"} : <i32>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %291#5, %300 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink25"} : <i32>
    %301 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer69"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %291#6, %301 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_117 {handshake.name = "sink26"} : <i32>
    %302 = buffer %result_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer74"} : <>
    %trueResult_118, %falseResult_119 = cond_br %291#7, %302 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %303 = mux %index_121 [%38, %falseResult_105] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %304:2 = fork [2] %303 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i64>
    %result_120, %index_121 = control_merge [%falseResult_21, %falseResult_119]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %305 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %306 = constant %305 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %307 = shrui %304#1, %306 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %308 = xori %304#0, %307 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %309 = trunci %308 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %310 = mux %index_123 [%108, %309] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_122, %index_123 = control_merge [%trueResult_28, %result_120]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_122 {handshake.name = "sink27"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %310, %0#0 : <i32>, <>
  }
}

