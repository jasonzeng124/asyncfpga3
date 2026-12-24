module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], resNames = ["out0", "end"]} {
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
    %12 = mux %22#1 [%10, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %22#2 [%11, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %17 = mux %22#0 [%8, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %21 = extui %20#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = cmpi eq, %16#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %trueResult, %falseResult = cond_br %24#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %27 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %28 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_0, %falseResult_1 = cond_br %24#3, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %24#0, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %24#2, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %30 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i16>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i16>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %33 = extui %32#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %34 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i8>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i8>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %37 = extui %36#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %38 = constant %46#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %39 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %42 = trunci %41#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %43 = constant %46#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %46:3 = fork [3] %45 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %47 = constant %46#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %50 = shrui %41#1, %47 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %51 = andi %42, %43 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %52 = constant %49#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %53 = cmpi eq, %51, %52 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %54 = constant %49#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %55 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %56 = select %53[%54, %55] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %57 = extui %56 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %58 = xori %50, %57 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %60 = addi %37, %38 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %61 = cmpi eq, %59#1, %33 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %62:5 = fork [5] %61 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %62#2, %60 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %63 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_8, %falseResult_9 = cond_br %62#4, %64 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %62#0, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %62#1, %36#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %62#3, %59#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %65 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i16>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i16>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %68 = extui %67#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %69 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i8>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i8>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %72 = extui %71#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %73 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %74 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %77 = trunci %76#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %78 = constant %82#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %83 = constant %82#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %84 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %86 = shrui %76#1, %83 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %87 = andi %77, %78 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %88 = constant %85#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %89 = cmpi eq, %87, %88 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %90 = constant %85#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %91 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %92 = select %89[%90, %91] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %93 = extui %92 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %94 = xori %86, %93 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %96 = addi %72, %73 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %97 = cmpi eq, %95#1, %68 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %98:5 = fork [5] %97 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %98#2, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %99 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_18, %falseResult_19 = cond_br %98#4, %100 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %98#0, %67#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %98#1, %71#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %trueResult_24, %falseResult_25 = cond_br %98#3, %95#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %101 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i16>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i16>
    %103:2 = fork [2] %102 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %104 = extui %103#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %105 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i8>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i8>
    %107:2 = fork [2] %106 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %108 = extui %107#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %109 = constant %115 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %110 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i32>
    %112:2 = fork [2] %111 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %113 = trunci %112#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %114 = constant %118#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %115 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %116 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %117 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %118:2 = fork [2] %117 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %119 = constant %118#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %120 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %121:2 = fork [2] %120 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %122 = shrui %112#1, %119 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %123 = andi %113, %114 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %124 = constant %121#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %125 = cmpi eq, %123, %124 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %126 = constant %121#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %127 = constant %116 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %128 = select %125[%126, %127] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %129 = extui %128 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %130 = xori %122, %129 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %132 = addi %108, %109 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %133 = cmpi eq, %131#1, %104 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %134:5 = fork [5] %133 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %134#2, %132 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %135 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <>
    %trueResult_28, %falseResult_29 = cond_br %134#4, %136 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %134#0, %103#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %134#1, %107#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %trueResult_34, %falseResult_35 = cond_br %134#3, %131#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %137 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i8>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer35"} : <i8>
    %139 = extui %138 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %140 = constant %149 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %141 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %144 = trunci %143#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %145 = constant %152#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %146 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <>
    %148:3 = fork [3] %147 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %149 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %150 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %151 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %152:2 = fork [2] %151 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %153 = constant %152#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %154 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %155:2 = fork [2] %154 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %156 = shrui %143#1, %153 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %157 = andi %144, %145 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %158 = constant %155#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %159 = cmpi eq, %157, %158 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %160 = constant %155#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %161 = constant %150 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %162 = select %159[%160, %161] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %163 = extui %162 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %164 = xori %156, %163 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %165 = addi %139, %140 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %166:2 = fork [2] %165 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %167 = trunci %166#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %168 = constant %148#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %169 = cmpi ult, %166#1, %168 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %170:5 = fork [5] %169 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %170#0, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %170#2, %164 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %171 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i16>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i16>
    %trueResult_40, %falseResult_41 = cond_br %170#1, %172 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %170#3, %148#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %173 = constant %148#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %170#4, %173 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %174 = mux %index_47 [%27, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i9>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer41"} : <i9>
    %177 = extui %176 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    %178 = buffer %result_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer42"} : <>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer43"} : <>
    sink %179 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %177, %0#1 : <i32>, <>
  }
}

