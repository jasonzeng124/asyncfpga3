module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %6 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %9 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %10:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %13 = constant %12#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 7 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %16 = addi %7#2, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17 = andi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %18 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %19 = cmpi ult, %18, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:5 = fork [5] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %21 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %22 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#0, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %20#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %20#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %23:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i3>
    %24 = buffer %23#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i3>
    %25 = extui %24 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %26:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %27 = subi %falseResult_13, %25 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %28 = constant %26#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %29 = extui %28 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %30 = mux %41#1 [%29, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %41#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %35 = mux %41#0 [%23#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %36 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %37 = mux %41#3 [%36, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%26#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %41:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 8 : i32} : <>, <i32>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %46:8 = fork [8] %45 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %49:8 = fork [8] %48 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %52:8 = fork [8] %51 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %53 = shli %34#1, %52#7 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %54 = xori %34#0, %53 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %56 = shrui %55#1, %49#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %57 = xori %55#0, %56 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %58 = buffer %57, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %60 = shli %59#1, %46#7 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %61 = xori %59#0, %60 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %63 = shli %62#1, %52#6 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %64 = xori %62#0, %63 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %66 = shrui %65#1, %49#6 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %67 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %68 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %69 = xori %67, %68 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %71 = buffer %46#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %72 = shli %70#1, %71 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %73 = xori %70#0, %72 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %75 = buffer %52#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %76 = shli %74#1, %75 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %77 = xori %74#0, %76 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %80 = buffer %49#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %81 = shrui %79#1, %80 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %82 = xori %79#0, %81 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %84 = buffer %46#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %85 = shli %83#1, %84 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %86 = xori %83#0, %85 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %88 = buffer %52#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %89 = shli %87#1, %88 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %90 = xori %87#0, %89 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %92 = buffer %49#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %93 = shrui %91#1, %92 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %94 = xori %91#0, %93 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %96 = buffer %46#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %97 = buffer %95#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %98 = shli %97, %96 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %99 = buffer %95#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %100 = xori %99, %98 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %101:2 = fork [2] %100 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %102 = buffer %52#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %103 = shli %101#1, %102 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %104 = xori %101#0, %103 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %106 = buffer %49#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %107 = shrui %105#1, %106 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %108 = xori %105#0, %107 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %110 = buffer %46#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %111 = shli %109#1, %110 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %112 = xori %109#0, %111 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %115 = buffer %52#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %116 = shli %114#1, %115 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %117 = xori %114#0, %116 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %119 = buffer %49#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %120 = shrui %118#1, %119 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %121 = xori %118#0, %120 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %123 = buffer %46#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %124 = shli %122#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %125 = xori %122#0, %124 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %128 = buffer %52#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %129 = shli %127#1, %128 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %130 = xori %127#0, %129 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %132 = buffer %49#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %133 = shrui %131#1, %132 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %134 = xori %131#0, %133 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %135:2 = fork [2] %134 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %136 = buffer %46#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %137 = shli %135#1, %136 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i32>
    %138 = xori %135#0, %137 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %141 = buffer %52#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %142 = shli %140#1, %141 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i32>
    %143 = xori %140#0, %142 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %145 = buffer %49#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %146 = shrui %144#1, %145 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %147 = xori %144#0, %146 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %148:2 = fork [2] %147 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %149 = buffer %46#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %150 = shli %148#1, %149 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i32>
    %151 = xori %148#0, %150 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %152 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %153 = addi %152, %43 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %155:2 = fork [2] %154 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %156 = cmpi ne, %155#1, %40#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %157:5 = fork [5] %156 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %157#4, %155#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %157#3, %151 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %158 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %159:2 = fork [2] %158 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %160 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i3>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %157#0, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %157#2, %40#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %162 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_22, %falseResult_23 = cond_br %157#1, %162 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %163 = mux %168#1 [%22, %159#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = mux %168#2 [%trueResult_6, %159#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %165 = mux %168#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i3>
    %167:2 = fork [2] %166 {handshake.bb = 4 : ui32, handshake.name = "fork41"} : <i3>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %168:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork42"} : <i1>
    %169:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork43"} : <>
    %170 = buffer %169#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <>
    %171 = constant %170 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %172 = cmpi ne, %167#1, %171 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %173:5 = fork [5] %172 {handshake.bb = 4 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %173#1, %164 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %174 = constant %169#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %173#4, %174 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %175 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %173#0, %167#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    sink %falseResult_31 {handshake.name = "sink9"} : <i3>
    %trueResult_32, %falseResult_33 = cond_br %173#2, %169#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %173#3, %163 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %176 = mux %185#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %178:2 = fork [2] %177 {handshake.bb = 5 : ui32, handshake.name = "fork45"} : <i32>
    %179 = mux %185#2 [%175, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %180 = mux %185#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i3>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i3>
    %183:2 = fork [2] %182 {handshake.bb = 5 : ui32, handshake.name = "fork46"} : <i3>
    %184 = extui %183#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %185:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i1>
    %186 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %187 = constant %186 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %188 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %189 = constant %188 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %190 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %191 = constant %190 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %192 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %193 = constant %192 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %194 = shli %178#1, %193 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i32>
    %195 = buffer %178#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %196 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i32>
    %197 = xori %195, %196 {handshake.bb = 5 : ui32, handshake.name = "xori24"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i32>
    %199 = shrui %198#1, %191 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %200 = xori %198#0, %199 {handshake.bb = 5 : ui32, handshake.name = "xori25"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <i32>
    %202 = shli %201#1, %189 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i32>
    %203 = xori %201#0, %202 {handshake.bb = 5 : ui32, handshake.name = "xori26"} : <i32>
    %204 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %205 = addi %204, %187 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i32>
    %207:2 = fork [2] %206 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i32>
    %208 = cmpi ne, %207#1, %184 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %209:4 = fork [4] %208 {handshake.bb = 5 : ui32, handshake.name = "fork51"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %209#3, %203 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %209#2, %207#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %209#0, %183#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink12"} : <i3>
    %210 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <>
    %trueResult_44, %falseResult_45 = cond_br %209#1, %210 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %211 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %211, %0#0 : <i32>, <>
  }
}

