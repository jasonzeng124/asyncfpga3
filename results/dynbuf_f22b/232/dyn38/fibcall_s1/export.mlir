module {
  handshake.func @fibcall(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %4 = cmpi slt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer30"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %9 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#1 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 3 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -2 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %20 = addi %10#1, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %23 = trunci %22#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %24 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i2} : <>, <i2>
    %25 = addi %10#0, %17 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %26 = andi %23, %24 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %27 = cmpi ult, %25, %15 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i1>
    %29:5 = fork [5] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %30 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %29#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %31 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %34 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %29#2, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %35 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i1>
    %36 = extui %35 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %29#0, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %29#4, %12#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %29#3, %22#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink5"} : <i32>
    %37:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i2>
    %38 = extui %37#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i2> to <i32>
    %39:3 = fork [3] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %40 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %41 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %42 = subi %40, %41 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %43 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %46 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = true} : <>, <i1>
    %47 = extui %46 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %48 = mux %58#1 [%45#0, %falseResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = mux %58#2 [%47, %falseResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %53 = mux %58#3 [%45#1, %falseResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = mux %58#0 [%37#0, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %55 = mux %58#4 [%42, %falseResult_25] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%39#2, %falseResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %61 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %63 = addi %52#1, %62 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %65 = addi %64#1, %52#0 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %69 = buffer %64#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %71 = addi %68#1, %70 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %73 = addi %72#1, %68#0 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %74 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %75 = addi %74, %60 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %77 = cmpi eq, %76#1, %57#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %80:6 = fork [6] %79 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %80#5, %73 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %81:2 = fork [2] %trueResult_14 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %80#4, %72#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %82 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i2>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %80#0, %83 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %84 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_20, %falseResult_21 = cond_br %80#3, %85 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %86 = buffer %76#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %80#2, %86 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_22 {handshake.name = "sink7"} : <i32>
    %87 = buffer %57#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %80#1, %87 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink8"} : <i32>
    %88 = mux %95#1 [%33#0, %81#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %89 = mux %95#2 [%33#1, %trueResult_16] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %90 = mux %95#3 [%36, %81#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %91 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i2>
    %92 = mux %95#0 [%91, %trueResult_18] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %93:2 = fork [2] %92 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i2>
    %94 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <>
    %result_26, %index_27 = control_merge [%94, %trueResult_20]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %95:4 = fork [4] %index_27 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i1>
    %96:3 = fork [3] %result_26 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %97 = constant %96#0 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 0 : i2} : <>, <i2>
    %98 = cmpi ne, %93#1, %97 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i1>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i1>
    %101:6 = fork [6] %100 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %101#1, %89 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink9"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %101#2, %90 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink10"} : <i32>
    %102 = constant %96#1 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %101#5, %102 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink11"} : <i1>
    %103 = extui %trueResult_32 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %101#0, %93#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i2>
    sink %falseResult_35 {handshake.name = "sink12"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %101#3, %96#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %101#4, %88 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink13"} : <i32>
    %104 = mux %114#1 [%trueResult_28, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %105 = mux %114#2 [%trueResult_30, %trueResult_44] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i32>
    %109 = mux %114#3 [%103, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %114#0 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i2>
    %112:2 = fork [2] %111 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i2>
    %113 = extui %112#1 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i2> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %114:4 = fork [4] %index_41 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i1>
    %115 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %116 = constant %115 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %117 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i32>
    %119 = addi %108#1, %118 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %120 = addi %109, %116 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i32>
    %124 = cmpi ne, %123#1, %113 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i1>
    %126:5 = fork [5] %125 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %126#4, %108#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink14"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %126#3, %119 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %127 = buffer %123#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %126#2, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink15"} : <i32>
    %128 = buffer %112#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i2>
    %trueResult_48, %falseResult_49 = cond_br %126#0, %128 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i2>
    sink %falseResult_49 {handshake.name = "sink16"} : <i2>
    %129 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_50, %falseResult_51 = cond_br %126#1, %130 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %131 = buffer %falseResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer43"} : <i32>
    %132 = buffer %index_53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i2>
    %133 = mux %132 [%8, %131, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%trueResult_0, %falseResult_37, %falseResult_51]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_52 {handshake.name = "sink17"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %133, %0#1 : <i32>, <>
  }
}

