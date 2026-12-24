module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.076923077000000006 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %6:3 = fork [3] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %6#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %6#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %6#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i2} : <>, <i2>
    %11:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %14 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %17 = addi %8#2, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %19 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %20 = cmpi ult, %19, %14 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %22:5 = fork [5] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %24 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %25 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#4, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %26 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i2>
    %trueResult_8, %falseResult_9 = cond_br %22#0, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_10, %falseResult_11 = cond_br %22#3, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %22#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %27 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i2>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i2>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i2> to <i32>
    %30:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %31 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %32 = subi %31, %29 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %33 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %34 = extui %33 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %35 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %36 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %37 = mux %47#1 [%34, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %47#2 [%35, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %42 = mux %47#0 [%28#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %43 = mux %47#3 [%36, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%30#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %47:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %52:4 = fork [4] %51 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %55:4 = fork [4] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %58:4 = fork [4] %57 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %59 = shli %41#1, %58#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %60 = xori %41#0, %59 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %63 = shrui %62#1, %55#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %64 = xori %62#0, %63 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %67 = shli %66#1, %52#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %68 = xori %66#0, %67 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %71 = buffer %58#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %72 = shli %70#1, %71 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %73 = xori %70#0, %72 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %76 = buffer %55#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %77 = shrui %75#1, %76 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %78 = xori %75#0, %77 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %81 = buffer %52#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %82 = shli %80#1, %81 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %83 = xori %80#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %86 = buffer %58#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %87 = shli %85#1, %86 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %88 = xori %85#0, %87 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %91 = buffer %55#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %92 = shrui %90#1, %91 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %93 = xori %90#0, %92 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %96 = buffer %52#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %97 = shli %95#1, %96 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %98 = xori %95#0, %97 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %101 = buffer %58#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %102 = shli %100#1, %101 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %103 = xori %100#0, %102 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %106 = buffer %55#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %107 = shrui %105#1, %106 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %108 = xori %105#0, %107 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %111 = buffer %52#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %112 = shli %110#1, %111 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %113 = xori %110#0, %112 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %114 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %116 = addi %115, %49 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %119 = cmpi ne, %118#1, %46#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %121:5 = fork [5] %120 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i1>
    %122 = buffer %118#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %121#4, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %123 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %121#3, %123 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %124:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %125 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i2>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %121#0, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i2>
    %127 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %121#2, %127 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %128 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_22, %falseResult_23 = cond_br %121#1, %128 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %129 = mux %134#1 [%24, %124#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = mux %134#2 [%trueResult_6, %124#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %131 = mux %134#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i2>, <i2>] to <i2>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i2>
    %133:2 = fork [2] %132 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i2>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %134:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %135:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    %136 = constant %135#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i2} : <>, <i2>
    %137 = cmpi ne, %133#1, %136 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i2>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i1>
    %139:5 = fork [5] %138 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <i1>
    %140 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %139#1, %140 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %141 = constant %135#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %139#4, %141 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %142 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %139#0, %133#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i2>
    sink %falseResult_31 {handshake.name = "sink9"} : <i2>
    %trueResult_32, %falseResult_33 = cond_br %139#2, %135#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %143 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %139#3, %143 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %144 = mux %154#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %147:2 = fork [2] %146 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i32>
    %148 = mux %154#2 [%142, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = mux %154#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i2>, <i2>] to <i2>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i2>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i2>
    %152:2 = fork [2] %151 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i2>
    %153 = extui %152#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i2> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %154:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i1>
    %155 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %156 = constant %155 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %157 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %158 = constant %157 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %159 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %160 = constant %159 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %161 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %162 = constant %161 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %163 = shli %147#1, %162 {handshake.bb = 5 : ui32, handshake.name = "shli8"} : <i32>
    %164 = xori %147#0, %163 {handshake.bb = 5 : ui32, handshake.name = "xori12"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i32>
    %167 = shrui %166#1, %160 {handshake.bb = 5 : ui32, handshake.name = "shrui4"} : <i32>
    %168 = xori %166#0, %167 {handshake.bb = 5 : ui32, handshake.name = "xori13"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i32>
    %170:2 = fork [2] %169 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i32>
    %171 = shli %170#1, %158 {handshake.bb = 5 : ui32, handshake.name = "shli9"} : <i32>
    %172 = xori %170#0, %171 {handshake.bb = 5 : ui32, handshake.name = "xori14"} : <i32>
    %173 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i32>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i32>
    %175 = addi %174, %156 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i32>
    %177:2 = fork [2] %176 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i32>
    %178 = cmpi ne, %177#1, %153 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i1>
    %180:4 = fork [4] %179 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i1>
    %181 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %180#3, %181 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %182 = buffer %177#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %180#2, %182 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %183 = buffer %152#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i2>
    %trueResult_42, %falseResult_43 = cond_br %180#0, %183 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i2>
    sink %falseResult_43 {handshake.name = "sink12"} : <i2>
    %184 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <>
    %trueResult_44, %falseResult_45 = cond_br %180#1, %184 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %185 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %185, %0#0 : <i32>, <>
  }
}

