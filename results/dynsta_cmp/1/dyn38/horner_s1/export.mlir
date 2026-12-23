module {
  handshake.func @horner(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %11 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %12 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 7 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %20 = addi %9#2, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %21 = andi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %22 = cmpi ult, %20, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %24 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %23#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %25 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %26:3 = fork [3] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %27 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %23#4, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %23#0, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    %trueResult_12, %falseResult_13 = cond_br %23#3, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %23#2, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %29 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i3>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i3>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i3> to <i32>
    %33 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 3 : i32} : <>, <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -8 : i32} : <>, <i32>
    %41 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %43 = subi %42, %32 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %45 = addi %44#1, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %46 = shrui %45, %38#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %47 = shli %46, %38#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %48 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %49 = extui %48 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %51 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %53 = mux %68#1 [%50#0, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %56:9 = fork [9] %55 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %57 = mux %68#2 [%50#1, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = mux %68#3 [%52, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %61:9 = fork [9] %60 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %62 = mux %68#0 [%31#0, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %63 = mux %68#4 [%44#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %67 = mux %68#5 [%47, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%35#1, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %68:6 = fork [6] %index {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 8 : i32} : <>, <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %80 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %82 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 90 : i32} : <>, <i32>
    %83:8 = fork [8] %82 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %87 = constant %86 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %88 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %90 = muli %89, %61#8 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %91 = xori %56#8, %83#7 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %92 = addi %90, %91 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %93 = addi %56#7, %80 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %94 = muli %92, %61#7 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %95 = xori %93, %83#6 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %96 = addi %94, %95 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %97 = addi %56#6, %78 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %98 = muli %96, %61#6 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %99 = xori %97, %83#5 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %100 = addi %98, %99 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %101 = addi %56#5, %85 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %102 = muli %100, %61#5 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i32>
    %103 = xori %101, %83#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %104 = addi %102, %103 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %105 = addi %56#4, %76 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %106 = muli %104, %61#4 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i32>
    %107 = xori %105, %83#3 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %108 = addi %106, %107 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %109 = addi %56#3, %74 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %110 = muli %108, %61#3 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %111 = xori %109, %83#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %112 = addi %110, %111 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %113 = addi %56#2, %72 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %114 = muli %112, %61#2 {handshake.bb = 3 : ui32, handshake.name = "muli6"} : <i32>
    %115 = xori %113, %83#1 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %116 = addi %114, %115 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %117 = addi %56#1, %87 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %118 = muli %116, %61#1 {handshake.bb = 3 : ui32, handshake.name = "muli7"} : <i32>
    %119 = xori %117, %83#0 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %120 = addi %118, %119 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %121 = addi %56#0, %70 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %123 = cmpi ne, %122#1, %66#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %124:7 = fork [7] %123 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %124#6, %122#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink7"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %124#5, %120 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %124#4, %61#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %125 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i3>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i3>
    %trueResult_22, %falseResult_23 = cond_br %124#0, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_24, %falseResult_25 = cond_br %124#3, %66#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink8"} : <i32>
    %127 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %124#2, %128 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %129 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_28, %falseResult_29 = cond_br %124#1, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %131 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %132 = constant %131 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %133 = buffer %falseResult_27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %135 = addi %134, %132 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %136 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %139 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %141 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i3>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i3>
    %143 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <>
    %145 = mux %153#1 [%26#0, %138#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = mux %153#2 [%26#1, %135] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %147 = mux %153#3 [%26#2, %138#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %148 = mux %153#4 [%trueResult_8, %140] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %149 = mux %153#0 [%trueResult_10, %142] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i3>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i3>
    %152:2 = fork [2] %151 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i3>
    %result_30, %index_31 = control_merge [%trueResult_12, %144]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %153:5 = fork [5] %index_31 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %154 = buffer %result_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <>
    %156:3 = fork [3] %155 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <>
    %157 = constant %156#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i3} : <>, <i3>
    %158 = cmpi ne, %152#1, %157 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %159:7 = fork [7] %158 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %160 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %159#1, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink10"} : <i32>
    %162 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %159#2, %163 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink11"} : <i32>
    %164 = constant %156#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %159#6, %164 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %165 = extui %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %166 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %159#3, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink13"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %159#0, %152#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_41 {handshake.name = "sink14"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %159#4, %156#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %168 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %159#5, %169 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink15"} : <i32>
    %170 = mux %185#1 [%trueResult_32, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i32>
    %173:2 = fork [2] %172 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %174 = mux %185#2 [%trueResult_34, %trueResult_50] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %175 = mux %185#3 [%165, %trueResult_52] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %176 = mux %185#4 [%trueResult_38, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer56"} : <i32>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer57"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i32>
    %180 = mux %185#0 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer58"} : <i3>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer59"} : <i3>
    %183:2 = fork [2] %182 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i3>
    %184 = extui %183#1 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_42, %trueResult_58]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %185:5 = fork [5] %index_47 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i1>
    %186 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %187 = constant %186 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %188:2 = fork [2] %187 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %189 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %190 = constant %189 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 90 : i32} : <>, <i32>
    %191 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <i32>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <i32>
    %193 = muli %192, %179#1 {handshake.bb = 6 : ui32, handshake.name = "muli8"} : <i32>
    %194 = xori %173#1, %190 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %195 = addi %193, %194 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %196 = addi %173#0, %188#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %197 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer54"} : <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer55"} : <i32>
    %199 = addi %198, %188#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %200:2 = fork [2] %199 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %201 = cmpi ne, %200#1, %184 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %202:6 = fork [6] %201 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %202#5, %196 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink16"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %202#4, %195 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %202#3, %200#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink17"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %202#2, %179#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink18"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %202#0, %183#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink19"} : <i3>
    %203 = buffer %result_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer60"} : <>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer61"} : <>
    %trueResult_58, %falseResult_59 = cond_br %202#1, %204 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %205 = mux %index_61 [%6, %falseResult_45, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_60, %index_61 = control_merge [%falseResult_3, %falseResult_43, %falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %206 = buffer %result_60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer64"} : <>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer65"} : <>
    sink %207 {handshake.name = "sink20"} : <>
    %208 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer62"} : <i32>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer63"} : <i32>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %209, %0#1 : <i32>, <>
  }
}

