module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = trunci %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "trunci0"} : <i32> to <i16>
    %2 = constant %6#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i16} : <>, <i16>
    %3 = trunci %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "trunci1"} : <i32> to <i16>
    %4 = constant %6#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -1 : i16} : <>, <i16>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %6:2 = fork [2] %5 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <>
    %7 = andi %1, %2 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i16>
    %8 = andi %3, %4 {handshake.bb = 0 : ui32, handshake.name = "andi1"} : <i16>
    %9 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    %11 = extui %7 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i16> to <i32>
    %12 = mux %20#1 [%10, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %20#2 [%11, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %16 = mux %20#0 [%8, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %19 = extui %18#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %21 = cmpi eq, %15#1, %19 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %22:4 = fork [4] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %23 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %trueResult, %falseResult = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %24 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %trueResult_0, %falseResult_1 = cond_br %22#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %22#0, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %22#2, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %25 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i16>
    %26:2 = fork [2] %25 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %27 = extui %26#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %28 = buffer %falseResult, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i8>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %31 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %32 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %34 = trunci %33#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %35 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %38:3 = fork [3] %37 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %39 = constant %38#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %42 = shrui %33#1, %39 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %43 = andi %34, %35 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %44 = constant %41#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %45 = cmpi eq, %43, %44 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %46 = constant %41#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %47 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %48 = select %45[%46, %47] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %49 = extui %48 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %50 = xori %42, %49 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %52 = addi %30, %31 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %53 = cmpi eq, %51#1, %27 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %54:5 = fork [5] %53 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %54#2, %52 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %55 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_8, %falseResult_9 = cond_br %54#4, %55 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %54#0, %26#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %54#1, %29#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %54#3, %51#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %56:2 = fork [2] %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %57 = extui %56#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %58:2 = fork [2] %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %59 = extui %58#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %60 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %61:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %62 = trunci %61#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %63 = constant %67#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %68 = constant %67#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %71 = shrui %61#1, %68 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %72 = andi %62, %63 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %73 = constant %70#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %74 = cmpi eq, %72, %73 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %75 = constant %70#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %76 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %77 = select %74[%75, %76] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %78 = extui %77 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %79 = xori %71, %78 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %81 = addi %59, %60 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %82 = cmpi eq, %80#1, %57 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %83:5 = fork [5] %82 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %83#2, %81 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %trueResult_18, %falseResult_19 = cond_br %83#4, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %83#0, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %83#1, %58#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %trueResult_24, %falseResult_25 = cond_br %83#3, %80#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %84 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i16>
    %85:2 = fork [2] %84 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %86 = extui %85#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %87 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i8>
    %88:2 = fork [2] %87 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %89 = extui %88#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %90 = constant %95 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %91:2 = fork [2] %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %92 = trunci %91#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %93 = constant %98#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %94 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <>
    %95 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %96 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %97 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %98:2 = fork [2] %97 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %99 = constant %98#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %100 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %101:2 = fork [2] %100 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %102 = shrui %91#1, %99 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %103 = andi %92, %93 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %104 = constant %101#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %105 = cmpi eq, %103, %104 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %106 = constant %101#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %107 = constant %96 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %108 = select %105[%106, %107] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %109 = extui %108 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %110 = xori %102, %109 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i32>
    %112:2 = fork [2] %111 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %113 = addi %89, %90 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %114 = cmpi eq, %112#1, %86 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %115:5 = fork [5] %114 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %115#2, %113 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %115#4, %94 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %115#0, %85#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %115#1, %88#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %trueResult_34, %falseResult_35 = cond_br %115#3, %112#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %116 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %117 = constant %122 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %118:2 = fork [2] %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %119 = trunci %118#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %120 = constant %125#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %121:3 = fork [3] %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %122 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %123 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %124 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %125:2 = fork [2] %124 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %126 = constant %125#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %127 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %128:2 = fork [2] %127 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %129 = shrui %118#1, %126 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %130 = andi %119, %120 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %131 = constant %128#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %132 = cmpi eq, %130, %131 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %133 = constant %128#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %134 = constant %123 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %135 = select %132[%133, %134] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %136 = extui %135 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %137 = xori %129, %136 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %138 = addi %116, %117 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %139:2 = fork [2] %138 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %140 = trunci %139#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %141 = constant %121#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %142 = cmpi ult, %139#1, %141 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %143:5 = fork [5] %142 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %143#0, %140 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %143#2, %137 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %143#1, %falseResult_31 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %143#3, %121#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %144 = constant %121#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %143#4, %144 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %145 = mux %index_47 [%24, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %146 = extui %145 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %146, %0#1 : <i32>, <>
  }
}

