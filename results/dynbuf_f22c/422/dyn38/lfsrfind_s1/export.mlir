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
    %12 = buffer %27#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %13 = mux %12 [%10, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %14 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %15 = mux %27#2 [%11, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %19 = buffer %27#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %20 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer76"} : <i16>
    %21 = mux %19 [%8, %20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %24 = extui %23#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %25 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer77"} : <>
    %result, %index = control_merge [%0#2, %25]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %26 = buffer %index, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %27:3 = fork [3] %26 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %28 = cmpi eq, %18#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %30:4 = fork [4] %29 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %31 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %32 = buffer %30#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %trueResult, %falseResult = cond_br %32, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %33 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %34 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %35 = buffer %30#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %35, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %36 = buffer %23#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %37 = buffer %30#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %37, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %38 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %39 = buffer %30#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %39, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %40 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i16>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %42 = extui %41#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %43 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i8>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %45 = extui %44#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %46 = constant %54#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %47 = buffer %falseResult_5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %49 = buffer %48#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %50 = trunci %49 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %51 = constant %54#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %54:3 = fork [3] %53 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %55 = constant %54#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %57:2 = fork [2] %56 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %58 = buffer %48#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %59 = shrui %58, %55 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %60 = andi %50, %51 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %61 = constant %57#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %62 = cmpi eq, %60, %61 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %63 = constant %57#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %64 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %65 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %66 = select %65[%63, %64] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %67 = extui %66 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %68 = buffer %59, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %69 = xori %68, %67 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %72 = addi %45, %46 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %73 = cmpi eq, %71#1, %42 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %74:5 = fork [5] %73 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %75 = buffer %72, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i9>
    %trueResult_6, %falseResult_7 = cond_br %74#2, %75 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %74#4, %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %74#0, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %76 = buffer %44#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i8>
    %77 = buffer %74#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %77, %76 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %74#3, %71#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %78 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i16>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i16>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %81 = extui %80#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %82 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i8>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %84 = extui %83#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %85 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %86 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %88 = buffer %87#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %89 = trunci %88 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %90 = constant %94#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %93 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %94:2 = fork [2] %93 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %95 = buffer %94#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <>
    %96 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %97 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %99 = buffer %87#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %100 = shrui %99, %96 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %101 = andi %89, %90 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %102 = constant %98#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %103 = cmpi eq, %101, %102 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %104 = constant %98#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %105 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %106 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %107 = select %106[%104, %105] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %108 = extui %107 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %110 = xori %100, %109 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %112 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i9>
    %113 = addi %112, %85 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %114 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %115 = buffer %111#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %117 = cmpi eq, %116, %114 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %118:5 = fork [5] %117 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %118#2, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %119 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <>
    %trueResult_18, %falseResult_19 = cond_br %118#4, %120 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %121 = buffer %80#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i16>
    %trueResult_20, %falseResult_21 = cond_br %118#0, %121 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %122 = buffer %83#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i8>
    %trueResult_22, %falseResult_23 = cond_br %118#1, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %123 = buffer %111#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %118#3, %123 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %124 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i16>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i16>
    %126:2 = fork [2] %125 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %127 = extui %126#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %128 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i8>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i8>
    %130:2 = fork [2] %129 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %131 = extui %130#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %132 = constant %138 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %133 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %134:2 = fork [2] %133 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %135 = buffer %134#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %136 = trunci %135 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %137 = constant %141#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %138 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %139 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %140 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %141:2 = fork [2] %140 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %142 = constant %141#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %143 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %144:2 = fork [2] %143 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %145 = buffer %134#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %146 = shrui %145, %142 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %147 = andi %136, %137 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %148 = constant %144#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %149 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i1>
    %150 = cmpi eq, %149, %148 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %151 = constant %144#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %152 = constant %139 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %153 = select %150[%151, %152] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %154 = extui %153 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %155 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i32>
    %156 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i32>
    %157 = xori %155, %156 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %161 = addi %131, %132 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %162 = cmpi eq, %160#1, %127 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %163:5 = fork [5] %162 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %163#2, %161 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %164 = buffer %falseResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <>
    %165 = buffer %163#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %165, %164 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %163#0, %126#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %163#1, %130#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %166 = buffer %163#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %166, %160#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %167 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i16>
    %168 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %169 = constant %174 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %170:2 = fork [2] %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %171 = trunci %170#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %172 = constant %177#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %173:3 = fork [3] %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %174 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %175 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %176 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %177:2 = fork [2] %176 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %178 = constant %177#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %179 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %180:2 = fork [2] %179 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %181 = shrui %170#1, %178 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %182 = andi %171, %172 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %183 = constant %180#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %184 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer64"} : <i1>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer65"} : <i1>
    %186 = cmpi eq, %185, %183 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %187 = constant %180#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %188 = constant %175 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %189 = select %186[%187, %188] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %190 = extui %189 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %191 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer63"} : <i32>
    %192 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer66"} : <i32>
    %193 = xori %191, %192 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %194 = addi %168, %169 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i9>
    %196:2 = fork [2] %195 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %197 = buffer %196#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i9>
    %198 = trunci %197 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %199 = buffer %173#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <>
    %201 = constant %200 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %202 = buffer %196#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i9>
    %203 = buffer %202, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i9>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <i9>
    %205 = cmpi ult, %204, %201 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <i1>
    %207:5 = fork [5] %206 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %208 = buffer %207#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %208, %198 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %207#2, %193 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %207#1, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %209 = buffer %173#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <>
    %210 = buffer %207#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %210, %209 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %211 = constant %173#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %212 = buffer %211, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i9>
    %trueResult_44, %falseResult_45 = cond_br %207#4, %212 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %213 = mux %index_47 [%33, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %214 = extui %213 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %214, %0#1 : <i32>, <>
  }
}

