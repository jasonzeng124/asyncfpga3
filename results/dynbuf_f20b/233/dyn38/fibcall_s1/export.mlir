module {
  handshake.func @fibcall(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %4 = cmpi slt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %9:2 = fork [2] %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10:3 = fork [3] %falseResult_1 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 3 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -2 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %18 = addi %9#1, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %21 = trunci %20#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %22 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %23 = addi %9#0, %15 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %24 = andi %21, %22 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %25 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %26 = cmpi ult, %25, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %28:5 = fork [5] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %29 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %28#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %30 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %32 = constant %10#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %28#2, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %33 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %28#0, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %28#4, %10#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %28#3, %20#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink5"} : <i32>
    %34 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i2>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i2>
    %36 = extui %35#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %37:3 = fork [3] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %38 = subi %falseResult_13, %36 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %39 = constant %37#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %40 = extui %39 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %42 = constant %37#1 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = true} : <>, <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %44 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %45 = mux %55#1 [%41#0, %falseResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %55#2 [%43, %falseResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %49 = mux %55#3 [%41#1, %falseResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %55#0 [%35#0, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %51 = mux %55#4 [%44, %falseResult_25] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%37#2, %falseResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %55:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %58 = buffer %45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %60 = buffer %48#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %61 = addi %60, %59 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %63 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %64 = buffer %62#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %65 = addi %64, %63 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %68 = buffer %62#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %69 = addi %67#1, %68 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %72 = buffer %67#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %73 = addi %71#1, %72 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %74 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %75 = addi %74, %57 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %78 = cmpi eq, %77#1, %54#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %80:6 = fork [6] %79 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %80#5, %73 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %81 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %80#4, %71#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %83 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i2>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %80#0, %84 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %85 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_20, %falseResult_21 = cond_br %80#3, %85 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %86 = buffer %77#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %80#2, %86 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_22 {handshake.name = "sink7"} : <i32>
    %87 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %80#1, %87 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %88 = mux %94#1 [%31#0, %82#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %89 = mux %94#2 [%31#1, %trueResult_16] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %90 = mux %94#3 [%33, %82#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %91 = mux %94#0 [%trueResult_8, %trueResult_18] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i2>
    %93:2 = fork [2] %92 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i2>
    %result_26, %index_27 = control_merge [%trueResult_10, %trueResult_20]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %94:4 = fork [4] %index_27 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i1>
    %95:3 = fork [3] %result_26 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %96 = constant %95#0 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 0 : i2} : <>, <i2>
    %97 = cmpi ne, %93#1, %96 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %98:6 = fork [6] %97 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %98#1, %89 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %98#2, %90 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink10"} : <i32>
    %99 = constant %95#1 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %98#5, %99 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink11"} : <i1>
    %100 = extui %trueResult_32 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %98#0, %93#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink12"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %98#3, %95#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %98#4, %88 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %101 = mux %112#1 [%trueResult_28, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %102 = mux %112#2 [%trueResult_30, %trueResult_44] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %106 = mux %112#3 [%100, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = mux %112#0 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i2>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i2>
    %110:2 = fork [2] %109 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i2>
    %111 = extui %110#1 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i2> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %112:4 = fork [4] %index_41 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i1>
    %113 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %114 = constant %113 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %115 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i32>
    %117 = addi %105#1, %116 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %118 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i32>
    %120 = addi %119, %114 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %123 = cmpi ne, %122#1, %111 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %124:5 = fork [5] %123 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %124#4, %105#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink14"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %124#3, %117 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %124#2, %122#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink15"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %124#0, %110#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink16"} : <i2>
    %125 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <>
    %trueResult_50, %falseResult_51 = cond_br %124#1, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %126 = mux %index_53 [%8, %falseResult_39, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%trueResult_0, %falseResult_37, %falseResult_51]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_52 {handshake.name = "sink17"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %126, %0#1 : <i32>, <>
  }
}

