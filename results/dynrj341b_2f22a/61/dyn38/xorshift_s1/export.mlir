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
    %27 = mux %35#1 [%26, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %35#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %29:2 = fork [2] %28 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %30 = mux %35#0 [%21#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %31 = mux %35#3 [%24, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %34:2 = fork [2] %33 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%23#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %35:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %37 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 8 : i32} : <>, <i32>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %40:8 = fork [8] %39 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %42 = constant %41 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %43:8 = fork [8] %42 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %46:8 = fork [8] %45 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %47 = shli %29#1, %46#7 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %48 = xori %29#0, %47 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %50 = shrui %49#1, %43#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %51 = xori %49#0, %50 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %53 = shli %52#1, %40#7 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %54 = xori %52#0, %53 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %56 = shli %55#1, %46#6 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %57 = xori %55#0, %56 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %59 = shrui %58#1, %43#6 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %60 = xori %58#0, %59 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %62 = shli %61#1, %40#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %63 = xori %61#0, %62 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %65 = shli %64#1, %46#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %66 = xori %64#0, %65 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %69 = shrui %68#1, %43#5 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %70 = xori %68#0, %69 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %72 = shli %71#1, %40#5 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %73 = xori %71#0, %72 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %75 = shli %74#1, %46#4 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %76 = xori %74#0, %75 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %78 = shrui %77#1, %43#4 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %79 = xori %77#0, %78 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %81 = shli %80#1, %40#4 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %82 = xori %80#0, %81 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %84 = shli %83#1, %46#3 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %85 = xori %83#0, %84 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %87 = shrui %86#1, %43#3 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %88 = xori %86#0, %87 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %90 = shli %89#1, %40#3 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %91 = xori %89#0, %90 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %92:2 = fork [2] %91 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %93 = shli %92#1, %46#2 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %94 = xori %92#0, %93 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %96 = shrui %95#1, %43#2 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %97 = xori %95#0, %96 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %99 = shli %98#1, %40#2 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %100 = xori %98#0, %99 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %101:2 = fork [2] %100 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %102 = shli %101#1, %46#1 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %103 = xori %101#0, %102 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %104:2 = fork [2] %103 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %105 = shrui %104#1, %43#1 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %106 = xori %104#0, %105 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %108 = shli %107#1, %40#1 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i32>
    %109 = xori %107#0, %108 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %110:2 = fork [2] %109 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %111 = shli %110#1, %46#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i32>
    %112 = xori %110#0, %111 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %113:2 = fork [2] %112 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %114 = shrui %113#1, %43#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %115 = xori %113#0, %114 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %117 = shli %116#1, %40#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i32>
    %118 = xori %116#0, %117 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %119 = addi %27, %37 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %123 = cmpi ne, %122#1, %34#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %124:5 = fork [5] %123 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %124#4, %122#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %125 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %124#3, %125 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %126:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %127 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i3>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %124#0, %128 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %124#2, %34#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %129 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_22, %falseResult_23 = cond_br %124#1, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %131 = mux %135#1 [%20, %126#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %132 = mux %135#2 [%trueResult_6, %126#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %133 = mux %135#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %134:2 = fork [2] %133 {handshake.bb = 4 : ui32, handshake.name = "fork41"} : <i3>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %135:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork42"} : <i1>
    %136:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork43"} : <>
    %137 = constant %136#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %138 = cmpi ne, %134#1, %137 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %139:5 = fork [5] %138 {handshake.bb = 4 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %139#1, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %140 = constant %136#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %139#4, %140 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %141 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %139#0, %134#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    sink %falseResult_31 {handshake.name = "sink9"} : <i3>
    %trueResult_32, %falseResult_33 = cond_br %139#2, %136#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %139#3, %131 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %142 = mux %152#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer10"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer11"} : <i32>
    %145:2 = fork [2] %144 {handshake.bb = 5 : ui32, handshake.name = "fork45"} : <i32>
    %146 = mux %152#2 [%141, %trueResult_40] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = mux %152#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i3>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i3>
    %150:2 = fork [2] %149 {handshake.bb = 5 : ui32, handshake.name = "fork46"} : <i3>
    %151 = extui %150#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %152:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i1>
    %153 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %154 = constant %153 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %155 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %156 = constant %155 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %157 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %158 = constant %157 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %159 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %160 = constant %159 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %161 = shli %145#1, %160 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i32>
    %162 = xori %145#0, %161 {handshake.bb = 5 : ui32, handshake.name = "xori24"} : <i32>
    %163:2 = fork [2] %162 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i32>
    %164 = shrui %163#1, %158 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %165 = xori %163#0, %164 {handshake.bb = 5 : ui32, handshake.name = "xori25"} : <i32>
    %166:2 = fork [2] %165 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <i32>
    %167 = shli %166#1, %156 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i32>
    %168 = xori %166#0, %167 {handshake.bb = 5 : ui32, handshake.name = "xori26"} : <i32>
    %169 = addi %146, %154 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <i32>
    %172:2 = fork [2] %171 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i32>
    %173 = cmpi ne, %172#1, %151 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %174:4 = fork [4] %173 {handshake.bb = 5 : ui32, handshake.name = "fork51"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %174#3, %168 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %174#2, %172#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %174#0, %150#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink12"} : <i3>
    %175 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_44, %falseResult_45 = cond_br %174#1, %176 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %177 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %177, %0#0 : <i32>, <>
  }
}

