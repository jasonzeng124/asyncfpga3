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
    %23 = buffer %falseResult_33, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %24 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i64>
    %25 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i8>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %27 = trunci %26#0 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %28 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i64>
    %29 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 101 : i8} : <>, <i8>
    %33 = cmpi ult, %26#1, %32 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %34:9 = fork [9] %33 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %34#0, %27 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_7 {handshake.name = "sink2"} : <i7>
    %trueResult_8, %falseResult_9 = cond_br %34#1, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %falseResult_9 {handshake.name = "sink3"} : <i64>
    %35 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %34#2, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %34#3, %23 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink5"} : <i32>
    %36 = buffer %falseResult_31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %34#4, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_15 {handshake.name = "sink6"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %34#5, %28 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink7"} : <i64>
    %37 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %34#6, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %34#7, %30#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %38 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %34#8, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_22 {handshake.name = "sink9"} : <i1>
    %39 = extui %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %40 = mux %55#0 [%15, %trueResult_6] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i7>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %43 = extui %42#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %44 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i8} : <>, <i8>
    %45 = extui %42#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i32>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %47 = mux %55#1 [%19#0, %trueResult_8] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %48 = mux %55#2 [%13, %trueResult_10] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %49 = mux %55#3 [%22, %trueResult_12] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %55#4 [%19#1, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %51 = mux %55#5 [%10#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %52 = mux %55#6 [%trueResult_2, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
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
    %67 = addi %54#1, %46#0 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %68 = muli %46#1, %67 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %69 = subi %61, %68 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %71 = extsi %70#1 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %72 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i64>
    %73 = addi %72, %59 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %74:3 = fork [3] %73 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %75 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i64>
    %76 = muli %75, %71 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %77 = addi %76, %74#2 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %79 = shli %78#1, %64 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %80 = shli %78#0, %66 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %81 = addi %79, %80 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %83 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %84 = divsi %70#0, %83 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %85 = extsi %84 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %86 = addi %74#1, %85 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %88 = muli %87#1, %82#1 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %90 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i64>
    %91 = muli %90, %89#1 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %92 = cmpi slt, %89#0, %57 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %93:8 = fork [8] %92 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %94 = addi %43, %44 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i8>
    %95 = trunci %87#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %trueResult_24, %falseResult_25 = cond_br %93#7, %91 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %96 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %trueResult_26, %falseResult_27 = cond_br %93#6, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_28, %falseResult_29 = cond_br %93#5, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %93#4, %82#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink10"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %93#3, %95 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink11"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %93#2, %74#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink12"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %93#0, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_36 {handshake.name = "sink13"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %93#1, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink14"} : <i32>
    %97 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %98 = constant %97 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %99 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %100 = constant %99 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %101 = muli %trueResult_24, %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %102 = subi %100, %101 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %103:2 = fork [2] %102 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %104 = shrui %103#1, %98 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %105 = xori %104, %103#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %106 = trunci %105 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %107:2 = fork [2] %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i64>
    %108:2 = fork [2] %falseResult_3 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %109:3 = fork [3] %falseResult_5 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %110 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %111 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %112 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %113 = constant %112 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %114:2 = fork [2] %113 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %115 = cmpi eq, %108#1, %114#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %116 = constant %111 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %117 = constant %110 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %118 = select %115[%116, %117] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i10>
    %119 = trunci %107#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %120 = subi %114#0, %119 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %121 = extui %118 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %122 = constant %109#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %123 = extui %122 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %124 = constant %109#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %125 = extui %124 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %126 = buffer %143#1, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i1>
    %127 = mux %126 [%121, %trueResult_104] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %128 = mux %143#0 [%123, %trueResult_106] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer16"} : <i7>
    %130:2 = fork [2] %129 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i7>
    %131 = extui %130#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %133 = buffer %143#2, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i1>
    %134 = mux %133 [%125, %trueResult_108] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %135 = mux %143#3 [%falseResult, %trueResult_110] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %136 = mux %143#4 [%107#0, %trueResult_112] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %137 = mux %143#5 [%108#0, %trueResult_114] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer23"} : <i32>
    %139:2 = fork [2] %138 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %140 = mux %143#6 [%120, %trueResult_116] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer25"} : <i32>
    %142:2 = fork [2] %141 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %result_40, %index_41 = control_merge [%109#2, %trueResult_118]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %143:7 = fork [7] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %144 = divsi %142#1, %132#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %145 = extsi %144 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %146 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer18"} : <i64>
    %147 = muli %146, %145 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %148 = cmpi eq, %132#1, %139#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i1>
    %150:8 = fork [8] %149 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %151 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer19"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %150#7, %152 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %153 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i64>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i64>
    %trueResult_44, %falseResult_45 = cond_br %150#6, %154 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %155 = buffer %139#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %150#5, %155 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %156 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %157 = buffer %142#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %150#4, %157 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %158 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer15"} : <i64>
    %159 = buffer %150#3, bufferType = FIFO_BREAK_NONE, numSlots = 17, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %159, %158 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %160 = buffer %130#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer17"} : <i7>
    %trueResult_52, %falseResult_53 = cond_br %150#0, %160 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i7>
    %161 = buffer %150#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i1>
    %162 = buffer %161, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %162, %147 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %163 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_56, %falseResult_57 = cond_br %150#1, %163 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %164:2 = fork [2] %trueResult_42 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %165:4 = fork [4] %trueResult_56 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <>
    %166 = constant %165#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %167 = cmpi sgt, %164#1, %166 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %168:10 = fork [10] %167 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %169 = constant %165#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_58, %falseResult_59 = cond_br %168#2, %169 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %170 = extsi %falseResult_59 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %171 = extsi %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %172 = extui %170 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %173 = extui %171 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %174 = constant %165#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %168#3, %174 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %175 = extui %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %168#9, %164#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %168#8, %trueResult_44 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_66, %falseResult_67 = cond_br %168#0, %156 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i7>
    %trueResult_68, %falseResult_69 = cond_br %168#7, %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %168#6, %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %trueResult_72, %falseResult_73 = cond_br %168#1, %trueResult_52 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i7>
    %trueResult_74, %falseResult_75 = cond_br %168#5, %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %168#4, %165#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %176:2 = fork [2] %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %177:2 = fork [2] %falseResult_53 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i7>
    %178 = extui %177#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %179:2 = fork [2] %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i64>
    %180 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %181 = constant %180 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %182 = trunci %179#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %183 = subi %181, %182 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %184 = subi %178, %176#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %185 = buffer %184, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer34"} : <i32>
    %186 = divsi %183, %185 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %187 = extsi %186 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %188 = mux %205#2 [%173, %trueResult_80] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %189 = mux %205#3 [%175, %trueResult_82] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer36"} : <i32>
    %191:2 = fork [2] %190 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %192 = mux %205#4 [%trueResult_62, %trueResult_84] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer38"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer39"} : <i32>
    %195:2 = fork [2] %194 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %196 = mux %205#5 [%trueResult_64, %trueResult_86] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %197 = mux %205#0 [%trueResult_66, %trueResult_88] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer42"} : <i7>
    %199:2 = fork [2] %198 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i7>
    %200 = extui %199#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %201 = mux %205#6 [%trueResult_68, %trueResult_90] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %202 = mux %205#7 [%trueResult_70, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %203 = mux %205#1 [%trueResult_72, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %204 = mux %205#8 [%trueResult_74, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_78, %index_79 = control_merge [%trueResult_76, %trueResult_98]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %205:9 = fork [9] %index_79 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i1>
    %206 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %207 = constant %206 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %208 = addi %191#1, %200 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %209 = extsi %208 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %210 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer35"} : <i64>
    %211 = addi %210, %209 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %212 = buffer %191#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer37"} : <i32>
    %213 = addi %212, %207 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %214:2 = fork [2] %213 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %215 = cmpi slt, %214#1, %195#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %216:10 = fork [10] %215 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %217 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer53"} : <i64>
    %trueResult_80, %falseResult_81 = cond_br %216#9, %217 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %trueResult_82, %falseResult_83 = cond_br %216#8, %214#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink20"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %216#7, %195#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %218 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer40"} : <i64>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer41"} : <i64>
    %trueResult_86, %falseResult_87 = cond_br %216#6, %219 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %220 = buffer %199#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer43"} : <i7>
    %trueResult_88, %falseResult_89 = cond_br %216#0, %220 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i7>
    %221 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer44"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer45"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %216#5, %222 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %223 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer46"} : <i64>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer47"} : <i64>
    %trueResult_92, %falseResult_93 = cond_br %216#4, %224 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %225 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer48"} : <i7>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer49"} : <i7>
    %trueResult_94, %falseResult_95 = cond_br %216#1, %226 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    %227 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer50"} : <i64>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer51"} : <i64>
    %trueResult_96, %falseResult_97 = cond_br %216#3, %228 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %229 = buffer %result_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer52"} : <>
    %trueResult_98, %falseResult_99 = cond_br %216#2, %229 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %230 = mux %242#2 [%172, %falseResult_81] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %231 = mux %242#3 [%falseResult_63, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %232 = mux %242#4 [%falseResult_65, %falseResult_87] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer55"} : <i64>
    %234:4 = fork [4] %233 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i64>
    %235 = mux %242#0 [%falseResult_67, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %236 = mux %242#5 [%falseResult_69, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %237 = mux %242#6 [%falseResult_71, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %238 = mux %242#1 [%falseResult_73, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %239 = mux %242#7 [%falseResult_75, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer60"} : <i64>
    %241:2 = fork [2] %240 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %result_100, %index_101 = control_merge [%falseResult_77, %falseResult_99]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %242:8 = fork [8] %index_101 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i1>
    %243 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %244 = constant %243 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %245 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %246 = constant %245 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %247 = addi %234#3, %246 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %248 = muli %247, %234#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %249 = subi %244, %234#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %250 = shli %248, %249 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %251 = muli %241#1, %250 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %252 = addi %230, %251 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %253 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer54"} : <i32>
    %254 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer56"} : <i7>
    %255 = extui %254 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %256 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer57"} : <i32>
    %257 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer58"} : <i64>
    %258 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer59"} : <i7>
    %259 = buffer %274#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer69"} : <i1>
    %260 = buffer %259, bufferType = FIFO_BREAK_NONE, numSlots = 17, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer70"} : <i1>
    %261 = mux %260 [%187, %252] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %262 = mux %274#2 [%falseResult_43, %253] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %263 = mux %274#3 [%falseResult_45, %234#0] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %264 = mux %274#4 [%176#0, %255] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %265 = mux %274#5 [%falseResult_49, %256] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %266 = buffer %274#6, bufferType = FIFO_BREAK_NONE, numSlots = 17, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer71"} : <i1>
    %267 = mux %266 [%falseResult_51, %257] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %268 = mux %274#0 [%177#0, %258] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer67"} : <i7>
    %270 = extui %269 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %271 = constant %275 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %272 = buffer %274#7, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer72"} : <i1>
    %273 = mux %272 [%179#0, %241#0] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_102, %index_103 = control_merge [%falseResult_57, %result_100]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %274:8 = fork [8] %index_103 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %275 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %276 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %277 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer65"} : <i64>
    %278 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer66"} : <i64>
    %279 = addi %278, %261 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %280 = addi %270, %271 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %281:2 = fork [2] %280 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i8>
    %282 = trunci %281#0 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %283 = constant %276 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %284 = cmpi ult, %281#1, %283 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %285:8 = fork [8] %284 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i1>
    %286 = buffer %285#1, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer73"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %286, %279 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %trueResult_106, %falseResult_107 = cond_br %285#0, %282 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i7>
    sink %falseResult_107 {handshake.name = "sink21"} : <i7>
    %287 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer68"} : <i64>
    %288 = buffer %285#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer74"} : <i1>
    %289 = buffer %288, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer75"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %289, %287 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    sink %falseResult_109 {handshake.name = "sink22"} : <i64>
    %290 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer61"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %285#3, %290 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_111 {handshake.name = "sink23"} : <i32>
    %291 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer62"} : <i64>
    %trueResult_112, %falseResult_113 = cond_br %285#4, %291 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink24"} : <i64>
    %292 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer63"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %285#5, %292 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink25"} : <i32>
    %293 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer64"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %285#6, %293 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_117 {handshake.name = "sink26"} : <i32>
    %trueResult_118, %falseResult_119 = cond_br %285#7, %result_102 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %294 = mux %index_121 [%39, %falseResult_105] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %295:2 = fork [2] %294 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i64>
    %result_120, %index_121 = control_merge [%falseResult_21, %falseResult_119]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %296 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %297 = constant %296 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %298 = shrui %295#1, %297 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %299 = xori %295#0, %298 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %300 = trunci %299 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %301 = mux %index_123 [%106, %300] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_122, %index_123 = control_merge [%trueResult_28, %result_120]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_122 {handshake.name = "sink27"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %301, %0#0 : <i32>, <>
  }
}

