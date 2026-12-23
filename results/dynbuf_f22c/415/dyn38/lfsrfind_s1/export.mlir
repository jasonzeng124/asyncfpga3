module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = mux %23#1 [%10, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %23#2 [%11, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %17 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i16>
    %18 = mux %23#0 [%8, %17] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %22 = extui %21#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %24 = cmpi eq, %16#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %trueResult, %falseResult = cond_br %25#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %27 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %28 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_0, %falseResult_1 = cond_br %25#3, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %25#0, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %25#2, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %29 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i16>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %31 = extui %30#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %32 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i8>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %34 = extui %33#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %35 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %37 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %39 = trunci %38#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %40 = constant %44#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %41 = buffer %falseResult_1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44:3 = fork [3] %43 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %45 = constant %44#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %48 = shrui %38#1, %45 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %49 = andi %39, %40 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %50 = constant %47#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %51 = cmpi eq, %49, %50 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %52 = constant %47#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %53 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %54 = select %51[%52, %53] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %55 = extui %54 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %56 = xori %48, %55 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %58 = addi %34, %36 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %59 = cmpi eq, %57#1, %31 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i1>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i1>
    %62:5 = fork [5] %61 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %62#2, %58 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %62#4, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %63 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i16>
    %trueResult_10, %falseResult_11 = cond_br %62#0, %63 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %62#1, %33#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %64 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %62#3, %64 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %65:2 = fork [2] %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %66 = extui %65#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %67:2 = fork [2] %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %68 = extui %67#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %69 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %70 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %72 = trunci %71#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %73 = constant %77#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %78 = constant %77#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %81 = buffer %71#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %82 = shrui %81, %78 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %83 = andi %72, %73 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %84 = constant %80#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %85 = cmpi eq, %83, %84 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %86 = constant %80#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %87 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %88 = select %85[%86, %87] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %89 = extui %88 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %90 = xori %82, %89 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %92 = addi %68, %69 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %93 = cmpi eq, %91#1, %66 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %94:5 = fork [5] %93 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %94#2, %92 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %trueResult_18, %falseResult_19 = cond_br %94#4, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %94#0, %65#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %94#1, %67#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %trueResult_24, %falseResult_25 = cond_br %94#3, %91#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %95 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i16>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <i16>
    %97:2 = fork [2] %96 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %98 = extui %97#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %99 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i8>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i8>
    %101:2 = fork [2] %100 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %102 = extui %101#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %103 = constant %109 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %104:2 = fork [2] %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %105 = trunci %104#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %106 = constant %112#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %107 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <>
    %109 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %110 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %111 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %112:2 = fork [2] %111 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %113 = constant %112#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %114 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %115:2 = fork [2] %114 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %116 = shrui %104#1, %113 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %117 = andi %105, %106 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %118 = constant %115#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %119 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i1>
    %120 = cmpi eq, %119, %118 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %121 = constant %115#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %122 = constant %110 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %123 = select %120[%121, %122] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %124 = extui %123 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %125 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i32>
    %126 = xori %125, %124 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %130 = addi %102, %103 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %131 = cmpi eq, %129#1, %98 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %132:5 = fork [5] %131 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %132#2, %130 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %132#4, %108 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %132#0, %97#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %132#1, %101#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %trueResult_34, %falseResult_35 = cond_br %132#3, %129#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %133 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %134 = constant %139 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %135:2 = fork [2] %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %136 = trunci %135#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %137 = constant %142#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %138:3 = fork [3] %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %139 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %140 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %141 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %142:2 = fork [2] %141 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %143 = constant %142#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %144 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %145:2 = fork [2] %144 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %146 = shrui %135#1, %143 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %147 = andi %136, %137 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %148 = constant %145#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %149 = cmpi eq, %147, %148 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %150 = constant %145#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %151 = constant %140 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %152 = select %149[%150, %151] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %153 = extui %152 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %154 = xori %146, %153 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %155 = addi %133, %134 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %156:2 = fork [2] %155 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %157 = trunci %156#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %158 = constant %138#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %159 = cmpi ult, %156#1, %158 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <i1>
    %161:5 = fork [5] %160 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %161#0, %157 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %161#2, %154 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %161#1, %falseResult_31 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %161#3, %138#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %162 = constant %138#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %161#4, %162 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %163 = mux %index_47 [%27, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %164 = extui %163 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %164, %0#1 : <i32>, <>
  }
}

