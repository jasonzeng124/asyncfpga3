module {
  handshake.func @twoloops(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %6 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %10 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant1", value = -1 : i3} : <>, <i3>
    %11 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 7 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1 : i32} : <>, <i32>
    %19 = addi %8#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %21 = cmpi ult, %19, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22:5 = fork [5] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink2"} : <i1>
    %24 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %26 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#4, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %22#0, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %22#3, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %22#2, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %28 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i3>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i3>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %31 = extui %30#1 {handshake.bb = 2 : ui32, handshake.name = "extui1"} : <i3> to <i32>
    %32 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -8 : i32} : <>, <i32>
    %40 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %42 = subi %41, %31 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %44 = addi %43#1, %39 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %45 = shrui %44, %37#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %46 = shli %45, %37#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %47 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %49 = constant %34#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %51 = mux %65#1 [%48, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %55 = mux %65#2 [%50, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %58:9 = fork [9] %57 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %59 = mux %65#0 [%30#0, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %60 = mux %65#3 [%43#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %64 = mux %65#4 [%46, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%34#1, %trueResult_24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %65:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i1>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 8 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 5 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 4 : i32} : <>, <i32>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 2 : i32} : <>, <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 1 : i32} : <>, <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %81 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %82:9 = fork [9] %81 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %83 = shli %54#1, %82#8 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %84 = xori %54#0, %83 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %85 = addi %84, %58#8 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %86:2 = fork [2] %85 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %87 = addi %58#7, %77 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %88 = shli %86#1, %82#7 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %89 = xori %86#0, %88 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %90 = addi %89, %87 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %92 = addi %58#6, %75 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %93 = shli %91#1, %82#6 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %94 = xori %91#0, %93 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %95 = addi %94, %92 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %97 = addi %58#5, %79 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %98 = shli %96#1, %82#5 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %99 = xori %96#0, %98 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %100 = addi %99, %97 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %101:2 = fork [2] %100 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %102 = addi %58#4, %73 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %103 = shli %101#1, %82#4 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i32>
    %104 = xori %101#0, %103 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %105 = addi %104, %102 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %107 = addi %58#3, %71 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %108 = shli %106#1, %82#3 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i32>
    %109 = xori %106#0, %108 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %110 = addi %109, %107 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %112 = addi %58#2, %69 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %113 = shli %111#1, %82#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i32>
    %114 = xori %111#0, %113 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %115 = addi %114, %112 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %116:2 = fork [2] %115 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %117 = addi %58#1, %82#1 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %118 = shli %116#1, %82#0 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i32>
    %119 = xori %116#0, %118 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %120 = addi %119, %117 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %121 = addi %58#0, %67 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %123 = cmpi ne, %122#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %124:6 = fork [6] %123 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %124#5, %120 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %124#4, %122#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %125 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i3>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i3>
    %trueResult_18, %falseResult_19 = cond_br %124#0, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i3>
    %trueResult_20, %falseResult_21 = cond_br %124#3, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %127 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %124#2, %128 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %129 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_24, %falseResult_25 = cond_br %124#1, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %131 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %132 = constant %131 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %133 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %135 = addi %134, %132 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %136 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %138:2 = fork [2] %137 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %139 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i3>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i3>
    %141 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <>
    %143 = mux %150#1 [%25#0, %138#1] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = mux %150#2 [%trueResult_6, %138#0] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %145 = mux %150#3 [%25#1, %135] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %146 = mux %150#0 [%trueResult_8, %140] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i3>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i3>
    %149:2 = fork [2] %148 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i3>
    %result_26, %index_27 = control_merge [%trueResult_10, %142]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %150:4 = fork [4] %index_27 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %151 = buffer %result_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <>
    %153:3 = fork [3] %152 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %154 = constant %153#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 0 : i3} : <>, <i3>
    %155 = cmpi ne, %149#1, %154 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %156:6 = fork [6] %155 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %157 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %156#1, %158 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %159 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i32>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %156#2, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %161 = constant %153#1 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_32, %falseResult_33 = cond_br %156#5, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i1>
    sink %falseResult_33 {handshake.name = "sink10"} : <i1>
    %162 = extui %trueResult_32 {handshake.bb = 5 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %trueResult_34, %falseResult_35 = cond_br %156#0, %149#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i3>
    sink %falseResult_35 {handshake.name = "sink11"} : <i3>
    %trueResult_36, %falseResult_37 = cond_br %156#3, %153#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <>
    %163 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %156#4, %164 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink12"} : <i32>
    %165 = mux %179#1 [%trueResult_28, %trueResult_42] {handshake.bb = 6 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer44"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer45"} : <i32>
    %168:2 = fork [2] %167 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i32>
    %169 = mux %179#2 [%trueResult_30, %trueResult_44] {handshake.bb = 6 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i32>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i32>
    %172:2 = fork [2] %171 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i32>
    %173 = mux %179#3 [%162, %trueResult_46] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %174 = mux %179#0 [%trueResult_34, %trueResult_48] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer50"} : <i3>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i3>
    %177:2 = fork [2] %176 {handshake.bb = 6 : ui32, handshake.name = "fork33"} : <i3>
    %178 = extui %177#1 {handshake.bb = 6 : ui32, handshake.name = "extui4"} : <i3> to <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_50]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %179:4 = fork [4] %index_41 {handshake.bb = 6 : ui32, handshake.name = "fork34"} : <i1>
    %180 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %181 = constant %180 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %182:2 = fork [2] %181 {handshake.bb = 6 : ui32, handshake.name = "fork35"} : <i32>
    %183 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %184 = constant %183 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 7 : i32} : <>, <i32>
    %185 = shli %168#1, %184 {handshake.bb = 6 : ui32, handshake.name = "shli9"} : <i32>
    %186 = xori %168#0, %185 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %187 = addi %186, %172#1 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %188 = addi %172#0, %182#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %189 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer48"} : <i32>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer49"} : <i32>
    %191 = addi %190, %182#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %192:2 = fork [2] %191 {handshake.bb = 6 : ui32, handshake.name = "fork36"} : <i32>
    %193 = cmpi ne, %192#1, %178 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %194:5 = fork [5] %193 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %194#4, %187 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_44, %falseResult_45 = cond_br %194#3, %188 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %194#2, %192#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    sink %falseResult_47 {handshake.name = "sink14"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %194#0, %177#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_49 {handshake.name = "sink15"} : <i3>
    %195 = buffer %result_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer52"} : <>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer53"} : <>
    %trueResult_50, %falseResult_51 = cond_br %194#1, %196 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %197 = mux %index_53 [%falseResult, %falseResult_39, %falseResult_43] {handshake.bb = 7 : ui32, handshake.name = "mux13"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer54"} : <i32>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer55"} : <i32>
    %200:2 = fork [2] %199 {handshake.bb = 7 : ui32, handshake.name = "fork38"} : <i32>
    %201 = trunci %200#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i32> to <i8>
    %202 = constant %203 {handshake.bb = 7 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_37, %falseResult_51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %203 = source {handshake.bb = 7 : ui32, handshake.name = "source16"} : <>
    %204 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %205 = andi %201, %202 {handshake.bb = 7 : ui32, handshake.name = "andi1"} : <i8>
    %206:2 = fork [2] %205 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i8>
    %207 = constant %204 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 0 : i8} : <>, <i8>
    %208 = cmpi ugt, %206#1, %207 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i8>
    %209:3 = fork [3] %208 {handshake.bb = 7 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %209#1, %200#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %209#0, %206#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i8>
    sink %falseResult_57 {handshake.name = "sink16"} : <i8>
    %210 = buffer %result_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 7 : ui32, handshake.name = "buffer56"} : <>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 7 : ui32, handshake.name = "buffer57"} : <>
    %trueResult_58, %falseResult_59 = cond_br %209#2, %211 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <>
    %212 = buffer %trueResult_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer60"} : <i8>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer61"} : <i8>
    %214:3 = fork [3] %213 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i8>
    %215 = extui %214#2 {handshake.bb = 8 : ui32, handshake.name = "extui5"} : <i8> to <i10>
    %216 = constant %224 {handshake.bb = 8 : ui32, handshake.name = "constant8", value = -1 : i10} : <>, <i10>
    %217 = trunci %214#0 {handshake.bb = 8 : ui32, handshake.name = "trunci2"} : <i8> to <i3>
    %218 = constant %223#1 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = -1 : i3} : <>, <i3>
    %219 = buffer %trueResult_58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer62"} : <>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer63"} : <>
    %221:2 = fork [2] %220 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <>
    %222 = source {handshake.bb = 8 : ui32, handshake.name = "source18"} : <>
    %223:2 = fork [2] %222 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <>
    %224 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %225 = addi %215, %216 {handshake.bb = 8 : ui32, handshake.name = "addi22"} : <i10>
    %226 = andi %217, %218 {handshake.bb = 8 : ui32, handshake.name = "andi2"} : <i3>
    %227 = constant %223#0 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 7 : i10} : <>, <i10>
    %228 = cmpi ult, %225, %227 {handshake.bb = 8 : ui32, handshake.name = "cmpi6"} : <i10>
    %229:5 = fork [5] %228 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %230 = constant %221#0 {handshake.bb = 8 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %trueResult_60, %falseResult_61 = cond_br %229#3, %230 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i1>
    sink %falseResult_61 {handshake.name = "sink18"} : <i1>
    %231 = extui %trueResult_60 {handshake.bb = 8 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %232 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 8 : ui32, handshake.name = "buffer58"} : <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 8 : ui32, handshake.name = "buffer59"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %229#1, %233 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %229#4, %226 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    %trueResult_66, %falseResult_67 = cond_br %229#2, %221#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %trueResult_68, %falseResult_69 = cond_br %229#0, %214#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i8>
    sink %trueResult_68 {handshake.name = "sink19"} : <i8>
    %234 = buffer %falseResult_69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer66"} : <i8>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer67"} : <i8>
    %236 = extui %235 {handshake.bb = 9 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %237 = buffer %falseResult_65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer68"} : <i3>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer69"} : <i3>
    %239:2 = fork [2] %238 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <i3>
    %240 = extui %239#0 {handshake.bb = 9 : ui32, handshake.name = "extui8"} : <i3> to <i9>
    %241 = buffer %falseResult_67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer70"} : <>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer71"} : <>
    %243:2 = fork [2] %242 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <>
    %244 = subi %236, %240 {handshake.bb = 9 : ui32, handshake.name = "subi1"} : <i9>
    %245 = constant %243#0 {handshake.bb = 9 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %246 = extui %245 {handshake.bb = 9 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %247 = buffer %falseResult_63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 9 : ui32, handshake.name = "buffer64"} : <i32>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 9 : ui32, handshake.name = "buffer65"} : <i32>
    %249 = mux %260#2 [%246, %trueResult_72] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %250 = mux %260#3 [%248, %trueResult_74] {handshake.bb = 10 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer74"} : <i32>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer75"} : <i32>
    %253:2 = fork [2] %252 {handshake.bb = 10 : ui32, handshake.name = "fork47"} : <i32>
    %254 = mux %260#1 [%239#1, %trueResult_76] {handshake.bb = 10 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %255 = mux %260#0 [%244, %trueResult_78] {handshake.bb = 10 : ui32, handshake.name = "mux17"} : <i1>, [<i9>, <i9>] to <i9>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer78"} : <i9>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer79"} : <i9>
    %258:2 = fork [2] %257 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <i9>
    %259 = extsi %258#1 {handshake.bb = 10 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result_70, %index_71 = control_merge [%243#1, %trueResult_80]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %260:4 = fork [4] %index_71 {handshake.bb = 10 : ui32, handshake.name = "fork49"} : <i1>
    %261 = source {handshake.bb = 10 : ui32, handshake.name = "source20"} : <>
    %262 = constant %261 {handshake.bb = 10 : ui32, handshake.name = "constant37", value = 40503 : i32} : <>, <i32>
    %263:8 = fork [8] %262 {handshake.bb = 10 : ui32, handshake.name = "fork50"} : <i32>
    %264 = source {handshake.bb = 10 : ui32, handshake.name = "source21"} : <>
    %265 = constant %264 {handshake.bb = 10 : ui32, handshake.name = "constant38", value = 8 : i32} : <>, <i32>
    %266 = source {handshake.bb = 10 : ui32, handshake.name = "source22"} : <>
    %267 = constant %266 {handshake.bb = 10 : ui32, handshake.name = "constant39", value = 3 : i32} : <>, <i32>
    %268:8 = fork [8] %267 {handshake.bb = 10 : ui32, handshake.name = "fork51"} : <i32>
    %269 = shrui %253#1, %268#7 {handshake.bb = 10 : ui32, handshake.name = "shrui1"} : <i32>
    %270 = xori %253#0, %269 {handshake.bb = 10 : ui32, handshake.name = "xori9"} : <i32>
    %271 = addi %270, %263#7 {handshake.bb = 10 : ui32, handshake.name = "addi23"} : <i32>
    %272:2 = fork [2] %271 {handshake.bb = 10 : ui32, handshake.name = "fork52"} : <i32>
    %273 = shrui %272#1, %268#6 {handshake.bb = 10 : ui32, handshake.name = "shrui2"} : <i32>
    %274 = xori %272#0, %273 {handshake.bb = 10 : ui32, handshake.name = "xori10"} : <i32>
    %275 = addi %274, %263#6 {handshake.bb = 10 : ui32, handshake.name = "addi24"} : <i32>
    %276:2 = fork [2] %275 {handshake.bb = 10 : ui32, handshake.name = "fork53"} : <i32>
    %277 = shrui %276#1, %268#5 {handshake.bb = 10 : ui32, handshake.name = "shrui3"} : <i32>
    %278 = xori %276#0, %277 {handshake.bb = 10 : ui32, handshake.name = "xori11"} : <i32>
    %279 = addi %278, %263#5 {handshake.bb = 10 : ui32, handshake.name = "addi25"} : <i32>
    %280:2 = fork [2] %279 {handshake.bb = 10 : ui32, handshake.name = "fork54"} : <i32>
    %281 = shrui %280#1, %268#4 {handshake.bb = 10 : ui32, handshake.name = "shrui4"} : <i32>
    %282 = xori %280#0, %281 {handshake.bb = 10 : ui32, handshake.name = "xori12"} : <i32>
    %283 = addi %282, %263#4 {handshake.bb = 10 : ui32, handshake.name = "addi26"} : <i32>
    %284:2 = fork [2] %283 {handshake.bb = 10 : ui32, handshake.name = "fork55"} : <i32>
    %285 = shrui %284#1, %268#3 {handshake.bb = 10 : ui32, handshake.name = "shrui5"} : <i32>
    %286 = xori %284#0, %285 {handshake.bb = 10 : ui32, handshake.name = "xori13"} : <i32>
    %287 = addi %286, %263#3 {handshake.bb = 10 : ui32, handshake.name = "addi27"} : <i32>
    %288:2 = fork [2] %287 {handshake.bb = 10 : ui32, handshake.name = "fork56"} : <i32>
    %289 = shrui %288#1, %268#2 {handshake.bb = 10 : ui32, handshake.name = "shrui6"} : <i32>
    %290 = xori %288#0, %289 {handshake.bb = 10 : ui32, handshake.name = "xori14"} : <i32>
    %291 = addi %290, %263#2 {handshake.bb = 10 : ui32, handshake.name = "addi28"} : <i32>
    %292:2 = fork [2] %291 {handshake.bb = 10 : ui32, handshake.name = "fork57"} : <i32>
    %293 = shrui %292#1, %268#1 {handshake.bb = 10 : ui32, handshake.name = "shrui7"} : <i32>
    %294 = xori %292#0, %293 {handshake.bb = 10 : ui32, handshake.name = "xori15"} : <i32>
    %295 = addi %294, %263#1 {handshake.bb = 10 : ui32, handshake.name = "addi29"} : <i32>
    %296:2 = fork [2] %295 {handshake.bb = 10 : ui32, handshake.name = "fork58"} : <i32>
    %297 = shrui %296#1, %268#0 {handshake.bb = 10 : ui32, handshake.name = "shrui8"} : <i32>
    %298 = xori %296#0, %297 {handshake.bb = 10 : ui32, handshake.name = "xori16"} : <i32>
    %299 = addi %298, %263#0 {handshake.bb = 10 : ui32, handshake.name = "addi30"} : <i32>
    %300 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer72"} : <i32>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer73"} : <i32>
    %302 = addi %301, %265 {handshake.bb = 10 : ui32, handshake.name = "addi31"} : <i32>
    %303:2 = fork [2] %302 {handshake.bb = 10 : ui32, handshake.name = "fork59"} : <i32>
    %304 = cmpi ne, %303#1, %259 {handshake.bb = 10 : ui32, handshake.name = "cmpi7"} : <i32>
    %305:5 = fork [5] %304 {handshake.bb = 10 : ui32, handshake.name = "fork60"} : <i1>
    %trueResult_72, %falseResult_73 = cond_br %305#4, %303#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_73 {handshake.name = "sink21"} : <i32>
    %trueResult_74, %falseResult_75 = cond_br %305#3, %299 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %306:2 = fork [2] %falseResult_75 {handshake.bb = 10 : ui32, handshake.name = "fork61"} : <i32>
    %307 = buffer %254, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer76"} : <i3>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer77"} : <i3>
    %trueResult_76, %falseResult_77 = cond_br %305#1, %308 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i3>
    %trueResult_78, %falseResult_79 = cond_br %305#0, %258#0 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i9>
    sink %falseResult_79 {handshake.name = "sink22"} : <i9>
    %309 = buffer %result_70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 10 : ui32, handshake.name = "buffer80"} : <>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 10 : ui32, handshake.name = "buffer81"} : <>
    %trueResult_80, %falseResult_81 = cond_br %305#2, %310 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %311 = mux %317#1 [%231, %306#1] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %312 = mux %317#2 [%trueResult_62, %306#0] {handshake.bb = 11 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %313 = mux %317#0 [%trueResult_64, %falseResult_77] {handshake.bb = 11 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer86"} : <i3>
    %315 = buffer %314, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer87"} : <i3>
    %316:2 = fork [2] %315 {handshake.bb = 11 : ui32, handshake.name = "fork62"} : <i3>
    %result_82, %index_83 = control_merge [%trueResult_66, %falseResult_81]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %317:3 = fork [3] %index_83 {handshake.bb = 11 : ui32, handshake.name = "fork63"} : <i1>
    %318 = buffer %result_82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer88"} : <>
    %319 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer89"} : <>
    %320:3 = fork [3] %319 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <>
    %321 = constant %320#0 {handshake.bb = 11 : ui32, handshake.name = "constant44", value = 0 : i3} : <>, <i3>
    %322 = cmpi ne, %316#1, %321 {handshake.bb = 11 : ui32, handshake.name = "cmpi8"} : <i3>
    %323:5 = fork [5] %322 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i1>
    %324 = buffer %312, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer84"} : <i32>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer85"} : <i32>
    %trueResult_84, %falseResult_85 = cond_br %323#1, %325 {handshake.bb = 11 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    sink %falseResult_85 {handshake.name = "sink23"} : <i32>
    %326 = constant %320#1 {handshake.bb = 11 : ui32, handshake.name = "constant45", value = false} : <>, <i1>
    %trueResult_86, %falseResult_87 = cond_br %323#4, %326 {handshake.bb = 11 : ui32, handshake.name = "cond_br49"} : <i1>, <i1>
    sink %falseResult_87 {handshake.name = "sink24"} : <i1>
    %327 = extui %trueResult_86 {handshake.bb = 11 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_88, %falseResult_89 = cond_br %323#0, %316#0 {handshake.bb = 11 : ui32, handshake.name = "cond_br50"} : <i1>, <i3>
    sink %falseResult_89 {handshake.name = "sink25"} : <i3>
    %trueResult_90, %falseResult_91 = cond_br %323#2, %320#2 {handshake.bb = 11 : ui32, handshake.name = "cond_br51"} : <i1>, <>
    %328 = buffer %311, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 11 : ui32, handshake.name = "buffer82"} : <i32>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 11 : ui32, handshake.name = "buffer83"} : <i32>
    %trueResult_92, %falseResult_93 = cond_br %323#3, %329 {handshake.bb = 11 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    sink %trueResult_92 {handshake.name = "sink26"} : <i32>
    %330 = mux %340#1 [%trueResult_84, %trueResult_96] {handshake.bb = 12 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %331 = buffer %330, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer90"} : <i32>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer91"} : <i32>
    %333:2 = fork [2] %332 {handshake.bb = 12 : ui32, handshake.name = "fork66"} : <i32>
    %334 = mux %340#2 [%327, %trueResult_98] {handshake.bb = 12 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %335 = mux %340#0 [%trueResult_88, %trueResult_100] {handshake.bb = 12 : ui32, handshake.name = "mux23"} : <i1>, [<i3>, <i3>] to <i3>
    %336 = buffer %335, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer94"} : <i3>
    %337 = buffer %336, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer95"} : <i3>
    %338:2 = fork [2] %337 {handshake.bb = 12 : ui32, handshake.name = "fork67"} : <i3>
    %339 = extui %338#1 {handshake.bb = 12 : ui32, handshake.name = "extui11"} : <i3> to <i32>
    %result_94, %index_95 = control_merge [%trueResult_90, %trueResult_102]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %340:3 = fork [3] %index_95 {handshake.bb = 12 : ui32, handshake.name = "fork68"} : <i1>
    %341 = source {handshake.bb = 12 : ui32, handshake.name = "source23"} : <>
    %342 = constant %341 {handshake.bb = 12 : ui32, handshake.name = "constant41", value = 40503 : i32} : <>, <i32>
    %343 = source {handshake.bb = 12 : ui32, handshake.name = "source24"} : <>
    %344 = constant %343 {handshake.bb = 12 : ui32, handshake.name = "constant42", value = 1 : i32} : <>, <i32>
    %345 = source {handshake.bb = 12 : ui32, handshake.name = "source25"} : <>
    %346 = constant %345 {handshake.bb = 12 : ui32, handshake.name = "constant43", value = 3 : i32} : <>, <i32>
    %347 = shrui %333#1, %346 {handshake.bb = 12 : ui32, handshake.name = "shrui9"} : <i32>
    %348 = xori %333#0, %347 {handshake.bb = 12 : ui32, handshake.name = "xori17"} : <i32>
    %349 = addi %348, %342 {handshake.bb = 12 : ui32, handshake.name = "addi32"} : <i32>
    %350 = buffer %334, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer92"} : <i32>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer93"} : <i32>
    %352 = addi %351, %344 {handshake.bb = 12 : ui32, handshake.name = "addi33"} : <i32>
    %353:2 = fork [2] %352 {handshake.bb = 12 : ui32, handshake.name = "fork69"} : <i32>
    %354 = cmpi ne, %353#1, %339 {handshake.bb = 12 : ui32, handshake.name = "cmpi9"} : <i32>
    %355:4 = fork [4] %354 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %355#3, %349 {handshake.bb = 12 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %355#2, %353#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    sink %falseResult_99 {handshake.name = "sink27"} : <i32>
    %trueResult_100, %falseResult_101 = cond_br %355#0, %338#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br55"} : <i1>, <i3>
    sink %falseResult_101 {handshake.name = "sink28"} : <i3>
    %356 = buffer %result_94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 12 : ui32, handshake.name = "buffer96"} : <>
    %357 = buffer %356, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 12 : ui32, handshake.name = "buffer97"} : <>
    %trueResult_102, %falseResult_103 = cond_br %355#1, %357 {handshake.bb = 12 : ui32, handshake.name = "cond_br56"} : <i1>, <>
    %358 = mux %index_105 [%falseResult_55, %falseResult_93, %falseResult_97] {handshake.bb = 13 : ui32, handshake.name = "mux24"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_104, %index_105 = control_merge [%falseResult_59, %falseResult_91, %falseResult_103]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    %359 = buffer %result_104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer100"} : <>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer101"} : <>
    sink %360 {handshake.name = "sink29"} : <>
    %361 = buffer %358, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 13 : ui32, handshake.name = "buffer98"} : <i32>
    %362 = buffer %361, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 13 : ui32, handshake.name = "buffer99"} : <i32>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %362, %0#0 : <i32>, <>
  }
}

