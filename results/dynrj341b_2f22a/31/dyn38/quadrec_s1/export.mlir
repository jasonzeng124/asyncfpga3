module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %6:6 = fork [6] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#5, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#4, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %6#2, %4 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -368449945 : i30} : <>, <i30>
    %trueResult_6, %falseResult_7 = cond_br %6#0, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i30>
    sink %trueResult_6 {handshake.name = "sink2"} : <i30>
    %8 = extsi %falseResult_7 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i30> to <i31>
    %9 = extui %8 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %10 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -59837582 : i27} : <>, <i27>
    %trueResult_8, %falseResult_9 = cond_br %6#1, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <i27>
    sink %trueResult_8 {handshake.name = "sink3"} : <i27>
    %11 = extsi %falseResult_9 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %12 = extui %11 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %13:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %15 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i3} : <>, <i3>
    %16:5 = fork [5] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %17 = constant %16#4 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -1150833019 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %20 = constant %19#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %23 = addi %13#2, %22 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %24 = andi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %25 = cmpi ult, %23, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26:8 = fork [8] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %27 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %26#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %28 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %30 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %26#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %31 = extsi %trueResult_12 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %32 = extui %31 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %trueResult_14, %falseResult_15 = cond_br %26#7, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %33 = constant %16#2 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %26#3, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %34 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %35 = extui %34 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %26#6, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %26#0, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_22, %falseResult_23 = cond_br %26#5, %16#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %26#4, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %36:2 = fork [2] %falseResult_21 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %37 = extui %36#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %38:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %39 = constant %38#4 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1150833019 : i32} : <>, <i32>
    %40 = subi %falseResult_25, %37 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %41 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %42 = extui %41 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %43 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %44 = extsi %43 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %46 = constant %38#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %47 = extsi %46 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %49 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %51 = mux %76#1 [%42, %50] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %54 = mux %76#2 [%45, %53] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %55:4 = fork [4] %54 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %56 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %58 = mux %76#3 [%falseResult_15, %57] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %61 = mux %76#4 [%48, %60] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %63 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %65 = mux %76#5 [%39, %64] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %66:3 = fork [3] %65 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %67 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i3>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i3>
    %69 = mux %76#0 [%36#0, %68] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %70 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %72 = mux %76#6 [%40, %71] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %74 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %result, %index = control_merge [%38#3, %75]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %76:7 = fork [7] %index {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 8 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 3 : i32} : <>, <i32>
    %81:8 = fork [8] %80 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %82 = xori %62#1, %66#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %83 = addi %58, %82 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %84 = shrui %55#3, %81#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %85 = addi %83, %84 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %86:4 = fork [4] %85 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %87 = xori %66#1, %55#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %88 = addi %62#0, %87 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %89 = shrui %86#3, %81#6 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %90 = addi %88, %89 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %91:4 = fork [4] %90 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %92 = xori %55#1, %86#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %93 = addi %66#0, %92 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %94 = shrui %91#3, %81#5 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %95 = addi %93, %94 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %96:4 = fork [4] %95 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %97 = xori %86#1, %91#2 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %98 = addi %55#0, %97 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %99 = shrui %96#3, %81#4 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %100 = addi %98, %99 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %101:4 = fork [4] %100 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %102 = xori %91#1, %96#2 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %103 = addi %86#0, %102 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %104 = shrui %101#3, %81#3 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %105 = addi %103, %104 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %106:4 = fork [4] %105 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %107 = xori %96#1, %101#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %108 = addi %91#0, %107 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %109 = shrui %106#3, %81#2 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %110 = addi %108, %109 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %111:3 = fork [3] %110 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %112 = xori %101#1, %106#2 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %113 = addi %96#0, %112 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %114 = shrui %111#2, %81#1 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %115 = addi %113, %114 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %117 = xori %106#1, %111#1 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %118 = addi %101#0, %117 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %119 = shrui %116#1, %81#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %120 = addi %118, %119 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %121 = addi %51, %78 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %123 = cmpi ne, %122#1, %73#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %124:8 = fork [8] %123 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %124#7, %122#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %124#6, %120 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %125:2 = fork [2] %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %124#5, %106#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %126:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %124#4, %111#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %127:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %124#3, %116#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %128:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %124#0, %69 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i3>
    %trueResult_38, %falseResult_39 = cond_br %124#2, %73#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %124#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %129 = mux %139#1 [%29#0, %128#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = mux %139#2 [%29#1, %126#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %131 = mux %139#3 [%29#2, %127#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %132 = mux %139#4 [%29#3, %125#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %133 = mux %139#5 [%32, %125#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %134 = mux %139#6 [%trueResult_14, %126#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %135 = mux %139#7 [%35, %127#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %136 = mux %139#8 [%trueResult_18, %128#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %137 = mux %139#0 [%trueResult_20, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %138:2 = fork [2] %137 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i3>
    %result_42, %index_43 = control_merge [%trueResult_22, %falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %139:9 = fork [9] %index_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %140:3 = fork [3] %result_42 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %141 = constant %140#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i3} : <>, <i3>
    %142 = cmpi ne, %138#1, %141 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %143:11 = fork [11] %142 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %143#1, %133 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %143#2, %134 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %143#3, %135 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %143#4, %136 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %144 = constant %140#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %143#10, %144 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %145 = extui %trueResult_52 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %143#0, %138#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_55 {handshake.name = "sink18"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %143#5, %140#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %trueResult_58, %falseResult_59 = cond_br %143#6, %129 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %143#7, %131 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %143#8, %130 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %143#9, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %146 = mux %163#1 [%trueResult_44, %trueResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i32>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <i32>
    %149:2 = fork [2] %148 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %150 = mux %163#2 [%trueResult_46, %trueResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %151 = mux %163#3 [%trueResult_48, %trueResult_72] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %152 = buffer %151, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i32>
    %153:2 = fork [2] %152 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %154 = mux %163#4 [%trueResult_50, %trueResult_74] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %155 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i32>
    %157 = mux %163#5 [%145, %trueResult_76] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %158 = mux %163#0 [%trueResult_54, %trueResult_78] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i3>, <i3>] to <i3>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i3>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i3>
    %161:2 = fork [2] %160 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i3>
    %162 = extui %161#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %result_66, %index_67 = control_merge [%trueResult_56, %trueResult_80]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %163:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %164 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %165 = constant %164 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %166 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %167 = constant %166 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 3 : i32} : <>, <i32>
    %168 = xori %153#1, %156#1 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i32>
    %169 = buffer %150, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i32>
    %170 = addi %169, %168 {handshake.bb = 5 : ui32, handshake.name = "addi18"} : <i32>
    %171 = shrui %149#1, %167 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %172 = addi %170, %171 {handshake.bb = 5 : ui32, handshake.name = "addi19"} : <i32>
    %173 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i32>
    %175 = addi %174, %165 {handshake.bb = 5 : ui32, handshake.name = "addi20"} : <i32>
    %176:2 = fork [2] %175 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %177 = cmpi ne, %176#1, %162 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %178:7 = fork [7] %177 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %178#6, %172 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %178#5, %153#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %178#4, %156#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %178#3, %149#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %178#2, %176#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %trueResult_78, %falseResult_79 = cond_br %178#0, %161#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i3>
    sink %falseResult_79 {handshake.name = "sink24"} : <i3>
    %179 = buffer %result_66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <>
    %trueResult_80, %falseResult_81 = cond_br %178#1, %180 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %181 = mux %185#0 [%falseResult_5, %falseResult_59, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %182 = mux %185#1 [%9, %falseResult_61, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %183 = mux %185#2 [%falseResult, %falseResult_63, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %184 = mux %185#3 [%12, %falseResult_65, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %185:4 = fork [4] %index_83 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %186 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %187 = constant %186 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 2 : i32} : <>, <i32>
    %188 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %189 = constant %188 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %190 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %191 = constant %190 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 3 : i32} : <>, <i32>
    %192 = shli %182, %189 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %193 = shli %181, %187 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %194 = xori %192, %193 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %195 = shli %184, %191 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %196 = xori %194, %195 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %197 = xori %196, %183 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %197, %0#2 : <i32>, <>
  }
}

