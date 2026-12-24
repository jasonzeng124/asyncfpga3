module {
  handshake.func @expint(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64, "1" = 5.000000e-01 : f64, "2" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [8 : ui32, 11 : ui32, 6 : ui32], "1" = [9 : ui32], "2" = [3 : ui32, 2 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork2"} : <i32>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %4 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 1 : i64} : <>, <i64>
    %7 = addi %2#1, %4 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %8 = cmpi sgt, %1#1, %6 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %10:4 = fork [4] %9 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %10#3, %2#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %10#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %10#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %10#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %11:2 = fork [2] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %12:4 = fork [4] %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = extsi %trueResult {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i32> to <i64>
    %14 = addi %13, %11#1 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %15 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %16 = extui %15 {handshake.bb = 3 : ui32, handshake.name = "extui1"} : <i1> to <i7>
    %17 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -3554432 : i23} : <>, <i23>
    %18 = extsi %17 {handshake.bb = 1 : ui32, handshake.name = "extsi6"} : <i23> to <i25>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i25> to <i64>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %21 = constant %12#2 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -97152 : i18} : <>, <i18>
    %22 = extsi %21 {handshake.bb = 1 : ui32, handshake.name = "extsi7"} : <i18> to <i21>
    %23 = extui %22 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i21> to <i32>
    %24 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i64>
    %25 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i64>
    %26 = buffer %falseResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i8>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %28 = trunci %27#0 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %29 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i64>
    %30 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 101 : i8} : <>, <i8>
    %34 = cmpi ult, %27#1, %33 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %35:9 = fork [9] %34 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %35#0, %28 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_7 {handshake.name = "sink2"} : <i7>
    %trueResult_8, %falseResult_9 = cond_br %35#1, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    sink %falseResult_9 {handshake.name = "sink3"} : <i64>
    %36 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i64>
    %37 = buffer %35#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %37, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %38 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %35#3, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink5"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %35#4, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    sink %falseResult_15 {handshake.name = "sink6"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %35#5, %29 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    sink %falseResult_17 {handshake.name = "sink7"} : <i64>
    %39 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %40 = buffer %35#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %40, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %35#7, %31#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %41 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %35#8, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_22 {handshake.name = "sink9"} : <i1>
    %42 = extui %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %43 = mux %62#0 [%16, %trueResult_6] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i7>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %46 = extui %45#0 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %47 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i8} : <>, <i8>
    %48 = extui %45#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %51 = mux %62#1 [%20#0, %trueResult_8] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %52 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %53 = mux %62#2 [%52, %trueResult_10] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %54 = mux %62#3 [%23, %trueResult_12] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = mux %62#4 [%20#1, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %56 = mux %62#5 [%11#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %57 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %58 = mux %62#6 [%57, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %61 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %result, %index = control_merge [%12#3, %61]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %62:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 10000 : i64} : <>, <i64>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i64} : <>, <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 1 : i64} : <>, <i64>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = 3 : i64} : <>, <i64>
    %74 = addi %60#1, %50#0 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %75 = muli %50#1, %74 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %76 = subi %68, %75 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %78 = extsi %77#1 {handshake.bb = 3 : ui32, handshake.name = "extsi1"} : <i32> to <i64>
    %79 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i64>
    %80 = addi %79, %66 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %82:3 = fork [3] %81 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %83 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %84 = muli %83, %78 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i64>
    %85 = addi %84, %82#2 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %88 = shli %87#1, %71 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %89 = shli %87#0, %73 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %90 = addi %88, %89 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i64>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %92 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %93 = divsi %77#0, %92 {handshake.bb = 3 : ui32, handshake.name = "divsi0"} : <i32>
    %94 = extsi %93 {handshake.bb = 3 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %95 = addi %82#1, %94 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %97 = muli %96#1, %91#1 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i64>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %99 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i64>
    %100 = muli %99, %98#1 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i64>
    %101 = cmpi slt, %98#0, %64 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %102:8 = fork [8] %101 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %103 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i8>
    %104 = addi %103, %47 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i8>
    %105 = trunci %96#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    %trueResult_24, %falseResult_25 = cond_br %102#7, %100 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i64>
    %106 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %trueResult_26, %falseResult_27 = cond_br %102#6, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    %trueResult_28, %falseResult_29 = cond_br %102#5, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %102#4, %91#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink10"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %102#3, %105 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink11"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %102#2, %82#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i64>
    sink %trueResult_34 {handshake.name = "sink12"} : <i64>
    %trueResult_36, %falseResult_37 = cond_br %102#0, %104 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <i8>
    sink %trueResult_36 {handshake.name = "sink13"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %102#1, %60#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink14"} : <i32>
    %107 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %108 = constant %107 {handshake.bb = 4 : ui32, handshake.name = "constant28", value = 32 : i64} : <>, <i64>
    %109 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %110 = constant %109 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i64} : <>, <i64>
    %111 = muli %trueResult_24, %trueResult_26 {handshake.bb = 4 : ui32, handshake.name = "muli5"} : <i64>
    %112 = subi %110, %111 {handshake.bb = 4 : ui32, handshake.name = "subi1"} : <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i64>
    %114:2 = fork [2] %113 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %115 = shrui %114#1, %108 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i64>
    %116 = xori %115, %114#0 {handshake.bb = 4 : ui32, handshake.name = "xori0"} : <i64>
    %117 = trunci %116 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %118:2 = fork [2] %falseResult_1 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i64>
    %119 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %120:2 = fork [2] %119 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i32>
    %121:3 = fork [3] %falseResult_5 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <>
    %122 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %123 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %124 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %125 = constant %124 {handshake.bb = 5 : ui32, handshake.name = "constant32", value = 0 : i32} : <>, <i32>
    %126:2 = fork [2] %125 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %127 = cmpi eq, %120#1, %126#1 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %128 = constant %123 {handshake.bb = 5 : ui32, handshake.name = "constant8", value = -24 : i10} : <>, <i10>
    %129 = constant %122 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 2 : i10} : <>, <i10>
    %130 = select %127[%128, %129] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i10>
    %131 = trunci %118#1 {handshake.bb = 5 : ui32, handshake.name = "trunci2"} : <i64> to <i32>
    %132 = subi %126#0, %131 {handshake.bb = 5 : ui32, handshake.name = "subi2"} : <i32>
    %133 = extui %130 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i10> to <i64>
    %134 = constant %121#0 {handshake.bb = 5 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %135 = extui %134 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %136 = constant %121#1 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %137 = extui %136 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i1> to <i64>
    %138 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i32>
    %139 = buffer %159#1, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer39"} : <i1>
    %140 = mux %139 [%133, %trueResult_104] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %141 = mux %159#0 [%135, %trueResult_106] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i7>, <i7>] to <i7>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer30"} : <i7>
    %143:2 = fork [2] %142 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i7>
    %144 = extui %143#1 {handshake.bb = 6 : ui32, handshake.name = "extui10"} : <i7> to <i32>
    %145:2 = fork [2] %144 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %146 = buffer %159#2, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i1>
    %147 = mux %146 [%137, %trueResult_108] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %148 = buffer %trueResult_110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer126"} : <i32>
    %149 = mux %159#3 [%falseResult, %148] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = mux %159#4 [%118#0, %trueResult_112] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %151 = buffer %trueResult_114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer127"} : <i32>
    %152 = mux %159#5 [%120#0, %151] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer35"} : <i32>
    %154:2 = fork [2] %153 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %155 = buffer %trueResult_116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer128"} : <i32>
    %156 = mux %159#6 [%138, %155] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer37"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %result_40, %index_41 = control_merge [%121#2, %trueResult_118]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %159:7 = fork [7] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i1>
    %160 = divsi %158#1, %145#0 {handshake.bb = 6 : ui32, handshake.name = "divsi1"} : <i32>
    %161 = extsi %160 {handshake.bb = 6 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %162 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer31"} : <i64>
    %163 = muli %162, %161 {handshake.bb = 6 : ui32, handshake.name = "muli6"} : <i64>
    %164 = cmpi eq, %145#1, %154#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %165:8 = fork [8] %164 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %166 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %165#7, %166 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %167 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer33"} : <i64>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer34"} : <i64>
    %169 = buffer %165#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %169, %168 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i64>
    %170 = buffer %154#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer36"} : <i32>
    %171 = buffer %165#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %171, %170 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %172 = trunci %trueResult_46 {handshake.bb = 6 : ui32, handshake.name = "trunci6"} : <i32> to <i7>
    %173 = buffer %158#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer38"} : <i32>
    %174 = buffer %165#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %174, %173 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %175 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer28"} : <i64>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer29"} : <i64>
    %177 = buffer %165#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i1>
    %178 = buffer %177, bufferType = FIFO_BREAK_NONE, numSlots = 17, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %178, %176 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i64>
    %trueResult_52, %falseResult_53 = cond_br %165#0, %143#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i7>
    %179 = buffer %165#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i1>
    %180 = buffer %179, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %180, %163 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <i64>
    %trueResult_56, %falseResult_57 = cond_br %165#1, %result_40 {handshake.bb = 6 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %181 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer50"} : <i32>
    %182:2 = fork [2] %181 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %183 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer53"} : <>
    %184:4 = fork [4] %183 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <>
    %185 = constant %184#3 {handshake.bb = 7 : ui32, handshake.name = "constant36", value = 1 : i32} : <>, <i32>
    %186 = cmpi sgt, %182#1, %185 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer54"} : <i1>
    %188:10 = fork [10] %187 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i1>
    %189 = constant %184#0 {handshake.bb = 7 : ui32, handshake.name = "constant12", value = true} : <>, <i1>
    %trueResult_58, %falseResult_59 = cond_br %188#2, %189 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i1>
    %190 = extsi %falseResult_59 {handshake.bb = 7 : ui32, handshake.name = "extsi8"} : <i1> to <i8>
    %191 = extsi %trueResult_58 {handshake.bb = 7 : ui32, handshake.name = "extsi9"} : <i1> to <i8>
    %192 = extui %190 {handshake.bb = 7 : ui32, handshake.name = "extui11"} : <i8> to <i64>
    %193 = extui %191 {handshake.bb = 7 : ui32, handshake.name = "extui12"} : <i8> to <i64>
    %194 = constant %184#1 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %188#3, %194 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %195 = extui %trueResult_60 {handshake.bb = 7 : ui32, handshake.name = "extui13"} : <i1> to <i32>
    %trueResult_62, %falseResult_63 = cond_br %188#9, %182#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %196 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer51"} : <i64>
    %trueResult_64, %falseResult_65 = cond_br %188#8, %196 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i64>
    %trueResult_66, %falseResult_67 = cond_br %188#0, %172 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i7>
    %trueResult_68, %falseResult_69 = cond_br %188#7, %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %188#6, %trueResult_50 {handshake.bb = 7 : ui32, handshake.name = "cond_br42"} : <i1>, <i64>
    %197 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer52"} : <i7>
    %trueResult_72, %falseResult_73 = cond_br %188#1, %197 {handshake.bb = 7 : ui32, handshake.name = "cond_br43"} : <i1>, <i7>
    %trueResult_74, %falseResult_75 = cond_br %188#5, %trueResult_54 {handshake.bb = 7 : ui32, handshake.name = "cond_br44"} : <i1>, <i64>
    %trueResult_76, %falseResult_77 = cond_br %188#4, %184#2 {handshake.bb = 7 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %198 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer48"} : <i32>
    %199:2 = fork [2] %falseResult_47 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i32>
    %200 = buffer %falseResult_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer57"} : <i7>
    %201:2 = fork [2] %200 {handshake.bb = 8 : ui32, handshake.name = "fork36"} : <i7>
    %202 = extui %201#1 {handshake.bb = 8 : ui32, handshake.name = "extui14"} : <i7> to <i32>
    %203:2 = fork [2] %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "fork37"} : <i64>
    %204 = buffer %falseResult_57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer49"} : <>
    %205 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %206 = constant %205 {handshake.bb = 8 : ui32, handshake.name = "constant37", value = 0 : i32} : <>, <i32>
    %207 = trunci %203#1 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %208 = subi %206, %207 {handshake.bb = 8 : ui32, handshake.name = "subi3"} : <i32>
    %209 = subi %202, %199#1 {handshake.bb = 8 : ui32, handshake.name = "subi4"} : <i32>
    %210 = buffer %209, bufferType = FIFO_BREAK_NONE, numSlots = 10, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer58"} : <i32>
    %211 = divsi %208, %210 {handshake.bb = 8 : ui32, handshake.name = "divsi2"} : <i32>
    %212 = extsi %211 {handshake.bb = 8 : ui32, handshake.name = "extsi10"} : <i32> to <i64>
    %213 = buffer %falseResult_51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer56"} : <i64>
    %214 = buffer %233#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer79"} : <i1>
    %215 = mux %214 [%193, %trueResult_80] {handshake.bb = 9 : ui32, handshake.name = "mux14"} : <i1>, [<i64>, <i64>] to <i64>
    %216 = mux %233#3 [%195, %trueResult_82] {handshake.bb = 9 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer61"} : <i32>
    %218:2 = fork [2] %217 {handshake.bb = 9 : ui32, handshake.name = "fork38"} : <i32>
    %219 = buffer %233#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer80"} : <i1>
    %220 = mux %219 [%trueResult_62, %trueResult_84] {handshake.bb = 9 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer63"} : <i32>
    %222:2 = fork [2] %221 {handshake.bb = 9 : ui32, handshake.name = "fork39"} : <i32>
    %223 = mux %233#5 [%trueResult_64, %trueResult_86] {handshake.bb = 9 : ui32, handshake.name = "mux17"} : <i1>, [<i64>, <i64>] to <i64>
    %224 = mux %233#0 [%trueResult_66, %trueResult_88] {handshake.bb = 9 : ui32, handshake.name = "mux18"} : <i1>, [<i7>, <i7>] to <i7>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer68"} : <i7>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer69"} : <i7>
    %227:2 = fork [2] %226 {handshake.bb = 9 : ui32, handshake.name = "fork40"} : <i7>
    %228 = extui %227#1 {handshake.bb = 9 : ui32, handshake.name = "extui15"} : <i7> to <i32>
    %229 = mux %233#6 [%trueResult_68, %trueResult_90] {handshake.bb = 9 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %230 = mux %233#7 [%trueResult_70, %trueResult_92] {handshake.bb = 9 : ui32, handshake.name = "mux20"} : <i1>, [<i64>, <i64>] to <i64>
    %231 = mux %233#1 [%trueResult_72, %trueResult_94] {handshake.bb = 9 : ui32, handshake.name = "mux21"} : <i1>, [<i7>, <i7>] to <i7>
    %232 = mux %233#8 [%trueResult_74, %trueResult_96] {handshake.bb = 9 : ui32, handshake.name = "mux22"} : <i1>, [<i64>, <i64>] to <i64>
    %result_78, %index_79 = control_merge [%trueResult_76, %trueResult_98]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %233:9 = fork [9] %index_79 {handshake.bb = 9 : ui32, handshake.name = "fork41"} : <i1>
    %234 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %235 = constant %234 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i32} : <>, <i32>
    %236 = buffer %218#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer62"} : <i32>
    %237 = addi %236, %228 {handshake.bb = 9 : ui32, handshake.name = "addi7"} : <i32>
    %238 = extsi %237 {handshake.bb = 9 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %239 = buffer %215, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer59"} : <i64>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer60"} : <i64>
    %241 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer81"} : <i64>
    %242 = addi %240, %241 {handshake.bb = 9 : ui32, handshake.name = "addi8"} : <i64>
    %243 = addi %218#0, %235 {handshake.bb = 9 : ui32, handshake.name = "addi9"} : <i32>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer83"} : <i32>
    %245:2 = fork [2] %244 {handshake.bb = 9 : ui32, handshake.name = "fork42"} : <i32>
    %246 = cmpi slt, %245#1, %222#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer85"} : <i1>
    %248:10 = fork [10] %247 {handshake.bb = 9 : ui32, handshake.name = "fork43"} : <i1>
    %249 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer82"} : <i64>
    %250 = buffer %248#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer87"} : <i1>
    %trueResult_80, %falseResult_81 = cond_br %250, %249 {handshake.bb = 9 : ui32, handshake.name = "cond_br46"} : <i1>, <i64>
    %251 = buffer %245#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer84"} : <i32>
    %trueResult_82, %falseResult_83 = cond_br %248#8, %251 {handshake.bb = 9 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    sink %falseResult_83 {handshake.name = "sink20"} : <i32>
    %252 = buffer %222#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer64"} : <i32>
    %253 = buffer %252, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer65"} : <i32>
    %254 = buffer %248#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer86"} : <i1>
    %trueResult_84, %falseResult_85 = cond_br %254, %253 {handshake.bb = 9 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %255 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer66"} : <i64>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer67"} : <i64>
    %trueResult_86, %falseResult_87 = cond_br %248#6, %256 {handshake.bb = 9 : ui32, handshake.name = "cond_br49"} : <i1>, <i64>
    %trueResult_88, %falseResult_89 = cond_br %248#0, %227#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br50"} : <i1>, <i7>
    %257 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer70"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer71"} : <i32>
    %trueResult_90, %falseResult_91 = cond_br %248#5, %258 {handshake.bb = 9 : ui32, handshake.name = "cond_br51"} : <i1>, <i32>
    %259 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer72"} : <i64>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer73"} : <i64>
    %trueResult_92, %falseResult_93 = cond_br %248#4, %260 {handshake.bb = 9 : ui32, handshake.name = "cond_br52"} : <i1>, <i64>
    %261 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer74"} : <i7>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer75"} : <i7>
    %trueResult_94, %falseResult_95 = cond_br %248#1, %262 {handshake.bb = 9 : ui32, handshake.name = "cond_br53"} : <i1>, <i7>
    %263 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer76"} : <i64>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer77"} : <i64>
    %trueResult_96, %falseResult_97 = cond_br %248#3, %264 {handshake.bb = 9 : ui32, handshake.name = "cond_br54"} : <i1>, <i64>
    %265 = buffer %result_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer78"} : <>
    %trueResult_98, %falseResult_99 = cond_br %248#2, %265 {handshake.bb = 9 : ui32, handshake.name = "cond_br55"} : <i1>, <>
    %266 = mux %279#2 [%192, %falseResult_81] {handshake.bb = 10 : ui32, handshake.name = "mux23"} : <i1>, [<i64>, <i64>] to <i64>
    %267 = mux %279#3 [%falseResult_63, %falseResult_85] {handshake.bb = 10 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %268 = mux %279#4 [%falseResult_65, %falseResult_87] {handshake.bb = 10 : ui32, handshake.name = "mux25"} : <i1>, [<i64>, <i64>] to <i64>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer89"} : <i64>
    %270:4 = fork [4] %269 {handshake.bb = 10 : ui32, handshake.name = "fork44"} : <i64>
    %271 = mux %279#0 [%falseResult_67, %falseResult_89] {handshake.bb = 10 : ui32, handshake.name = "mux26"} : <i1>, [<i7>, <i7>] to <i7>
    %272 = mux %279#5 [%falseResult_69, %falseResult_91] {handshake.bb = 10 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %273 = mux %279#6 [%falseResult_71, %falseResult_93] {handshake.bb = 10 : ui32, handshake.name = "mux28"} : <i1>, [<i64>, <i64>] to <i64>
    %274 = mux %279#1 [%falseResult_73, %falseResult_95] {handshake.bb = 10 : ui32, handshake.name = "mux29"} : <i1>, [<i7>, <i7>] to <i7>
    %275 = buffer %falseResult_75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer55"} : <i64>
    %276 = mux %279#7 [%275, %falseResult_97] {handshake.bb = 10 : ui32, handshake.name = "mux30"} : <i1>, [<i64>, <i64>] to <i64>
    %277 = buffer %276, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer95"} : <i64>
    %278:2 = fork [2] %277 {handshake.bb = 10 : ui32, handshake.name = "fork45"} : <i64>
    %result_100, %index_101 = control_merge [%falseResult_77, %falseResult_99]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %279:8 = fork [8] %index_101 {handshake.bb = 10 : ui32, handshake.name = "fork46"} : <i1>
    %280 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %281 = constant %280 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 4 : i64} : <>, <i64>
    %282 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %283 = constant %282 {handshake.bb = 10 : ui32, handshake.name = "constant40", value = 8 : i64} : <>, <i64>
    %284 = addi %270#3, %283 {handshake.bb = 10 : ui32, handshake.name = "addi10"} : <i64>
    %285 = muli %284, %270#2 {handshake.bb = 10 : ui32, handshake.name = "muli7"} : <i64>
    %286 = subi %281, %270#1 {handshake.bb = 10 : ui32, handshake.name = "subi5"} : <i64>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer96"} : <i64>
    %288 = shli %285, %287 {handshake.bb = 10 : ui32, handshake.name = "shli0"} : <i64>
    %289 = muli %278#1, %288 {handshake.bb = 10 : ui32, handshake.name = "muli8"} : <i64>
    %290 = addi %266, %289 {handshake.bb = 10 : ui32, handshake.name = "addi11"} : <i64>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer97"} : <i64>
    %292 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer88"} : <i32>
    %293 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer90"} : <i7>
    %294 = extui %293 {handshake.bb = 10 : ui32, handshake.name = "extui16"} : <i7> to <i32>
    %295 = buffer %272, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer91"} : <i32>
    %296 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer92"} : <i64>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer93"} : <i64>
    %298 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer94"} : <i7>
    %299 = buffer %318#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer108"} : <i1>
    %300 = buffer %299, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer109"} : <i1>
    %301 = mux %300 [%212, %291] {handshake.bb = 11 : ui32, handshake.name = "mux31"} : <i1>, [<i64>, <i64>] to <i64>
    %302 = buffer %318#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer110"} : <i1>
    %303 = mux %302 [%198, %292] {handshake.bb = 11 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %304 = mux %318#3 [%falseResult_45, %270#0] {handshake.bb = 11 : ui32, handshake.name = "mux33"} : <i1>, [<i64>, <i64>] to <i64>
    %305 = mux %318#4 [%199#0, %294] {handshake.bb = 11 : ui32, handshake.name = "mux34"} : <i1>, [<i32>, <i32>] to <i32>
    %306 = buffer %318#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer111"} : <i1>
    %307 = mux %306 [%falseResult_49, %295] {handshake.bb = 11 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %308 = buffer %318#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer112"} : <i1>
    %309 = buffer %308, bufferType = FIFO_BREAK_NONE, numSlots = 18, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer113"} : <i1>
    %310 = mux %309 [%213, %297] {handshake.bb = 11 : ui32, handshake.name = "mux36"} : <i1>, [<i64>, <i64>] to <i64>
    %311 = mux %318#0 [%201#0, %298] {handshake.bb = 11 : ui32, handshake.name = "mux37"} : <i1>, [<i7>, <i7>] to <i7>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer105"} : <i7>
    %313 = extui %312 {handshake.bb = 11 : ui32, handshake.name = "extui17"} : <i7> to <i8>
    %314 = constant %319 {handshake.bb = 11 : ui32, handshake.name = "constant14", value = 1 : i8} : <>, <i8>
    %315 = buffer %318#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer114"} : <i1>
    %316 = buffer %315, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer115"} : <i1>
    %317 = mux %316 [%203#0, %278#0] {handshake.bb = 11 : ui32, handshake.name = "mux38"} : <i1>, [<i64>, <i64>] to <i64>
    %result_102, %index_103 = control_merge [%204, %result_100]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %318:8 = fork [8] %index_103 {handshake.bb = 11 : ui32, handshake.name = "fork47"} : <i1>
    %319 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %320 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %321 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer104"} : <i64>
    %322 = addi %321, %301 {handshake.bb = 11 : ui32, handshake.name = "addi12"} : <i64>
    %323 = addi %313, %314 {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i8>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer117"} : <i8>
    %325:2 = fork [2] %324 {handshake.bb = 11 : ui32, handshake.name = "fork48"} : <i8>
    %326 = trunci %325#0 {handshake.bb = 11 : ui32, handshake.name = "trunci7"} : <i8> to <i7>
    %327 = constant %320 {handshake.bb = 11 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %328 = cmpi ult, %325#1, %327 {handshake.bb = 11 : ui32, handshake.name = "cmpi7"} : <i8>
    %329:8 = fork [8] %328 {handshake.bb = 11 : ui32, handshake.name = "fork49"} : <i1>
    %330 = buffer %322, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer116"} : <i64>
    %331 = buffer %329#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer120"} : <i1>
    %332 = buffer %331, bufferType = FIFO_BREAK_NONE, numSlots = 17, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer121"} : <i1>
    %trueResult_104, %falseResult_105 = cond_br %332, %330 {handshake.bb = 11 : ui32, handshake.name = "cond_br56"} : <i1>, <i64>
    %333 = buffer %326, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer118"} : <i7>
    %334 = buffer %329#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer119"} : <i1>
    %trueResult_106, %falseResult_107 = cond_br %334, %333 {handshake.bb = 11 : ui32, handshake.name = "cond_br57"} : <i1>, <i7>
    sink %falseResult_107 {handshake.name = "sink21"} : <i7>
    %335 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer106"} : <i64>
    %336 = buffer %329#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer122"} : <i1>
    %337 = buffer %336, bufferType = FIFO_BREAK_NONE, numSlots = 9, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer123"} : <i1>
    %trueResult_108, %falseResult_109 = cond_br %337, %335 {handshake.bb = 11 : ui32, handshake.name = "cond_br58"} : <i1>, <i64>
    sink %falseResult_109 {handshake.name = "sink22"} : <i64>
    %338 = buffer %303, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer98"} : <i32>
    %trueResult_110, %falseResult_111 = cond_br %329#3, %338 {handshake.bb = 11 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    sink %falseResult_111 {handshake.name = "sink23"} : <i32>
    %339 = buffer %304, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer99"} : <i64>
    %340 = buffer %339, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer100"} : <i64>
    %341 = buffer %329#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer124"} : <i1>
    %trueResult_112, %falseResult_113 = cond_br %341, %340 {handshake.bb = 11 : ui32, handshake.name = "cond_br60"} : <i1>, <i64>
    sink %falseResult_113 {handshake.name = "sink24"} : <i64>
    %342 = buffer %305, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer101"} : <i32>
    %343 = buffer %342, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer102"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %329#5, %343 {handshake.bb = 11 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    sink %falseResult_115 {handshake.name = "sink25"} : <i32>
    %344 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer103"} : <i32>
    %trueResult_116, %falseResult_117 = cond_br %329#6, %344 {handshake.bb = 11 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    sink %falseResult_117 {handshake.name = "sink26"} : <i32>
    %345 = buffer %result_102, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer107"} : <>
    %346 = buffer %329#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer125"} : <i1>
    %trueResult_118, %falseResult_119 = cond_br %346, %345 {handshake.bb = 11 : ui32, handshake.name = "cond_br63"} : <i1>, <>
    %347 = mux %index_121 [%42, %falseResult_105] {handshake.bb = 12 : ui32, handshake.name = "mux39"} : <i1>, [<i64>, <i64>] to <i64>
    %348:2 = fork [2] %347 {handshake.bb = 12 : ui32, handshake.name = "fork50"} : <i64>
    %result_120, %index_121 = control_merge [%falseResult_21, %falseResult_119]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %349 = source {handshake.bb = 12 : ui32, handshake.name = "source20"} : <>
    %350 = constant %349 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 32 : i64} : <>, <i64>
    %351 = shrui %348#1, %350 {handshake.bb = 12 : ui32, handshake.name = "shrui1"} : <i64>
    %352 = buffer %348#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer129"} : <i64>
    %353 = buffer %351, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer130"} : <i64>
    %354 = xori %352, %353 {handshake.bb = 12 : ui32, handshake.name = "xori1"} : <i64>
    %355 = trunci %354 {handshake.bb = 12 : ui32, handshake.name = "trunci4"} : <i64> to <i32>
    %356 = mux %index_123 [%117, %355] {handshake.bb = 13 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_122, %index_123 = control_merge [%trueResult_28, %result_120]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    sink %result_122 {handshake.name = "sink27"} : <>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %356, %0#0 : <i32>, <>
  }
}

