module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %6:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %7 = trunci %6#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %8 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %9:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %12 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %15 = addi %6#2, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %16 = andi %7, %8 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %17 = cmpi ult, %15, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %18:5 = fork [5] %17 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %19 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %18#1, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %20 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %18#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %18#0, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %18#3, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %18#2, %6#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %21:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i2>
    %22 = extui %21#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %23:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %24 = subi %falseResult_13, %22 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %25 = constant %23#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %27 = mux %37#1 [%26, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %37#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %32 = mux %37#0 [%21#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %33 = mux %37#3 [%24, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%23#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %37:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %42:4 = fork [4] %41 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %45:4 = fork [4] %44 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %48:4 = fork [4] %47 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %49 = shli %31#1, %48#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %50 = xori %31#0, %49 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %52 = shrui %51#1, %45#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %53 = xori %51#0, %52 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %55 = shli %54#1, %42#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %56 = xori %54#0, %55 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %58 = shli %57#1, %48#2 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %59 = xori %57#0, %58 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %61 = shrui %60#1, %45#2 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %62 = xori %60#0, %61 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %64 = shli %63#1, %42#2 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %65 = xori %63#0, %64 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %67 = shli %66#1, %48#1 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %68 = xori %66#0, %67 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %71 = shrui %70#1, %45#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %72 = xori %70#0, %71 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %74 = shli %73#1, %42#1 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %75 = xori %73#0, %74 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %77 = shli %76#1, %48#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %78 = xori %76#0, %77 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %81 = shrui %80#1, %45#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %82 = xori %80#0, %81 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %84 = shli %83#1, %42#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %85 = xori %83#0, %84 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %86 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %88 = addi %87, %39 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %90 = cmpi ne, %89#1, %36#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %91:5 = fork [5] %90 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %91#4, %89#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %91#3, %85 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %92:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %93 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i2>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %91#0, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %91#2, %36#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %95 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_22, %falseResult_23 = cond_br %91#1, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %97 = mux %101#1 [%20, %92#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %98 = mux %101#2 [%trueResult_6, %92#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %99 = mux %101#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i2>, <i2>] to <i2>
    %100:2 = fork [2] %99 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i2>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %101:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %102:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %103 = constant %102#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %104 = cmpi ne, %100#1, %103 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %105:5 = fork [5] %104 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %105#1, %98 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %106 = constant %102#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %105#4, %106 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %107 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %105#0, %100#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    sink %falseResult_31 {handshake.name = "sink9"} : <i2>
    %trueResult_32, %falseResult_33 = cond_br %105#2, %102#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %105#3, %97 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %108 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i32>
    %110 = mux %122#1 [%trueResult_26, %109] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %111:2 = fork [2] %110 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %112 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <i32>
    %114 = mux %122#2 [%107, %113] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %115 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i2>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <i2>
    %117 = mux %122#0 [%trueResult_30, %116] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i2>, <i2>] to <i2>
    %118:2 = fork [2] %117 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i2>
    %119 = extui %118#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %120 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <>
    %result_36, %index_37 = control_merge [%trueResult_32, %121]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %122:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %123 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %124 = constant %123 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %125 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %126 = constant %125 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %127 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %128 = constant %127 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %129 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %130 = constant %129 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %131 = shli %111#1, %130 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i32>
    %132 = xori %111#0, %131 {handshake.bb = 5 : ui32, handshake.name = "xori12"} : <i32>
    %133:2 = fork [2] %132 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i32>
    %134 = shrui %133#1, %128 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %135 = xori %133#0, %134 {handshake.bb = 5 : ui32, handshake.name = "xori13"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i32>
    %137 = shli %136#1, %126 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i32>
    %138 = xori %136#0, %137 {handshake.bb = 5 : ui32, handshake.name = "xori14"} : <i32>
    %139 = addi %114, %124 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %141 = cmpi ne, %140#1, %119 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %142:4 = fork [4] %141 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %142#3, %138 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %142#2, %140#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %142#0, %118#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink12"} : <i2>
    %trueResult_44, %falseResult_45 = cond_br %142#1, %result_36 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %143 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %143, %0#0 : <i32>, <>
  }
}

