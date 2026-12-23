module {
  handshake.func @quadrec(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -1150833019 : i32} : <>, <i32>
    %5 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer134"} : <i1>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer135"} : <i1>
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
    %13 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer139"} : <i27>
    %14 = extsi %13 {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i27> to <i30>
    %15 = extui %14 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i30> to <i32>
    %16 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer142"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer143"} : <i32>
    %18:3 = fork [3] %17 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %19 = trunci %18#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %20 = constant %26#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i3} : <>, <i3>
    %21 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer144"} : <>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer145"} : <>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %24 = constant %23#4 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -1150833019 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %27 = constant %26#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %30 = addi %18#2, %29 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %31 = andi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %32 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer146"} : <i32>
    %33 = cmpi ult, %32, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer148"} : <i1>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer149"} : <i1>
    %36:8 = fork [8] %35 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %37 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %36#1, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink5"} : <i1>
    %38 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer150"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer151"} : <i32>
    %41:4 = fork [4] %40 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %42 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -59837582 : i27} : <>, <i27>
    %trueResult_12, %falseResult_13 = cond_br %36#2, %42 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i27>
    sink %falseResult_13 {handshake.name = "sink6"} : <i27>
    %43 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer152"} : <i27>
    %44 = extsi %43 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i27> to <i30>
    %45 = extui %44 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i30> to <i32>
    %46 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %36#7, %47 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %48 = constant %23#2 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -368449945 : i30} : <>, <i30>
    %trueResult_16, %falseResult_17 = cond_br %36#3, %48 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i30>
    sink %falseResult_17 {handshake.name = "sink7"} : <i30>
    %49 = extsi %trueResult_16 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i30> to <i31>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer155"} : <i31>
    %51 = extui %50 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i31> to <i32>
    %trueResult_18, %falseResult_19 = cond_br %36#6, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %52 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer147"} : <i3>
    %trueResult_20, %falseResult_21 = cond_br %36#0, %52 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <i3>
    %trueResult_22, %falseResult_23 = cond_br %36#5, %23#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %36#4, %18#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink9"} : <i32>
    %53 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer159"} : <i3>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %55 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer163"} : <i3>
    %56 = extui %55 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %57:5 = fork [5] %falseResult_23 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %58 = constant %57#4 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1150833019 : i32} : <>, <i32>
    %59 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer161"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer162"} : <i32>
    %61 = subi %60, %56 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %62 = constant %57#0 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %63 = extui %62 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %64 = constant %57#1 {handshake.bb = 2 : ui32, handshake.name = "constant29", value = -59837582 : i27} : <>, <i27>
    %65 = extsi %64 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i27> to <i30>
    %66 = extui %65 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i30> to <i32>
    %67 = constant %57#2 {handshake.bb = 2 : ui32, handshake.name = "constant30", value = -368449945 : i30} : <>, <i30>
    %68 = extsi %67 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i30> to <i31>
    %69 = extui %68 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i31> to <i32>
    %70 = mux %93#1 [%63, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %71 = buffer %93#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %72 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %74 = mux %71 [%66, %73] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %75:4 = fork [4] %74 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %76 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %77 = mux %93#3 [%falseResult_15, %76] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %79 = mux %93#4 [%69, %78] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %81 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i32>
    %83 = mux %93#5 [%58, %82] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %84:3 = fork [3] %83 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %85 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i3>
    %86 = mux %93#0 [%54#0, %85] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %87 = mux %93#6 [%61, %trueResult_38] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %result, %index = control_merge [%57#3, %trueResult_40]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %91 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %93:7 = fork [7] %92 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %94 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %95 = constant %94 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 8 : i32} : <>, <i32>
    %96 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %97 = constant %96 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 3 : i32} : <>, <i32>
    %98:8 = fork [8] %97 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %99 = buffer %80#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %100 = buffer %84#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %101 = xori %99, %100 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %102 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %103 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %104 = addi %102, %103 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %105 = shrui %75#3, %98#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %106 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %108 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %110 = addi %107, %109 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %113:4 = fork [4] %112 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %114 = buffer %84#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %116 = xori %115, %75#2 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %117 = buffer %80#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %119 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %121 = addi %118, %120 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %122 = buffer %98#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %123 = shrui %113#3, %122 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %124 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %126 = addi %125, %123 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %129:4 = fork [4] %128 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %130 = buffer %75#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %131 = xori %130, %113#2 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %132 = buffer %84#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %133 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %134 = addi %132, %133 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %135 = buffer %98#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %136 = shrui %129#3, %135 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %137 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %139 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %141 = addi %138, %140 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %142:4 = fork [4] %141 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %143 = buffer %113#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %144 = xori %143, %129#2 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %145 = buffer %75#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %146 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %147 = addi %145, %146 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %148 = buffer %98#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %149 = shrui %142#3, %148 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %150 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %152 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %154 = addi %151, %153 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %155:4 = fork [4] %154 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %156 = buffer %129#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %157 = buffer %142#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %159 = xori %156, %158 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %160 = buffer %113#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %161 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %162 = addi %160, %161 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %163 = buffer %98#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %164 = shrui %155#3, %163 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %165 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %167 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %169 = addi %166, %168 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %172:4 = fork [4] %171 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %173 = buffer %142#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %174 = buffer %155#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %175 = xori %173, %174 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %176 = buffer %129#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %177 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i32>
    %179 = addi %176, %178 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %180 = buffer %98#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %181 = shrui %172#3, %180 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %182 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i32>
    %184 = addi %183, %181 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %187:3 = fork [3] %186 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %188 = buffer %155#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i32>
    %189 = xori %188, %172#2 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %190 = buffer %142#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %192 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i32>
    %194 = addi %191, %193 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %195 = buffer %98#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %196 = shrui %187#2, %195 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %197 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i32>
    %198 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i32>
    %199 = addi %197, %198 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %202 = buffer %172#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %203 = xori %202, %187#1 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %204 = buffer %155#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i32>
    %205 = buffer %203, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %206 = addi %204, %205 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %207 = buffer %98#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %208 = shrui %201#1, %207 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %209 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i32>
    %211 = buffer %208, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i32>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i32>
    %213 = addi %210, %212 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %214 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %216 = addi %215, %95 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %218:2 = fork [2] %217 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %219 = cmpi ne, %218#1, %90#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i1>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i1>
    %222:8 = fork [8] %221 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %223 = buffer %218#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i32>
    %224 = buffer %222#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %224, %223 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink11"} : <i32>
    %225 = buffer %222#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %225, %213 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %226:2 = fork [2] %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %227 = buffer %172#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %222#5, %227 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %228:2 = fork [2] %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %222#4, %187#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %229:2 = fork [2] %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %230 = buffer %222#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %230, %201#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %231:2 = fork [2] %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %232 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %222#0, %232 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <i3>
    %233 = buffer %90#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %234 = buffer %222#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %234, %233 {handshake.bb = 3 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink12"} : <i32>
    %235 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <>
    %trueResult_40, %falseResult_41 = cond_br %222#1, %236 {handshake.bb = 3 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %237 = mux %256#1 [%41#0, %231#1] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %238 = mux %256#2 [%41#1, %228#1] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %239 = mux %256#3 [%41#2, %229#1] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %240 = mux %256#4 [%41#3, %226#1] {handshake.bb = 4 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %241 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer153"} : <i32>
    %242 = mux %256#5 [%241, %226#0] {handshake.bb = 4 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %243 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer154"} : <i32>
    %244 = mux %256#6 [%243, %228#0] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %245 = mux %256#7 [%51, %229#0] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %246 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer156"} : <i32>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer157"} : <i32>
    %248 = mux %256#8 [%247, %231#0] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %249 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer158"} : <i3>
    %250 = mux %256#0 [%249, %falseResult_37] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer170"} : <i3>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer171"} : <i3>
    %253:2 = fork [2] %252 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i3>
    %254 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer160"} : <>
    %result_42, %index_43 = control_merge [%254, %falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %255 = buffer %index_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer173"} : <i1>
    %256:9 = fork [9] %255 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %257 = buffer %result_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer172"} : <>
    %258:3 = fork [3] %257 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %259 = constant %258#0 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 0 : i3} : <>, <i3>
    %260 = cmpi ne, %253#1, %259 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer174"} : <i1>
    %262 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer175"} : <i1>
    %263:11 = fork [11] %262 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %263#1, %242 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %264 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer168"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %263#2, %264 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %265 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer169"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %263#3, %265 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink15"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %263#4, %248 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %266 = constant %258#1 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %trueResult_52, %falseResult_53 = cond_br %263#10, %266 {handshake.bb = 4 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %falseResult_53 {handshake.name = "sink17"} : <i1>
    %267 = extui %trueResult_52 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_54, %falseResult_55 = cond_br %263#0, %253#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_55 {handshake.name = "sink18"} : <i3>
    %trueResult_56, %falseResult_57 = cond_br %263#5, %258#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %268 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer164"} : <i32>
    %trueResult_58, %falseResult_59 = cond_br %263#6, %268 {handshake.bb = 4 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    sink %trueResult_58 {handshake.name = "sink19"} : <i32>
    %269 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer166"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %263#7, %269 {handshake.bb = 4 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %trueResult_60 {handshake.name = "sink20"} : <i32>
    %270 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer165"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %263#8, %270 {handshake.bb = 4 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    sink %trueResult_62 {handshake.name = "sink21"} : <i32>
    %271 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer167"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %263#9, %271 {handshake.bb = 4 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_64 {handshake.name = "sink22"} : <i32>
    %272 = buffer %299#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer113"} : <i1>
    %273 = buffer %trueResult_68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer124"} : <i32>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer125"} : <i32>
    %275 = mux %272 [%trueResult_44, %274] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %276:2 = fork [2] %275 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %277 = buffer %trueResult_70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer126"} : <i32>
    %278 = mux %299#2 [%trueResult_46, %277] {handshake.bb = 5 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %279 = buffer %trueResult_72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer127"} : <i32>
    %280 = mux %299#3 [%trueResult_48, %279] {handshake.bb = 5 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %281 = buffer %280, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer104"} : <i32>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer105"} : <i32>
    %283:2 = fork [2] %282 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i32>
    %284 = buffer %trueResult_74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer128"} : <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer129"} : <i32>
    %286 = mux %299#4 [%trueResult_50, %285] {handshake.bb = 5 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer106"} : <i32>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer107"} : <i32>
    %289:2 = fork [2] %288 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i32>
    %290 = buffer %trueResult_76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer130"} : <i32>
    %291 = mux %299#5 [%267, %290] {handshake.bb = 5 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %292 = buffer %trueResult_78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer131"} : <i3>
    %293 = mux %299#0 [%trueResult_54, %292] {handshake.bb = 5 : ui32, handshake.name = "mux21"} : <i1>, [<i3>, <i3>] to <i3>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer110"} : <i3>
    %295:2 = fork [2] %294 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i3>
    %296 = extui %295#1 {handshake.bb = 5 : ui32, handshake.name = "extui10"} : <i3> to <i32>
    %297 = buffer %trueResult_80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer132"} : <>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer133"} : <>
    %result_66, %index_67 = control_merge [%trueResult_56, %298]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %299:6 = fork [6] %index_67 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %300 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %301 = constant %300 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %302 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %303 = constant %302 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 3 : i32} : <>, <i32>
    %304 = xori %283#1, %289#1 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i32>
    %305 = buffer %278, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer103"} : <i32>
    %306 = buffer %304, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer114"} : <i32>
    %307 = addi %305, %306 {handshake.bb = 5 : ui32, handshake.name = "addi18"} : <i32>
    %308 = shrui %276#1, %303 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %309 = buffer %307, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer115"} : <i32>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer116"} : <i32>
    %311 = buffer %308, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer117"} : <i32>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer118"} : <i32>
    %313 = addi %310, %312 {handshake.bb = 5 : ui32, handshake.name = "addi19"} : <i32>
    %314 = buffer %291, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer108"} : <i32>
    %315 = buffer %314, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer109"} : <i32>
    %316 = addi %315, %301 {handshake.bb = 5 : ui32, handshake.name = "addi20"} : <i32>
    %317:2 = fork [2] %316 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %318 = buffer %317#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer120"} : <i32>
    %319 = cmpi ne, %318, %296 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer121"} : <i1>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer122"} : <i1>
    %322:7 = fork [7] %321 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %323 = buffer %322#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer123"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %323, %313 {handshake.bb = 5 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_70, %falseResult_71 = cond_br %322#5, %283#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %322#4, %289#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %322#3, %276#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %324 = buffer %317#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer119"} : <i32>
    %trueResult_76, %falseResult_77 = cond_br %322#2, %324 {handshake.bb = 5 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    sink %falseResult_77 {handshake.name = "sink23"} : <i32>
    %325 = buffer %295#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer111"} : <i3>
    %trueResult_78, %falseResult_79 = cond_br %322#0, %325 {handshake.bb = 5 : ui32, handshake.name = "cond_br43"} : <i1>, <i3>
    sink %falseResult_79 {handshake.name = "sink24"} : <i3>
    %326 = buffer %result_66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer112"} : <>
    %trueResult_80, %falseResult_81 = cond_br %322#1, %326 {handshake.bb = 5 : ui32, handshake.name = "cond_br44"} : <i1>, <>
    %327 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer137"} : <i32>
    %328 = buffer %falseResult_59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer176"} : <i32>
    %329 = mux %340#0 [%327, %328, %falseResult_75] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %330 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer138"} : <i32>
    %331 = buffer %falseResult_61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer177"} : <i32>
    %332 = mux %340#1 [%330, %331, %falseResult_73] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %333 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer136"} : <i32>
    %334 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer178"} : <i32>
    %335 = mux %340#2 [%333, %334, %falseResult_71] {handshake.bb = 6 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %336 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer179"} : <i32>
    %337 = mux %340#3 [%15, %336, %falseResult_69] {handshake.bb = 6 : ui32, handshake.name = "mux25"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_82, %index_83 = control_merge [%falseResult_3, %falseResult_57, %falseResult_81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %338 = buffer %index_83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer184"} : <i2>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer185"} : <i2>
    %340:4 = fork [4] %339 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i2>
    sink %result_82 {handshake.name = "sink25"} : <>
    %341 = source {handshake.bb = 6 : ui32, handshake.name = "source7"} : <>
    %342 = constant %341 {handshake.bb = 6 : ui32, handshake.name = "constant25", value = 2 : i32} : <>, <i32>
    %343 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %344 = constant %343 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %345 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %346 = constant %345 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 3 : i32} : <>, <i32>
    %347 = buffer %332, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer181"} : <i32>
    %348 = shli %347, %344 {handshake.bb = 6 : ui32, handshake.name = "shli0"} : <i32>
    %349 = buffer %329, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer180"} : <i32>
    %350 = shli %349, %342 {handshake.bb = 6 : ui32, handshake.name = "shli1"} : <i32>
    %351 = buffer %348, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer186"} : <i32>
    %352 = buffer %350, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer187"} : <i32>
    %353 = xori %351, %352 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %354 = buffer %337, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer183"} : <i32>
    %355 = shli %354, %346 {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %356 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer188"} : <i32>
    %357 = buffer %355, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer189"} : <i32>
    %358 = xori %356, %357 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %359 = buffer %335, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer182"} : <i32>
    %360 = buffer %358, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer190"} : <i32>
    %361 = xori %360, %359 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %361, %0#2 : <i32>, <>
  }
}

