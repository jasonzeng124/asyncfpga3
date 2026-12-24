module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer81"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %11 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %12 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 7 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %19 = addi %9#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %21 = cmpi ult, %19, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <i1>
    %24:5 = fork [5] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %25 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %24#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %26 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %24#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %24#0, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %24#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %24#2, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %27:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i3>
    %28 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %29:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %30 = subi %falseResult_13, %28 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %31 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %33 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i32>
    %35 = mux %48#1 [%32, %34] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %38 = mux %48#2 [%falseResult_7, %37] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %40 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i3>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i3>
    %42 = mux %48#0 [%27#0, %41] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %43 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %44 = mux %48#3 [%30, %43] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %46 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <>
    %result, %index = control_merge [%29#1, %47]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %48:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 8 : i32} : <>, <i32>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %53:8 = fork [8] %52 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %56:8 = fork [8] %55 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %59:8 = fork [8] %58 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %60 = shli %39#1, %59#7 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %61 = buffer %39#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %62 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %63 = xori %61, %62 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %67 = shrui %66#1, %56#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %68 = xori %66#0, %67 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %72 = shli %71#1, %53#7 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %73 = xori %71#0, %72 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %75 = buffer %59#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %76 = shli %74#1, %75 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %77 = xori %74#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %81 = buffer %56#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %82 = shrui %80#1, %81 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %83 = xori %80#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %85 = buffer %53#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %86 = shli %84#1, %85 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %87 = xori %84#0, %86 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %88:2 = fork [2] %87 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %89 = buffer %59#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %90 = shli %88#1, %89 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %91 = buffer %88#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %92 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %93 = xori %91, %92 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %96 = buffer %56#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %97 = buffer %95#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %98 = buffer %97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %99 = shrui %98, %96 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %100 = buffer %95#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %101 = buffer %100, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %102 = xori %101, %99 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %103:2 = fork [2] %102 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %104 = buffer %53#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %105 = shli %103#1, %104 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %106 = xori %103#0, %105 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %109 = buffer %59#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %110 = shli %108#1, %109 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %111 = xori %108#0, %110 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %115 = buffer %56#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %116 = shrui %114#1, %115 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %117 = xori %114#0, %116 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %119 = buffer %53#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %120 = shli %118#1, %119 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %121 = xori %118#0, %120 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %123 = buffer %59#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %124 = shli %122#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %125 = buffer %122#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %126 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %127 = xori %125, %126 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %130 = buffer %56#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %131 = shrui %129#1, %130 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %133 = xori %129#0, %132 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %134:2 = fork [2] %133 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %135 = buffer %53#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %136 = shli %134#1, %135 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %137 = xori %134#0, %136 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %139:2 = fork [2] %138 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %140 = buffer %59#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %141 = shli %139#1, %140 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %143 = xori %139#0, %142 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %145:2 = fork [2] %144 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %146 = buffer %56#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %147 = shrui %145#1, %146 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %148 = xori %145#0, %147 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %149:2 = fork [2] %148 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %150 = buffer %53#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %151 = shli %149#1, %150 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %152 = buffer %149#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %153 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %154 = xori %152, %153 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %157 = buffer %59#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %158 = shli %156#1, %157 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %159 = xori %156#0, %158 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i32>
    %161:2 = fork [2] %160 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %162 = buffer %56#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %163 = shrui %161#1, %162 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %164 = xori %161#0, %163 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %167 = buffer %53#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %168 = shli %166#1, %167 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i32>
    %169 = buffer %166#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %170 = buffer %168, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i32>
    %171 = xori %169, %170 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %173:2 = fork [2] %172 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %174 = buffer %59#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %175 = shli %173#1, %174 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i32>
    %176 = buffer %173#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %177 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %179 = xori %176, %178 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %180:2 = fork [2] %179 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %181 = buffer %56#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %182 = shrui %180#1, %181 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %183 = xori %180#0, %182 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %185:2 = fork [2] %184 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %186 = buffer %53#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %187 = shli %185#1, %186 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i32>
    %188 = xori %185#0, %187 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %189 = addi %35, %50 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %190:2 = fork [2] %189 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %191 = cmpi ne, %190#1, %45#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %192:5 = fork [5] %191 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %192#4, %190#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %193 = buffer %192#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i1>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %194, %188 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %195:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %192#0, %42 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %196 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %197 = buffer %192#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %197, %196 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %192#1, %result {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %198 = mux %203#1 [%26, %195#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %199 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer87"} : <i32>
    %200 = mux %203#2 [%199, %195#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %201 = mux %203#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %202:2 = fork [2] %201 {handshake.bb = 4 : ui32, handshake.name = "fork41"} : <i3>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %203:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork42"} : <i1>
    %204:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork43"} : <>
    %205 = constant %204#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %206 = cmpi ne, %202#1, %205 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer88"} : <i1>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer89"} : <i1>
    %209:5 = fork [5] %208 {handshake.bb = 4 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %209#1, %200 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %210 = constant %204#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %209#4, %210 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %211 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %209#0, %202#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    sink %falseResult_31 {handshake.name = "sink9"} : <i3>
    %trueResult_32, %falseResult_33 = cond_br %209#2, %204#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %209#3, %198 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %212 = mux %222#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i32>
    %215:2 = fork [2] %214 {handshake.bb = 5 : ui32, handshake.name = "fork45"} : <i32>
    %216 = mux %222#2 [%211, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %217 = mux %222#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i3>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i3>
    %220:2 = fork [2] %219 {handshake.bb = 5 : ui32, handshake.name = "fork46"} : <i3>
    %221 = extui %220#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %222:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i1>
    %223 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %224 = constant %223 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %225 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %226 = constant %225 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %227 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %228 = constant %227 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %229 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %230 = constant %229 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %231 = shli %215#1, %230 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i32>
    %232 = xori %215#0, %231 {handshake.bb = 5 : ui32, handshake.name = "xori24"} : <i32>
    %233:2 = fork [2] %232 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i32>
    %234 = shrui %233#1, %228 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %235 = xori %233#0, %234 {handshake.bb = 5 : ui32, handshake.name = "xori25"} : <i32>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i32>
    %237 = buffer %236, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i32>
    %238:2 = fork [2] %237 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <i32>
    %239 = shli %238#1, %226 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i32>
    %240 = xori %238#0, %239 {handshake.bb = 5 : ui32, handshake.name = "xori26"} : <i32>
    %241 = addi %216, %224 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer80"} : <i32>
    %244:2 = fork [2] %243 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i32>
    %245 = cmpi ne, %244#1, %221 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %246:4 = fork [4] %245 {handshake.bb = 5 : ui32, handshake.name = "fork51"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %246#3, %240 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %246#2, %244#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %246#0, %220#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink12"} : <i3>
    %247 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <>
    %trueResult_44, %falseResult_45 = cond_br %246#1, %248 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %249 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer90"} : <i32>
    %250 = buffer %index_47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer91"} : <i2>
    %251 = mux %250 [%falseResult, %249, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %251, %0#0 : <i32>, <>
  }
}

