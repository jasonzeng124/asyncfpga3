module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %7:6 = fork [6] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %7#5, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %7#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %7#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %7#2, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -368449945 : i30} : <>, <i30>
    %trueResult_6, %falseResult_7 = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i30>
    sink %trueResult_6 {handshake.name = "sink2"} : <i30>
    %9 = extsi %falseResult_7 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i30> to <i31>
    %10 = extui %9 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %11 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -59837582 : i27} : <>, <i27>
    %trueResult_8, %falseResult_9 = cond_br %7#1, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i27>
    sink %trueResult_8 {handshake.name = "sink3"} : <i27>
    %12 = extsi %falseResult_9 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %13 = extui %12 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %14:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %16 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %17:5 = fork [5] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %18 = constant %17#4 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1150833019 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %21 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %24 = addi %14#2, %23 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %25 = andi %15, %16 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %26 = cmpi ult, %24, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %28:8 = fork [8] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %29 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %28#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %30 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %32 = constant %17#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %28#2, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %33 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %34 = extui %33 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %trueResult_14, %falseResult_15 = cond_br %28#7, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %35 = constant %17#2 {handshake.bb = 1 : ui32, handshake.name = "constant27", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %28#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %36 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %37 = extui %36 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %28#6, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %38 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i2>
    %trueResult_20, %falseResult_21 = cond_br %28#0, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i2>
    %39 = buffer %28#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %39, %17#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %28#4, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %40:2 = fork [2] %falseResult_21 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %41 = extui %40#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i32>
    %42:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %43 = constant %42#4 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -1150833019 : i32} : <>, <i32>
    %44 = subi %falseResult_25, %41 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %45 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %47 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %48 = extsi %47 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %49 = extui %48 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %50 = constant %42#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %51 = extsi %50 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %52 = extui %51 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %53 = mux %69#1 [%46, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = mux %69#2 [%49, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %56:4 = fork [4] %55 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %57 = mux %69#3 [%falseResult_15, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = mux %69#4 [%52, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %61 = mux %69#5 [%43, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %63:3 = fork [3] %62 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %64 = mux %69#0 [%40#0, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i2>, <i2>] to <i2>
    %65 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %66 = mux %69#6 [%65, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%42#3, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %69:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 4 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i32} : <>, <i32>
    %74:4 = fork [4] %73 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %75 = xori %60#1, %63#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %76 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %77 = addi %76, %75 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %78 = buffer %56#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %79 = shrui %78, %74#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %80 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %81 = addi %80, %79 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %82:4 = fork [4] %81 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %83 = buffer %56#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %84 = buffer %63#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %85 = xori %84, %83 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %86 = buffer %60#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %87 = addi %86, %85 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %88 = shrui %82#3, %74#2 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %89 = addi %87, %88 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %90:3 = fork [3] %89 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %91 = buffer %56#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %92 = xori %91, %82#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %93 = buffer %63#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %94 = addi %93, %92 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %95 = shrui %90#2, %74#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %96 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %97 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %98 = addi %96, %97 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %100 = xori %82#1, %90#1 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %101 = buffer %56#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %102 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %103 = addi %101, %102 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %104 = buffer %74#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %105 = shrui %99#1, %104 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %106 = addi %103, %105 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %107 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %108 = addi %107, %71 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %110 = cmpi ne, %109#1, %68#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %112:8 = fork [8] %111 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %113 = buffer %109#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %112#7, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %112#6, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %114 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %116 = buffer %82#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %112#5, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %117:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %118 = buffer %90#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %112#4, %118 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %119:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %112#3, %99#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %120:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %121 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i2>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i2>
    %trueResult_36, %falseResult_37 = cond_br %112#0, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    %123 = buffer %68#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %112#2, %123 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %124 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <>
    %trueResult_40, %falseResult_41 = cond_br %112#1, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %125 = mux %135#1 [%31#0, %120#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %126 = mux %135#2 [%31#1, %117#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %127 = mux %135#3 [%31#2, %119#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %128 = mux %135#4 [%31#3, %115#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %129 = mux %135#5 [%34, %115#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = mux %135#6 [%trueResult_14, %117#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %131 = mux %135#7 [%37, %119#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %132 = mux %135#8 [%trueResult_18, %120#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %133 = mux %135#0 [%trueResult_20, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i2>, <i2>] to <i2>
    %134:2 = fork [2] %133 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i2>
    %result_42, %index_43 = control_merge [%trueResult_22, %falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %135:9 = fork [9] %index_43 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %136:3 = fork [3] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <>
    %137 = constant %136#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i2} : <>, <i2>
    %138 = buffer %134#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i2>
    %139 = cmpi ne, %138, %137 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %140:11 = fork [11] %139 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %140#1, %129 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %140#2, %130 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %140#3, %131 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %140#4, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %141 = constant %136#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %140#10, %141 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %142 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i1>
    %143 = extui %142 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %140#0, %134#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i2>
    sink %falseResult_55 {handshake.name = "sink18"} : <i2>
    %trueResult_56, %falseResult_57 = cond_br %140#5, %136#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %140#6, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %140#7, %127 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %140#8, %126 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %140#9, %128 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %144 = buffer %168#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i1>
    %145 = mux %144 [%trueResult_44, %trueResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %147:2 = fork [2] %146 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i32>
    %148 = mux %168#2 [%trueResult_46, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = mux %168#3 [%trueResult_48, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %152:2 = fork [2] %151 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i32>
    %153 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i32>
    %154 = buffer %168#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i1>
    %155 = buffer %trueResult_74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i32>
    %156 = mux %154 [%153, %155] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i32>
    %159 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i32>
    %160 = mux %168#5 [%143, %159] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %161 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i2>
    %162 = mux %168#0 [%trueResult_54, %161] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i2>, <i2>] to <i2>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i2>
    %164:2 = fork [2] %163 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i2>
    %165 = extui %164#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i2> to <i32>
    %166 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <>
    %167 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <>
    %result_66, %index_67 = control_merge [%166, %167]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %168:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i1>
    %169 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %170 = constant %169 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %171 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %172 = constant %171 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 3 : i32} : <>, <i32>
    %173 = xori %152#1, %158#1 {handshake.bb = 5 : ui32, handshake.name = "xori4"} : <i32>
    %174 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %176 = addi %175, %173 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %177 = shrui %147#1, %172 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %178 = addi %176, %177 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i32>
    %179 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %180 = addi %179, %170 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %182 = cmpi ne, %181#1, %165 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %183:7 = fork [7] %182 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %184 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %185 = buffer %183#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i1>
    %186 = buffer %185, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %186, %184 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %187 = buffer %183#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %187, %152#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %188 = buffer %183#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %188, %158#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %189 = buffer %183#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_74, %falseResult_75 = cond_br %189, %147#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %183#2, %181#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %trueResult_78, %falseResult_79 = cond_br %183#0, %164#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i2>
    sink %falseResult_79 {handshake.name = "sink24"} : <i2>
    %trueResult_80, %falseResult_81 = cond_br %183#1, %result_66 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %190 = mux %195#0 [%falseResult_5, %falseResult_59, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %191 = mux %195#1 [%10, %falseResult_61, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %192 = mux %195#2 [%falseResult, %falseResult_63, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %193 = mux %195#3 [%13, %falseResult_65, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %194 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i2>
    %195:4 = fork [4] %194 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %196 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %197 = constant %196 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 2 : i32} : <>, <i32>
    %198 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %199 = constant %198 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %200 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %201 = constant %200 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 3 : i32} : <>, <i32>
    %202 = shli %191, %199 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %203 = shli %190, %197 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i32>
    %205 = xori %202, %204 {handshake.bb = 6 : ui32, handshake.name = "xori5"} : <i32>
    %206 = shli %193, %201 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %207 = xori %205, %206 {handshake.bb = 6 : ui32, handshake.name = "xori6"} : <i32>
    %208 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %209 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i32>
    %210 = xori %209, %208 {handshake.bb = 6 : ui32, handshake.name = "xori7"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %210, %0#2 : <i32>, <>
  }
}

