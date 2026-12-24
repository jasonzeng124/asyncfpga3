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
    %27 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %28 = mux %37#1 [%26, %27] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %37#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %30:2 = fork [2] %29 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %31 = mux %37#0 [%21#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %32 = buffer %trueResult_20, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %33 = mux %37#3 [%24, %32] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%23#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %37:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 8 : i32} : <>, <i32>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %42:8 = fork [8] %41 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %45:8 = fork [8] %44 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %48:8 = fork [8] %47 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %49 = shli %30#1, %48#7 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %50 = buffer %30#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %51 = xori %50, %49 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %55 = shrui %54#1, %45#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %56 = xori %54#0, %55 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %58 = buffer %57#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %59 = shli %58, %42#7 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %60 = xori %57#0, %59 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %62 = buffer %48#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %64 = buffer %61#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %65 = shli %64, %63 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %66 = buffer %61#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %67 = xori %66, %65 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %69 = buffer %68#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %70 = shrui %69, %45#6 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %71 = xori %68#0, %70 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %73 = shli %72#1, %42#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %74 = xori %72#0, %73 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %76 = buffer %48#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %77 = shli %75#1, %76 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %78 = xori %75#0, %77 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %80 = shrui %79#1, %45#5 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %81 = xori %79#0, %80 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %83 = shli %82#1, %42#5 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %84 = xori %82#0, %83 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %86 = buffer %48#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %87 = shli %85#1, %86 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %88 = xori %85#0, %87 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %90 = shrui %89#1, %45#4 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %91 = xori %89#0, %90 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %92:2 = fork [2] %91 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %93 = shli %92#1, %42#4 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %94 = xori %92#0, %93 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %96 = buffer %48#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %97 = buffer %96, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %98 = shli %95#1, %97 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %99 = xori %95#0, %98 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %101 = buffer %45#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %102 = buffer %100#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %103 = shrui %102, %101 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %104 = buffer %100#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %105 = xori %104, %103 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %107 = buffer %106#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %108 = shli %107, %42#3 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %109 = xori %106#0, %108 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %111 = buffer %48#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %112 = shli %110#1, %111 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %113 = xori %110#0, %112 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %115 = shrui %114#1, %45#2 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %116 = xori %114#0, %115 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %118 = shli %117#1, %42#2 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %119 = xori %117#0, %118 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %120:2 = fork [2] %119 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %121 = buffer %48#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %122 = buffer %120#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %123 = shli %122, %121 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %124 = buffer %120#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %125 = xori %124, %123 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %127 = buffer %45#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %128 = shrui %126#1, %127 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %129 = xori %126#0, %128 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %131 = buffer %42#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %132 = shli %130#1, %131 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i32>
    %133 = buffer %130#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %134 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %135 = xori %133, %134 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %137 = buffer %48#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %138 = shli %136#1, %137 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i32>
    %139 = xori %136#0, %138 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %140:2 = fork [2] %139 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %141 = buffer %45#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %142 = shrui %140#1, %141 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %143 = xori %140#0, %142 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %144:2 = fork [2] %143 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %145 = buffer %42#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %146 = shli %144#1, %145 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i32>
    %147 = xori %144#0, %146 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %148 = addi %28, %39 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %150:2 = fork [2] %149 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %151 = buffer %150#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %152 = cmpi ne, %151, %36#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %153:5 = fork [5] %152 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i1>
    %154 = buffer %153#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %154, %150#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %155 = buffer %153#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %155, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %156:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %157 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i3>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i3>
    %159 = buffer %153#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %159, %158 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %153#2, %36#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %160 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <>
    %162 = buffer %153#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %162, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %163 = mux %167#1 [%20, %156#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %164 = mux %167#2 [%trueResult_6, %156#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %165 = mux %167#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %166:2 = fork [2] %165 {handshake.bb = 4 : ui32, handshake.name = "fork41"} : <i3>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %167:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork42"} : <i1>
    %168:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork43"} : <>
    %169 = constant %168#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %170 = cmpi ne, %166#1, %169 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %171:5 = fork [5] %170 {handshake.bb = 4 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %171#1, %164 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %172 = constant %168#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %171#4, %172 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %173 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %171#0, %166#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    sink %falseResult_31 {handshake.name = "sink9"} : <i3>
    %trueResult_32, %falseResult_33 = cond_br %171#2, %168#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %171#3, %163 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %174 = mux %182#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %175:2 = fork [2] %174 {handshake.bb = 5 : ui32, handshake.name = "fork45"} : <i32>
    %176 = mux %182#2 [%173, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %177 = mux %182#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i3>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i3>
    %180:2 = fork [2] %179 {handshake.bb = 5 : ui32, handshake.name = "fork46"} : <i3>
    %181 = extui %180#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %182:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i1>
    %183 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %184 = constant %183 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %185 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %186 = constant %185 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %187 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %188 = constant %187 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %189 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %190 = constant %189 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %191 = shli %175#1, %190 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i32>
    %192 = xori %175#0, %191 {handshake.bb = 5 : ui32, handshake.name = "xori24"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i32>
    %195:2 = fork [2] %194 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i32>
    %196 = shrui %195#1, %188 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %197 = xori %195#0, %196 {handshake.bb = 5 : ui32, handshake.name = "xori25"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <i32>
    %199 = shli %198#1, %186 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i32>
    %200 = xori %198#0, %199 {handshake.bb = 5 : ui32, handshake.name = "xori26"} : <i32>
    %201 = addi %176, %184 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i32>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i32>
    %204:2 = fork [2] %203 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i32>
    %205 = cmpi ne, %204#1, %181 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %206:4 = fork [4] %205 {handshake.bb = 5 : ui32, handshake.name = "fork51"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %206#3, %200 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %206#2, %204#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %206#0, %180#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink12"} : <i3>
    %207 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_44, %falseResult_45 = cond_br %206#1, %208 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %209 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %209, %0#0 : <i32>, <>
  }
}

