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
    %23:2 = fork [2] %falseResult_37 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %24 = trunci %23#0 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %25 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i64>
    %26:2 = fork [2] %falseResult_29 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 101 : i8} : <>, <i8>
    %29 = cmpi ult, %23#1, %28 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %30:9 = fork [9] %29 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %31 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i7>
    %32 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %32, %31 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_7 {handshake.name = "sink2"} : <i7>
    %trueResult_8, %falseResult_9 = cond_br %30#1, %falseResult_25 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %falseResult_9 {handshake.name = "sink3"} : <i64>
    %33 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i64>
    %34 = buffer %30#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %34, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %35 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %36 = buffer %30#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %36, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink5"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %30#4, %falseResult_31 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_15 {handshake.name = "sink6"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %30#5, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink7"} : <i64>
    %trueResult_18, %falseResult_19 = cond_br %30#6, %falseResult_39 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %30#7, %26#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %37 = constant %26#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %30#8, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_22 {handshake.name = "sink9"} : <i1>
    %38 = extui %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %39 = mux %59#0 [%15, %trueResult_6] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i7>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %42 = extui %41#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %43 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i8} : <>, <i8>
    %44 = extui %41#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %46 = buffer %trueResult_8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %47 = mux %59#1 [%19#0, %46] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %48 = mux %59#2 [%13, %trueResult_10] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %49 = mux %59#3 [%22, %trueResult_12] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i64>
    %51 = mux %59#4 [%19#1, %50] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %52 = buffer %trueResult_16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i64>
    %53 = mux %59#5 [%10#0, %52] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %54 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %55 = mux %59#6 [%trueResult_2, %54] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %58 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %result, %index = control_merge [%11#3, %58]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %59:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %71 = addi %57#1, %45#0 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %72 = muli %45#1, %71 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %73 = subi %65, %72 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %75 = extsi %74#1 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %76 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %77 = addi %76, %63 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %78:3 = fork [3] %77 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %79 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i64>
    %80 = muli %79, %75 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %81 = addi %80, %78#2 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %83 = shli %82#1, %68 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %84 = shli %82#0, %70 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %85 = addi %83, %84 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %87 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %88 = divsi %74#0, %87 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %89 = extsi %88 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %90 = addi %78#1, %89 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %92 = muli %91#1, %86#1 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %94 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i64>
    %95 = muli %94, %93#1 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %96 = cmpi slt, %93#0, %61 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %97:8 = fork [8] %96 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %98 = addi %42, %43 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i8>
    %99 = trunci %91#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %trueResult_24, %falseResult_25 = cond_br %97#7, %95 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %100 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %trueResult_26, %falseResult_27 = cond_br %97#6, %100 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_28, %falseResult_29 = cond_br %97#5, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %97#4, %86#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink10"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %97#3, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink11"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %97#2, %78#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink12"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %97#0, %98 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_36 {handshake.name = "sink13"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %97#1, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink14"} : <i32>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %102 = constant %101 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %103 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %104 = constant %103 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %105 = muli %trueResult_24, %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %106 = subi %104, %105 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %107:2 = fork [2] %106 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %108 = shrui %107#1, %102 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %109 = xori %108, %107#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %110 = trunci %109 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %111:2 = fork [2] %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i64>
    %112:2 = fork [2] %falseResult_3 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %113:3 = fork [3] %falseResult_5 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %114 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %115 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %116 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %117 = constant %116 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %118:2 = fork [2] %117 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %119 = cmpi eq, %112#1, %118#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %120 = constant %115 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %121 = constant %114 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %122 = select %119[%120, %121] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i10>
    %123 = trunci %111#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %124 = subi %118#0, %123 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %125 = extui %122 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %126 = constant %113#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %127 = extui %126 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %128 = constant %113#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %129 = extui %128 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %130 = buffer %151#1, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <i1>
    %131 = mux %130 [%125, %trueResult_104] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %132 = mux %151#0 [%127, %trueResult_106] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i7>
    %134:2 = fork [2] %133 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i7>
    %135 = extui %134#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %136:2 = fork [2] %135 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %137 = buffer %151#2, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i1>
    %138 = mux %137 [%129, %trueResult_108] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %139 = buffer %trueResult_110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i32>
    %140 = mux %151#3 [%falseResult, %139] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %141 = buffer %trueResult_112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i64>
    %142 = mux %151#4 [%111#0, %141] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %143 = buffer %trueResult_114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i32>
    %144 = mux %151#5 [%112#0, %143] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i32>
    %146:2 = fork [2] %145 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %147 = buffer %trueResult_116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer83"} : <i32>
    %148 = mux %151#6 [%124, %147] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i32>
    %150:2 = fork [2] %149 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %result_40, %index_41 = control_merge [%113#2, %trueResult_118]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %151:7 = fork [7] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %152 = divsi %150#1, %136#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %153 = extsi %152 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %154 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i64>
    %155 = muli %154, %153 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %156 = cmpi eq, %136#1, %146#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %157:8 = fork [8] %156 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %158 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %157#7, %158 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %159 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i64>
    %trueResult_44, %falseResult_45 = cond_br %157#6, %159 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %trueResult_46, %falseResult_47 = cond_br %157#5, %146#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %160 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %trueResult_48, %falseResult_49 = cond_br %157#4, %150#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %161 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i64>
    %163 = buffer %157#3, bufferType = FIFO_BREAK_NONE, numSlots = 19, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %163, %162 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %trueResult_52, %falseResult_53 = cond_br %157#0, %134#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i7>
    %164 = buffer %157#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i1>
    %165 = buffer %164, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %165, %155 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %trueResult_56, %falseResult_57 = cond_br %157#1, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %166 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer33"} : <i32>
    %167:2 = fork [2] %166 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %168 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer32"} : <i32>
    %169:4 = fork [4] %trueResult_56 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <>
    %170 = constant %169#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %171 = cmpi sgt, %167#1, %170 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %172:10 = fork [10] %171 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %173 = constant %169#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_58, %falseResult_59 = cond_br %172#2, %173 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %174 = extsi %falseResult_59 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %175 = extsi %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %176 = extui %174 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %177 = extui %175 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %178 = constant %169#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %172#3, %178 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %179 = extui %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %172#9, %167#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %172#8, %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_66, %falseResult_67 = cond_br %172#0, %160 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i7>
    %trueResult_68, %falseResult_69 = cond_br %172#7, %168 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %172#6, %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_72, %falseResult_73 = cond_br %172#1, %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i7>
    %trueResult_74, %falseResult_75 = cond_br %172#5, %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %172#4, %169#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %180:2 = fork [2] %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %181:2 = fork [2] %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i7>
    %182 = extui %181#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %183:2 = fork [2] %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i64>
    %184 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %185 = constant %184 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %186 = trunci %183#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %187 = subi %185, %186 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %188 = subi %182, %180#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %189 = buffer %188, bufferType = FIFO_BREAK_NONE, numSlots = 10, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer34"} : <i32>
    %190 = divsi %187, %189 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %191 = extsi %190 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %192 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer46"} : <i64>
    %193 = mux %217#2 [%177, %192] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %194 = buffer %trueResult_82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer47"} : <i32>
    %195 = mux %217#3 [%179, %194] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer36"} : <i32>
    %197:2 = fork [2] %196 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %198 = buffer %trueResult_84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer48"} : <i32>
    %199 = mux %217#4 [%trueResult_62, %198] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer37"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %202 = buffer %trueResult_86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer49"} : <i64>
    %203 = mux %217#5 [%trueResult_64, %202] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %204 = mux %217#0 [%trueResult_66, %trueResult_88] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer39"} : <i7>
    %206:2 = fork [2] %205 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i7>
    %207 = extui %206#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %208 = buffer %trueResult_90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer50"} : <i32>
    %209 = mux %217#6 [%trueResult_68, %208] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %210 = buffer %trueResult_92, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer51"} : <i64>
    %211 = mux %217#7 [%trueResult_70, %210] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %212 = buffer %trueResult_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer52"} : <i7>
    %213 = mux %217#1 [%trueResult_72, %212] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %214 = buffer %trueResult_96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer53"} : <i64>
    %215 = mux %217#8 [%trueResult_74, %214] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %216 = buffer %trueResult_98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer54"} : <>
    %result_78, %index_79 = control_merge [%trueResult_76, %216]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %217:9 = fork [9] %index_79 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i1>
    %218 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %219 = constant %218 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %220 = addi %197#1, %207 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %221 = extsi %220 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %222 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer35"} : <i64>
    %223 = addi %222, %221 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %224 = addi %197#0, %219 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %225:2 = fork [2] %224 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %226 = cmpi slt, %225#1, %201#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %227:10 = fork [10] %226 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %227#9, %223 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %trueResult_82, %falseResult_83 = cond_br %227#8, %225#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink20"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %227#7, %201#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %228 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer38"} : <i64>
    %trueResult_86, %falseResult_87 = cond_br %227#6, %228 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %229 = buffer %206#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer40"} : <i7>
    %230 = buffer %227#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_88, %falseResult_89 = cond_br %230, %229 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i7>
    %231 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %227#5, %231 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %232 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer42"} : <i64>
    %trueResult_92, %falseResult_93 = cond_br %227#4, %232 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %233 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer43"} : <i7>
    %trueResult_94, %falseResult_95 = cond_br %227#1, %233 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    %234 = buffer %215, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer44"} : <i64>
    %trueResult_96, %falseResult_97 = cond_br %227#3, %234 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %trueResult_98, %falseResult_99 = cond_br %227#2, %result_78 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %235 = mux %247#2 [%176, %falseResult_81] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %236 = mux %247#3 [%falseResult_63, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %237 = mux %247#4 [%falseResult_65, %falseResult_87] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer56"} : <i64>
    %239:4 = fork [4] %238 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i64>
    %240 = mux %247#0 [%falseResult_67, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %241 = mux %247#5 [%falseResult_69, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %242 = mux %247#6 [%falseResult_71, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %243 = mux %247#1 [%falseResult_73, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %244 = mux %247#7 [%falseResult_75, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer61"} : <i64>
    %246:2 = fork [2] %245 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %result_100, %index_101 = control_merge [%falseResult_77, %falseResult_99]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %247:8 = fork [8] %index_101 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i1>
    %248 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %249 = constant %248 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %250 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %251 = constant %250 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %252 = addi %239#3, %251 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %253 = muli %252, %239#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %254 = subi %249, %239#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %255 = shli %253, %254 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %256 = muli %246#1, %255 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %257 = addi %235, %256 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %258 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer55"} : <i32>
    %259 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <i7>
    %260 = extui %259 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %261 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i32>
    %262 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <i64>
    %263 = buffer %243, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i7>
    %264 = buffer %279#1, bufferType = FIFO_BREAK_NONE, numSlots = 19, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer70"} : <i1>
    %265 = mux %264 [%191, %257] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %266 = mux %279#2 [%falseResult_43, %258] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %267 = mux %279#3 [%falseResult_45, %239#0] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %268 = mux %279#4 [%180#0, %260] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %269 = mux %279#5 [%falseResult_49, %261] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %270 = buffer %279#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer71"} : <i1>
    %271 = buffer %270, bufferType = FIFO_BREAK_NONE, numSlots = 19, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer72"} : <i1>
    %272 = mux %271 [%falseResult_51, %262] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %273 = mux %279#0 [%181#0, %263] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer67"} : <i7>
    %275 = extui %274 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %276 = constant %280 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %277 = buffer %279#7, bufferType = FIFO_BREAK_NONE, numSlots = 10, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer73"} : <i1>
    %278 = mux %277 [%183#0, %246#0] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_102, %index_103 = control_merge [%falseResult_57, %result_100]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %279:8 = fork [8] %index_103 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %280 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %281 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %282 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer66"} : <i64>
    %283 = addi %282, %265 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %284 = addi %275, %276 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %285:2 = fork [2] %284 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i8>
    %286 = buffer %285#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer74"} : <i8>
    %287 = trunci %286 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %288 = constant %281 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %289 = cmpi ult, %285#1, %288 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %290:8 = fork [8] %289 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i1>
    %291 = buffer %290#1, bufferType = FIFO_BREAK_NONE, numSlots = 19, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer76"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %291, %283 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %292 = buffer %290#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer75"} : <i1>
    %trueResult_106, %falseResult_107 = cond_br %292, %287 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i7>
    sink %falseResult_107 {handshake.name = "sink21"} : <i7>
    %293 = buffer %278, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer68"} : <i64>
    %294 = buffer %290#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer77"} : <i1>
    %295 = buffer %294, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer78"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %295, %293 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    sink %falseResult_109 {handshake.name = "sink22"} : <i64>
    %296 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer62"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %290#3, %296 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_111 {handshake.name = "sink23"} : <i32>
    %297 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer63"} : <i64>
    %trueResult_112, %falseResult_113 = cond_br %290#4, %297 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink24"} : <i64>
    %298 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %290#5, %298 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink25"} : <i32>
    %299 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer65"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %290#6, %299 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_117 {handshake.name = "sink26"} : <i32>
    %300 = buffer %result_102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer69"} : <>
    %301 = buffer %290#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer79"} : <i1>
    %trueResult_118, %falseResult_119 = cond_br %301, %300 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %302 = mux %index_121 [%38, %falseResult_105] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %303:2 = fork [2] %302 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i64>
    %result_120, %index_121 = control_merge [%falseResult_21, %falseResult_119]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %304 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %305 = constant %304 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %306 = shrui %303#1, %305 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %307 = xori %303#0, %306 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %308 = trunci %307 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %309 = mux %index_123 [%110, %308] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_122, %index_123 = control_merge [%trueResult_28, %result_120]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_122 {handshake.name = "sink27"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %309, %0#0 : <i32>, <>
  }
}

