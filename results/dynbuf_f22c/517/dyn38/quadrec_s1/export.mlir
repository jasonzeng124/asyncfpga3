module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer96"} : <i1>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer97"} : <i1>
    %8:6 = fork [6] %7 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %8#5, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %8#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %8#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %8#2, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %9 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -368449945 : i30} : <>, <i30>
    %trueResult_6, %falseResult_7 = cond_br %8#0, %9 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i30>
    sink %trueResult_6 {handshake.name = "sink2"} : <i30>
    %10 = extsi %falseResult_7 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i30> to <i31>
    %11 = extui %10 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %12 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -59837582 : i27} : <>, <i27>
    %trueResult_8, %falseResult_9 = cond_br %8#1, %12 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i27>
    sink %trueResult_8 {handshake.name = "sink3"} : <i27>
    %13 = extsi %falseResult_9 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer101"} : <i30>
    %15 = extui %14 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %16 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i32>
    %18:3 = fork [3] %17 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %19 = trunci %18#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %20 = constant %26#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %21 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %24 = constant %23#4 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1150833019 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %27 = constant %26#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %30 = addi %18#2, %29 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %31 = andi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %32 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer108"} : <i32>
    %33 = cmpi ult, %32, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i1>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i1>
    %36:8 = fork [8] %35 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %37 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %36#1, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %38 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i32>
    %41:4 = fork [4] %40 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %42 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %36#2, %42 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %43 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %44 = extui %43 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %45 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer102"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %36#7, %46 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %47 = constant %23#2 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %36#3, %47 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %48 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %49 = extui %48 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %36#6, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %50 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i2>
    %trueResult_20, %falseResult_21 = cond_br %36#0, %50 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i2>
    %trueResult_22, %falseResult_23 = cond_br %36#5, %23#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %36#4, %18#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %51 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer121"} : <i32>
    %52 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer119"} : <i2>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %54 = buffer %53#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer123"} : <i2>
    %55 = extui %54 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %56:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %57 = constant %56#4 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -1150833019 : i32} : <>, <i32>
    %58 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer122"} : <i32>
    %59 = subi %58, %55 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %60 = constant %56#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %61 = extui %60 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %62 = constant %56#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %63 = extsi %62 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %64 = extui %63 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %65 = constant %56#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %66 = extsi %65 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %67 = extui %66 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %68 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %69 = mux %96#1 [%61, %68] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = buffer %96#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %71 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %73 = mux %70 [%64, %72] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %74:4 = fork [4] %73 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %75 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %76 = mux %96#3 [%falseResult_15, %75] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %77 = mux %96#4 [%67, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %81 = buffer %96#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %83 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %85 = mux %82 [%57, %84] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %86:3 = fork [3] %85 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %87 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i2>
    %88 = mux %96#0 [%53#0, %87] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i2>, <i2>] to <i2>
    %89 = buffer %trueResult_38, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %90 = mux %96#6 [%59, %89] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %94 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <>
    %result, %index = control_merge [%56#3, %95]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %96:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %97 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %98 = constant %97 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %99 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %100 = constant %99 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %101:4 = fork [4] %100 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %102 = xori %80#1, %86#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %103 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %104 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %106 = addi %103, %105 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %107 = buffer %74#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %109 = shrui %108, %101#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %110 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %112 = addi %111, %109 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %115:4 = fork [4] %114 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %116 = buffer %86#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %118 = xori %117, %74#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %119 = buffer %80#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %120 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %122 = addi %119, %121 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %123 = buffer %101#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %124 = shrui %115#3, %123 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %125 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %127 = addi %126, %124 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %130:3 = fork [3] %129 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %131 = buffer %74#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %132 = xori %131, %115#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %133 = buffer %86#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %134 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %135 = addi %133, %134 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %136 = buffer %101#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %137 = shrui %130#2, %136 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %138 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %140 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %142 = addi %139, %141 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %144 = buffer %115#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %145 = xori %144, %130#1 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %146 = buffer %74#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %147 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %148 = addi %146, %147 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %149 = buffer %101#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %150 = shrui %143#1, %149 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %151 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %153 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %155 = addi %152, %154 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %156 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %158 = addi %157, %98 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %161 = cmpi ne, %160#1, %93#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %164:8 = fork [8] %163 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %165 = buffer %160#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %164#7, %165 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %166 = buffer %164#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %166, %155 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %167:2 = fork [2] %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %164#5, %115#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %168:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %169 = buffer %164#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %169, %130#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %170:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %171 = buffer %164#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %171, %143#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %172:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %173 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %164#0, %173 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    %174 = buffer %93#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %164#2, %174 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %175 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_40, %falseResult_41 = cond_br %164#1, %175 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %176 = mux %195#1 [%41#0, %172#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %177 = mux %195#2 [%41#1, %168#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %178 = mux %195#3 [%41#2, %170#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %179 = mux %195#4 [%41#3, %167#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %180 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer114"} : <i32>
    %181 = mux %195#5 [%180, %167#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %182 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer115"} : <i32>
    %183 = mux %195#6 [%182, %168#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %184 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer116"} : <i32>
    %185 = mux %195#7 [%184, %170#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %186 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer117"} : <i32>
    %187 = mux %195#8 [%186, %172#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %188 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer118"} : <i2>
    %189 = buffer %195#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer133"} : <i1>
    %190 = mux %189 [%188, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer130"} : <i2>
    %192:2 = fork [2] %191 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i2>
    %193 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer120"} : <>
    %result_42, %index_43 = control_merge [%193, %falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %194 = buffer %index_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer132"} : <i1>
    %195:9 = fork [9] %194 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %196 = buffer %result_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer131"} : <>
    %197:3 = fork [3] %196 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <>
    %198 = constant %197#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i2} : <>, <i2>
    %199 = cmpi ne, %192#1, %198 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer134"} : <i1>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer135"} : <i1>
    %202:11 = fork [11] %201 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i1>
    %203 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer126"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %202#1, %203 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %204 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer127"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %202#2, %204 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %205 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer128"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %202#3, %205 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %206 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer129"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %202#4, %206 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %207 = constant %197#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %202#10, %207 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %208 = extui %trueResult_52 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %202#0, %192#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_55 {handshake.name = "sink18"} : <i2>
    %trueResult_56, %falseResult_57 = cond_br %202#5, %197#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %202#6, %176 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %209 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer124"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %202#7, %209 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %202#8, %177 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %210 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer125"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %202#9, %210 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %211 = buffer %237#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i1>
    %212 = buffer %trueResult_68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer87"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer88"} : <i32>
    %214 = mux %211 [%trueResult_44, %213] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %215:2 = fork [2] %214 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %216 = buffer %trueResult_70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer89"} : <i32>
    %217 = mux %237#2 [%trueResult_46, %216] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %218 = buffer %trueResult_72, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer90"} : <i32>
    %219 = mux %237#3 [%trueResult_48, %218] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i32>
    %222:2 = fork [2] %221 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %223 = buffer %trueResult_74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer91"} : <i32>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer92"} : <i32>
    %225 = mux %237#4 [%trueResult_50, %224] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i32>
    %229 = mux %237#5 [%208, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %230 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer93"} : <i2>
    %231 = mux %237#0 [%trueResult_54, %230] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i2>, <i2>] to <i2>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i2>
    %233:2 = fork [2] %232 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i2>
    %234 = extui %233#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i2> to <i32>
    %235 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer94"} : <>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer95"} : <>
    %result_66, %index_67 = control_merge [%trueResult_56, %236]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %237:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %238 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %239 = constant %238 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %240 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %241 = constant %240 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 3 : i32} : <>, <i32>
    %242 = xori %222#1, %228#1 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %243 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i32>
    %244 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <i32>
    %245 = addi %243, %244 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %246 = shrui %215#1, %241 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %247 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i32>
    %249 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i32>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <i32>
    %251 = addi %248, %250 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %252 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i32>
    %254 = addi %253, %239 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %255:2 = fork [2] %254 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %256 = buffer %255#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <i32>
    %257 = cmpi ne, %256, %234 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <i1>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i1>
    %260:7 = fork [7] %259 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %261 = buffer %260#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer86"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %261, %251 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %260#5, %222#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %260#4, %228#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %260#3, %215#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %262 = buffer %255#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer80"} : <i32>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer81"} : <i32>
    %264 = buffer %260#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer85"} : <i1>
    %trueResult_76, %falseResult_77 = cond_br %264, %263 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %265 = buffer %233#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i2>
    %trueResult_78, %falseResult_79 = cond_br %260#0, %265 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i2>
    sink %falseResult_79 {handshake.name = "sink24"} : <i2>
    %266 = buffer %result_66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <>
    %trueResult_80, %falseResult_81 = cond_br %260#1, %266 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %267 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer99"} : <i32>
    %268 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer136"} : <i32>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer137"} : <i32>
    %270 = mux %282#0 [%267, %269, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %271 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer100"} : <i32>
    %272 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer138"} : <i32>
    %273 = mux %282#1 [%271, %272, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %274 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer98"} : <i32>
    %275 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer139"} : <i32>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer140"} : <i32>
    %277 = mux %282#2 [%274, %276, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %278 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer141"} : <i32>
    %279 = mux %282#3 [%15, %278, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %280 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer146"} : <i2>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer147"} : <i2>
    %282:4 = fork [4] %281 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %283 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %284 = constant %283 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %285 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %286 = constant %285 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %287 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %288 = constant %287 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 3 : i32} : <>, <i32>
    %289 = buffer %273, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer143"} : <i32>
    %290 = shli %289, %286 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %291 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer142"} : <i32>
    %292 = shli %291, %284 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %293 = buffer %290, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer148"} : <i32>
    %294 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer149"} : <i32>
    %295 = xori %293, %294 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i32>
    %296 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer145"} : <i32>
    %297 = shli %296, %288 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %298 = buffer %295, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer150"} : <i32>
    %299 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer151"} : <i32>
    %300 = xori %298, %299 {handshake.bb = 6 : ui32, handshake.name = "xori6"} : <i32>
    %301 = buffer %277, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer144"} : <i32>
    %302 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer152"} : <i32>
    %303 = xori %302, %301 {handshake.bb = 6 : ui32, handshake.name = "xori7"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %303, %0#2 : <i32>, <>
  }
}

