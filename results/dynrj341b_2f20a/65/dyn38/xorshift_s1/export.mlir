module {
  handshake.func @xorshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "rounds", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.000000e+00 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %18 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %19 = cmpi ult, %18, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %21:5 = fork [5] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %23 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %24 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %21#4, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %25 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i3>
    %trueResult_8, %falseResult_9 = cond_br %21#0, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %21#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %21#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %26:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i3>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %28:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %29 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %30 = subi %29, %27 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %31 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %33 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %34 = mux %44#1 [%32, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %44#2 [%falseResult_7, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %39 = mux %44#0 [%26#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %40 = mux %44#3 [%33, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%28#1, %trueResult_22]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %44:4 = fork [4] %index {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 8 : i32} : <>, <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 5 : i32} : <>, <i32>
    %49:8 = fork [8] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 17 : i32} : <>, <i32>
    %52:8 = fork [8] %51 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 13 : i32} : <>, <i32>
    %55:8 = fork [8] %54 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %56 = shli %38#1, %55#7 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i32>
    %57 = xori %38#0, %56 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %59 = shrui %58#1, %52#7 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i32>
    %60 = xori %58#0, %59 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %63 = shli %62#1, %49#7 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %64 = xori %62#0, %63 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %66 = shli %65#1, %55#6 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %67 = xori %65#0, %66 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %70 = shrui %69#1, %52#6 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %71 = xori %69#0, %70 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %74 = shli %73#1, %49#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %75 = xori %73#0, %74 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %77 = shli %76#1, %55#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %78 = buffer %76#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %79 = xori %78, %77 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %82 = shrui %81#1, %52#5 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %83 = xori %81#0, %82 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %85 = shli %84#1, %49#5 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %86 = xori %84#0, %85 {handshake.bb = 3 : ui32, handshake.name = "xori8"} : <i32>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %88:2 = fork [2] %87 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %89 = shli %88#1, %55#4 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %90 = xori %88#0, %89 {handshake.bb = 3 : ui32, handshake.name = "xori9"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %92 = shrui %91#1, %52#4 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %93 = xori %91#0, %92 {handshake.bb = 3 : ui32, handshake.name = "xori10"} : <i32>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i32>
    %96 = shli %95#1, %49#4 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %97 = xori %95#0, %96 {handshake.bb = 3 : ui32, handshake.name = "xori11"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i32>
    %99 = shli %98#1, %55#3 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %100 = xori %98#0, %99 {handshake.bb = 3 : ui32, handshake.name = "xori12"} : <i32>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %102:2 = fork [2] %101 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %103 = shrui %102#1, %52#3 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %104 = xori %102#0, %103 {handshake.bb = 3 : ui32, handshake.name = "xori13"} : <i32>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i32>
    %106 = shli %105#1, %49#3 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i32>
    %107 = xori %105#0, %106 {handshake.bb = 3 : ui32, handshake.name = "xori14"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %110 = shli %109#1, %55#2 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i32>
    %111 = xori %109#0, %110 {handshake.bb = 3 : ui32, handshake.name = "xori15"} : <i32>
    %112:2 = fork [2] %111 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i32>
    %113 = shrui %112#1, %52#2 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i32>
    %114 = xori %112#0, %113 {handshake.bb = 3 : ui32, handshake.name = "xori16"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 3 : ui32, handshake.name = "fork31"} : <i32>
    %117 = shli %116#1, %49#2 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i32>
    %118 = xori %116#0, %117 {handshake.bb = 3 : ui32, handshake.name = "xori17"} : <i32>
    %119:2 = fork [2] %118 {handshake.bb = 3 : ui32, handshake.name = "fork32"} : <i32>
    %120 = shli %119#1, %55#1 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i32>
    %121 = xori %119#0, %120 {handshake.bb = 3 : ui32, handshake.name = "xori18"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork33"} : <i32>
    %124 = shrui %123#1, %52#1 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i32>
    %125 = xori %123#0, %124 {handshake.bb = 3 : ui32, handshake.name = "xori19"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork34"} : <i32>
    %128 = shli %127#1, %49#1 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i32>
    %129 = xori %127#0, %128 {handshake.bb = 3 : ui32, handshake.name = "xori20"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 3 : ui32, handshake.name = "fork35"} : <i32>
    %131 = shli %130#1, %55#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i32>
    %132 = xori %130#0, %131 {handshake.bb = 3 : ui32, handshake.name = "xori21"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %134:2 = fork [2] %133 {handshake.bb = 3 : ui32, handshake.name = "fork36"} : <i32>
    %135 = shrui %134#1, %52#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i32>
    %136 = xori %134#0, %135 {handshake.bb = 3 : ui32, handshake.name = "xori22"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 3 : ui32, handshake.name = "fork37"} : <i32>
    %138 = shli %137#1, %49#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i32>
    %139 = xori %137#0, %138 {handshake.bb = 3 : ui32, handshake.name = "xori23"} : <i32>
    %140 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %141 = addi %140, %46 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 3 : ui32, handshake.name = "fork38"} : <i32>
    %144 = cmpi ne, %143#1, %43#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %146:5 = fork [5] %145 {handshake.bb = 3 : ui32, handshake.name = "fork39"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %146#4, %143#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink5"} : <i32>
    %147 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %146#3, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %148:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork40"} : <i32>
    %149 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i3>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %146#0, %150 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %146#2, %43#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %151 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %trueResult_22, %falseResult_23 = cond_br %146#1, %151 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %152 = mux %156#1 [%23, %148#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = mux %156#2 [%trueResult_6, %148#0] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %154 = mux %156#0 [%trueResult_8, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %155:2 = fork [2] %154 {handshake.bb = 4 : ui32, handshake.name = "fork41"} : <i3>
    %result_24, %index_25 = control_merge [%trueResult_10, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %156:3 = fork [3] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork42"} : <i1>
    %157:3 = fork [3] %result_24 {handshake.bb = 4 : ui32, handshake.name = "fork43"} : <>
    %158 = constant %157#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %159 = cmpi ne, %155#1, %158 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i3>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i1>
    %161:5 = fork [5] %160 {handshake.bb = 4 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %161#1, %153 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_27 {handshake.name = "sink7"} : <i32>
    %162 = constant %157#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %161#4, %162 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %falseResult_29 {handshake.name = "sink8"} : <i1>
    %163 = extui %trueResult_28 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_30, %falseResult_31 = cond_br %161#0, %155#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    sink %falseResult_31 {handshake.name = "sink9"} : <i3>
    %trueResult_32, %falseResult_33 = cond_br %161#2, %157#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %161#3, %152 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %164 = mux %176#1 [%trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i32>
    %167:2 = fork [2] %166 {handshake.bb = 5 : ui32, handshake.name = "fork45"} : <i32>
    %168 = buffer %176#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i1>
    %169 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %170 = mux %168 [%163, %169] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %171 = mux %176#0 [%trueResult_30, %trueResult_42] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i3>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i3>
    %174:2 = fork [2] %173 {handshake.bb = 5 : ui32, handshake.name = "fork46"} : <i3>
    %175 = extui %174#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_36, %index_37 = control_merge [%trueResult_32, %trueResult_44]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %176:3 = fork [3] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork47"} : <i1>
    %177 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %178 = constant %177 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %179 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %180 = constant %179 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 5 : i32} : <>, <i32>
    %181 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %182 = constant %181 {handshake.bb = 5 : ui32, handshake.name = "constant19", value = 17 : i32} : <>, <i32>
    %183 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %184 = constant %183 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = 13 : i32} : <>, <i32>
    %185 = shli %167#1, %184 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i32>
    %186 = xori %167#0, %185 {handshake.bb = 5 : ui32, handshake.name = "xori24"} : <i32>
    %187:2 = fork [2] %186 {handshake.bb = 5 : ui32, handshake.name = "fork48"} : <i32>
    %188 = shrui %187#1, %182 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i32>
    %189 = xori %187#0, %188 {handshake.bb = 5 : ui32, handshake.name = "xori25"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %191:2 = fork [2] %190 {handshake.bb = 5 : ui32, handshake.name = "fork49"} : <i32>
    %192 = shli %191#1, %180 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i32>
    %193 = xori %191#0, %192 {handshake.bb = 5 : ui32, handshake.name = "xori26"} : <i32>
    %194 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i32>
    %195 = addi %194, %178 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 5 : ui32, handshake.name = "fork50"} : <i32>
    %197 = buffer %196#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %198 = cmpi ne, %197, %175 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i32>
    %199:4 = fork [4] %198 {handshake.bb = 5 : ui32, handshake.name = "fork51"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %199#3, %193 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %200 = buffer %196#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %199#2, %200 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %199#0, %174#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_43 {handshake.name = "sink12"} : <i3>
    %201 = buffer %result_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <>
    %trueResult_44, %falseResult_45 = cond_br %199#1, %201 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %202 = mux %index_47 [%falseResult, %falseResult_35, %falseResult_39] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_33, %falseResult_45]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_46 {handshake.name = "sink13"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %202, %0#0 : <i32>, <>
  }
}

