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
    %7 = trunci %6#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %8 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %9:2 = fork [2] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %12 = constant %11#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 7 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %15 = addi %6#2, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %16 = andi %7, %8 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %17 = cmpi ult, %15, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %18:5 = fork [5] %17 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %19 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %18#1, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %20 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %18#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %18#0, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %18#3, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %18#2, %6#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %21:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i3>
    %22 = extui %21#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %23:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %24 = subi %falseResult_13, %22 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %25 = constant %23#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %27 = mux %36#1 [%26, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %36#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %31 = mux %36#0 [%21#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %32 = mux %36#3 [%24, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%23#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %36:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %37 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %38 = constant %37 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 8 : i32} : <>, <i32>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %40 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %41:8 = fork [8] %40 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %44:8 = fork [8] %43 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %47:8 = fork [8] %46 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %48 = shli %30#1, %47#7 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %49 = xori %30#0, %48 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %51 = shrui %50#1, %44#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %52 = xori %50#0, %51 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %55 = shli %54#1, %41#7 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %56 = xori %54#0, %55 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %58 = buffer %47#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %59 = shli %57#1, %58 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %60 = xori %57#0, %59 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %62 = buffer %44#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %63 = shrui %61#1, %62 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %64 = xori %61#0, %63 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %67 = shli %66#1, %41#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %68 = xori %66#0, %67 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %70 = buffer %47#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %71 = shli %69#1, %70 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %72 = xori %69#0, %71 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %74 = buffer %44#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %75 = shrui %73#1, %74 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %76 = xori %73#0, %75 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %78 = buffer %77#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %79 = shli %78, %41#5 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %80 = xori %77#0, %79 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %82 = buffer %47#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %83 = shli %81#1, %82 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %84 = xori %81#0, %83 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %86 = buffer %44#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %87 = shrui %85#1, %86 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %88 = xori %85#0, %87 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %91 = shli %90#1, %41#4 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %92 = xori %90#0, %91 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %94:2 = fork [2] %93 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %95 = buffer %47#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %96 = shli %94#1, %95 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %97 = xori %94#0, %96 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %99 = buffer %44#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %100 = shrui %98#1, %99 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %101 = xori %98#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %103:2 = fork [2] %102 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %104 = shli %103#1, %41#3 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %105 = xori %103#0, %104 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %108 = buffer %47#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %109 = shli %107#1, %108 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %110 = xori %107#0, %109 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %112 = buffer %44#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %113 = shrui %111#1, %112 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %114 = xori %111#0, %113 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %116 = buffer %41#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %117 = shli %115#1, %116 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %118 = xori %115#0, %117 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %119:2 = fork [2] %118 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %120 = buffer %47#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %121 = shli %119#1, %120 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %122 = xori %119#0, %121 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %124:2 = fork [2] %123 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %125 = buffer %44#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %126 = shrui %124#1, %125 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %127 = xori %124#0, %126 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %128:2 = fork [2] %127 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %129 = buffer %41#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %130 = shli %128#1, %129 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i32>
    %131 = xori %128#0, %130 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %132:2 = fork [2] %131 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %133 = buffer %47#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %134 = shli %132#1, %133 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i32>
    %135 = xori %132#0, %134 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %137 = buffer %44#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %138 = shrui %136#1, %137 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %139 = xori %136#0, %138 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %141 = buffer %41#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %142 = shli %140#1, %141 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i32>
    %143 = xori %140#0, %142 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %144 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %146 = addi %145, %38 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %147:2 = fork [2] %146 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %148 = cmpi ne, %147#1, %35#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %149:5 = fork [5] %148 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %149#4, %147#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %149#3, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %150:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %151 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i3>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %149#0, %152 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %149#2, %35#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %153 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_22, %falseResult_23 = cond_br %149#1, %154 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %155 = mux %159#1 [%20, %150#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %156 = mux %159#2 [%trueResult_6, %150#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %157 = mux %159#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %158:2 = fork [2] %157 {handshake.bb = 4 : ui32, handshake.name = "fork41"} : <i3>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %159:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork42"} : <i1>
    %160:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork43"} : <>
    %161 = constant %160#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %162 = cmpi ne, %158#1, %161 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %163:5 = fork [5] %162 {handshake.bb = 4 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %163#1, %156 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %164 = constant %160#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %163#4, %164 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %165 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %163#0, %158#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    sink %falseResult_31 {handshake.name = "sink9"} : <i3>
    %trueResult_32, %falseResult_33 = cond_br %163#2, %160#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %163#3, %155 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %166 = mux %174#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %167:2 = fork [2] %166 {handshake.bb = 5 : ui32, handshake.name = "fork45"} : <i32>
    %168 = mux %174#2 [%165, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %169 = mux %174#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i3>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i3>
    %172:2 = fork [2] %171 {handshake.bb = 5 : ui32, handshake.name = "fork46"} : <i3>
    %173 = extui %172#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %174:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i1>
    %175 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %176 = constant %175 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %177 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %178 = constant %177 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %179 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %180 = constant %179 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %181 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %182 = constant %181 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %183 = shli %167#1, %182 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i32>
    %184 = xori %167#0, %183 {handshake.bb = 5 : ui32, handshake.name = "xori24"} : <i32>
    %185:2 = fork [2] %184 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i32>
    %186 = shrui %185#1, %180 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %187 = xori %185#0, %186 {handshake.bb = 5 : ui32, handshake.name = "xori25"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %190:2 = fork [2] %189 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <i32>
    %191 = shli %190#1, %178 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i32>
    %192 = xori %190#0, %191 {handshake.bb = 5 : ui32, handshake.name = "xori26"} : <i32>
    %193 = addi %168, %176 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i32>
    %197 = cmpi ne, %196#1, %173 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %198:4 = fork [4] %197 {handshake.bb = 5 : ui32, handshake.name = "fork51"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %198#3, %192 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %198#2, %196#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %198#0, %172#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink12"} : <i3>
    %199 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <>
    %trueResult_44, %falseResult_45 = cond_br %198#1, %200 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %201 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %201, %0#0 : <i32>, <>
  }
}

