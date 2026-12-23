module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    %6 = buffer %5#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %6, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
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
    %18 = cmpi ult, %16, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19:5 = fork [5] %18 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %20 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %19#1, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %21 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %19#4, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %19#0, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %19#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %19#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %22:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i3>
    %23 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %24:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %25 = subi %falseResult_13, %23 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %26 = constant %24#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %27 = extui %26 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %28 = mux %39#1 [%27, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %39#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %33 = mux %39#0 [%22#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %34 = buffer %39#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i1>
    %35 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %36 = mux %34 [%25, %35] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%24#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %39:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 8 : i32} : <>, <i32>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %44:8 = fork [8] %43 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %47:8 = fork [8] %46 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %50:8 = fork [8] %49 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %51 = shli %32#1, %50#7 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %52 = xori %32#0, %51 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %54 = shrui %53#1, %47#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %55 = xori %53#0, %54 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %57 = shli %56#1, %44#7 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %58 = xori %56#0, %57 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %60 = shli %59#1, %50#6 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %61 = xori %59#0, %60 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %63 = shrui %62#1, %47#6 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %64 = xori %62#0, %63 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %66 = shli %65#1, %44#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %67 = xori %65#0, %66 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %69 = shli %68#1, %50#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %70 = xori %68#0, %69 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %72 = shrui %71#1, %47#5 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %73 = xori %71#0, %72 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %75 = shli %74#1, %44#5 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %76 = xori %74#0, %75 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %78 = shli %77#1, %50#4 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %79 = xori %77#0, %78 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %81 = shrui %80#1, %47#4 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %82 = xori %80#0, %81 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %84 = shli %83#1, %44#4 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %85 = xori %83#0, %84 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %87 = shli %86#1, %50#3 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %88 = xori %86#0, %87 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %90 = buffer %47#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %91 = shrui %89#1, %90 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %92 = xori %89#0, %91 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %94 = shli %93#1, %44#3 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %95 = buffer %93#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %96 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %97 = xori %95, %96 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %99 = buffer %50#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %100 = shli %98#1, %99 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %101 = xori %98#0, %100 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %103 = buffer %47#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %104 = shrui %102#1, %103 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %105 = xori %102#0, %104 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %107 = buffer %44#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %108 = shli %106#1, %107 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %109 = xori %106#0, %108 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %111 = buffer %50#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %112 = shli %110#1, %111 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %113 = xori %110#0, %112 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %115 = buffer %47#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %116 = shrui %114#1, %115 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %117 = xori %114#0, %116 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %119 = buffer %44#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %120 = shli %118#1, %119 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i32>
    %121 = xori %118#0, %120 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %123 = buffer %50#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %124 = shli %122#1, %123 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i32>
    %125 = xori %122#0, %124 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %126:2 = fork [2] %125 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %127 = buffer %47#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %128 = shrui %126#1, %127 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %129 = xori %126#0, %128 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %131 = buffer %44#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %132 = shli %130#1, %131 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i32>
    %133 = xori %130#0, %132 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %134 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %136 = addi %135, %41 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %138 = cmpi ne, %137#1, %38#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %139:5 = fork [5] %138 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %139#4, %137#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %139#3, %133 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %140:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %141 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i3>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %139#0, %142 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %139#2, %38#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %143 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_22, %falseResult_23 = cond_br %139#1, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %144 = mux %148#1 [%21, %140#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = mux %148#2 [%trueResult_6, %140#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = mux %148#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %147:2 = fork [2] %146 {handshake.bb = 4 : ui32, handshake.name = "fork41"} : <i3>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %148:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork42"} : <i1>
    %149:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork43"} : <>
    %150 = constant %149#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %151 = cmpi ne, %147#1, %150 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %152:5 = fork [5] %151 {handshake.bb = 4 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %152#1, %145 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %153 = constant %149#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %152#4, %153 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %154 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %152#0, %147#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    sink %falseResult_31 {handshake.name = "sink9"} : <i3>
    %trueResult_32, %falseResult_33 = cond_br %152#2, %149#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %152#3, %144 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %155 = mux %164#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i32>
    %157:2 = fork [2] %156 {handshake.bb = 5 : ui32, handshake.name = "fork45"} : <i32>
    %158 = mux %164#2 [%154, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %159 = mux %164#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i3>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i3>
    %162:2 = fork [2] %161 {handshake.bb = 5 : ui32, handshake.name = "fork46"} : <i3>
    %163 = extui %162#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %164:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i1>
    %165 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %166 = constant %165 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %167 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %168 = constant %167 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %169 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %170 = constant %169 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %171 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %172 = constant %171 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %173 = buffer %157#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %174 = shli %173, %172 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i32>
    %175 = buffer %157#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i32>
    %176 = xori %175, %174 {handshake.bb = 5 : ui32, handshake.name = "xori24"} : <i32>
    %177:2 = fork [2] %176 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i32>
    %178 = shrui %177#1, %170 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %179 = xori %177#0, %178 {handshake.bb = 5 : ui32, handshake.name = "xori25"} : <i32>
    %180:2 = fork [2] %179 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <i32>
    %181 = shli %180#1, %168 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i32>
    %182 = xori %180#0, %181 {handshake.bb = 5 : ui32, handshake.name = "xori26"} : <i32>
    %183 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %184 = addi %183, %166 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i32>
    %186:2 = fork [2] %185 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i32>
    %187 = cmpi ne, %186#1, %163 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %188:4 = fork [4] %187 {handshake.bb = 5 : ui32, handshake.name = "fork51"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %188#3, %182 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %188#2, %186#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %188#0, %162#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink12"} : <i3>
    %189 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_44, %falseResult_45 = cond_br %188#1, %189 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %190 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %190, %0#0 : <i32>, <>
  }
}

