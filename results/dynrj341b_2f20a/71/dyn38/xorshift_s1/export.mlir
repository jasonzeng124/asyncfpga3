module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.500000e-01 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %7:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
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
    %24 = extui %23#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %25:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %26 = subi %falseResult_13, %24 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %27 = constant %25#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %28 = extui %27 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %29 = mux %38#1 [%28, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %38#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %34 = mux %38#0 [%23#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %35 = mux %38#3 [%26, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%25#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %38:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 8 : i32} : <>, <i32>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %42 = constant %41 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %43:8 = fork [8] %42 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %46:8 = fork [8] %45 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %49:8 = fork [8] %48 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %50 = shli %33#1, %49#7 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %51 = xori %33#0, %50 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %53 = shrui %52#1, %46#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %54 = xori %52#0, %53 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %56 = shli %55#1, %43#7 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %57 = xori %55#0, %56 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %59 = shli %58#1, %49#6 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %60 = xori %58#0, %59 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %62 = shrui %61#1, %46#6 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %63 = xori %61#0, %62 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %65 = shli %64#1, %43#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %66 = xori %64#0, %65 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %68 = shli %67#1, %49#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %69 = xori %67#0, %68 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %72 = buffer %46#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %73 = shrui %71#1, %72 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %74 = xori %71#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %76 = buffer %43#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %77 = shli %75#1, %76 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %78 = xori %75#0, %77 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %80 = buffer %49#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %81 = shli %79#1, %80 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %82 = xori %79#0, %81 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %84 = buffer %46#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %85 = shrui %83#1, %84 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %86 = xori %83#0, %85 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %88 = buffer %43#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %89 = shli %87#1, %88 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %90 = xori %87#0, %89 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %92 = buffer %49#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %93 = shli %91#1, %92 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %94 = xori %91#0, %93 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %96 = buffer %46#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %97 = shrui %95#1, %96 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %98 = xori %95#0, %97 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %100 = buffer %43#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %101 = shli %99#1, %100 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %102 = buffer %99#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %103 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %104 = xori %102, %103 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %106 = buffer %49#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %107 = shli %105#1, %106 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %108 = xori %105#0, %107 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %110 = buffer %46#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %111 = shrui %109#1, %110 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %112 = xori %109#0, %111 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %113:2 = fork [2] %112 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %114 = buffer %43#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %115 = shli %113#1, %114 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %116 = xori %113#0, %115 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %118 = buffer %49#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %119 = shli %117#1, %118 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %120 = xori %117#0, %119 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %121:2 = fork [2] %120 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %122 = buffer %46#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %123 = shrui %121#1, %122 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %124 = xori %121#0, %123 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %125:2 = fork [2] %124 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %126 = buffer %43#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %127 = shli %125#1, %126 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i32>
    %128 = xori %125#0, %127 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %131 = buffer %49#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %132 = shli %130#1, %131 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i32>
    %133 = xori %130#0, %132 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %134:2 = fork [2] %133 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %135 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %136 = shrui %134#1, %135 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %137 = xori %134#0, %136 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %139 = buffer %43#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %140 = shli %138#1, %139 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i32>
    %141 = xori %138#0, %140 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %142 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %143 = addi %142, %40 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %145 = cmpi ne, %144#1, %37#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %147:5 = fork [5] %146 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i1>
    %148 = buffer %144#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %147#4, %148 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %147#3, %141 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %149:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %150 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i3>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %147#0, %151 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %152 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %147#2, %152 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %153 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_22, %falseResult_23 = cond_br %147#1, %153 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %154 = mux %158#1 [%22, %149#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %155 = mux %158#2 [%trueResult_6, %149#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %156 = mux %158#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %157:2 = fork [2] %156 {handshake.bb = 4 : ui32, handshake.name = "fork41"} : <i3>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %158:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork42"} : <i1>
    %159:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork43"} : <>
    %160 = constant %159#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %161 = cmpi ne, %157#1, %160 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %162:5 = fork [5] %161 {handshake.bb = 4 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %162#1, %155 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %163 = constant %159#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %162#4, %163 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %164 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %162#0, %157#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    sink %falseResult_31 {handshake.name = "sink9"} : <i3>
    %trueResult_32, %falseResult_33 = cond_br %162#2, %159#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %162#3, %154 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %165 = mux %175#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i32>
    %168:2 = fork [2] %167 {handshake.bb = 5 : ui32, handshake.name = "fork45"} : <i32>
    %169 = mux %175#2 [%164, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %170 = mux %175#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i3>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i3>
    %173:2 = fork [2] %172 {handshake.bb = 5 : ui32, handshake.name = "fork46"} : <i3>
    %174 = extui %173#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %175:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i1>
    %176 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %177 = constant %176 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %178 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %179 = constant %178 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %180 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %181 = constant %180 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %182 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %183 = constant %182 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %184 = shli %168#1, %183 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i32>
    %185 = xori %168#0, %184 {handshake.bb = 5 : ui32, handshake.name = "xori24"} : <i32>
    %186:2 = fork [2] %185 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i32>
    %187 = shrui %186#1, %181 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %188 = xori %186#0, %187 {handshake.bb = 5 : ui32, handshake.name = "xori25"} : <i32>
    %189:2 = fork [2] %188 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <i32>
    %190 = shli %189#1, %179 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i32>
    %191 = xori %189#0, %190 {handshake.bb = 5 : ui32, handshake.name = "xori26"} : <i32>
    %192 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i32>
    %193 = addi %192, %177 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %195:2 = fork [2] %194 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i32>
    %196 = cmpi ne, %195#1, %174 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %197:4 = fork [4] %196 {handshake.bb = 5 : ui32, handshake.name = "fork51"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %197#3, %191 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %197#2, %195#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %197#0, %173#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink12"} : <i3>
    %198 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <>
    %trueResult_44, %falseResult_45 = cond_br %197#1, %198 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %199 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %199, %0#0 : <i32>, <>
  }
}

