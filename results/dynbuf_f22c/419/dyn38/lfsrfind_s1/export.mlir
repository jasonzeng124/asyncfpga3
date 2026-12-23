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
    %12 = mux %22#1 [%10, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = buffer %22#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %14 = mux %13 [%11, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %17 = mux %22#0 [%8, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %20 = buffer %19#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %21 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = buffer %16#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %24 = cmpi eq, %23, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = buffer %12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %trueResult, %falseResult = cond_br %25#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %27 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %28 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_0, %falseResult_1 = cond_br %25#3, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %29 = buffer %19#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %trueResult_2, %falseResult_3 = cond_br %25#0, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %25#2, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %30:2 = fork [2] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %31 = extui %30#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %32:2 = fork [2] %falseResult {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %33 = extui %32#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %34 = constant %41#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %35 = buffer %falseResult_5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %37 = trunci %36#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %38 = constant %41#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %41:3 = fork [3] %40 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %42 = constant %41#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %45 = shrui %36#1, %42 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %46 = andi %37, %38 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %47 = constant %44#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %48 = cmpi eq, %46, %47 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %49 = constant %44#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %50 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %51 = select %48[%49, %50] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %52 = extui %51 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %53 = xori %45, %52 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %55 = addi %33, %34 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %56 = cmpi eq, %54#1, %31 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %57:5 = fork [5] %56 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %57#2, %55 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %57#4, %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %57#0, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %57#1, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %57#3, %54#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %58 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i16>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %60 = extui %59#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %61:2 = fork [2] %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %62 = extui %61#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %63 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %64 = buffer %falseResult_15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %66 = trunci %65#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %67 = constant %71#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %72 = constant %71#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %75 = shrui %65#1, %72 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %76 = andi %66, %67 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %77 = constant %74#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %78 = cmpi eq, %76, %77 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %79 = constant %74#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %80 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %81 = select %78[%79, %80] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %82 = buffer %81, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i16>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i16>
    %84 = extui %83 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %85 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %86 = xori %85, %84 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %88 = addi %62, %63 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %89 = cmpi eq, %87#1, %60 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %90:5 = fork [5] %89 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %90#2, %88 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %trueResult_18, %falseResult_19 = cond_br %90#4, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %90#0, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %90#1, %61#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %91 = buffer %90#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %91, %87#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %92 = buffer %falseResult_21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i16>
    %93:2 = fork [2] %92 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %94 = extui %93#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %95:2 = fork [2] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %96 = extui %95#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %97 = constant %101 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %98:2 = fork [2] %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %99 = trunci %98#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %100 = constant %104#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %101 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %102 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %103 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %104:2 = fork [2] %103 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %105 = constant %104#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %106 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %107:2 = fork [2] %106 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %108 = shrui %98#1, %105 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %109 = andi %99, %100 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %110 = constant %107#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %111 = cmpi eq, %109, %110 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %112 = constant %107#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %113 = constant %102 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %114 = select %111[%112, %113] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %115 = extui %114 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %116 = xori %108, %115 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %117:2 = fork [2] %116 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %118 = addi %96, %97 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %119 = cmpi eq, %117#1, %94 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %120:5 = fork [5] %119 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %120#2, %118 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %120#4, %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %120#0, %93#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %120#1, %95#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %trueResult_34, %falseResult_35 = cond_br %120#3, %117#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %121 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %122 = constant %131 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %123 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i32>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i32>
    %125:2 = fork [2] %124 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %126 = trunci %125#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %127 = constant %134#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %128 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <>
    %130:3 = fork [3] %129 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %131 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %132 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %133 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %134:2 = fork [2] %133 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %135 = constant %134#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %136 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %137:2 = fork [2] %136 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %138 = shrui %125#1, %135 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %139 = andi %126, %127 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %140 = constant %137#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %141 = cmpi eq, %139, %140 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %142 = constant %137#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %143 = constant %132 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %144 = select %141[%142, %143] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %145 = buffer %144, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i16>
    %146 = extui %145 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %147 = buffer %138, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i32>
    %148 = xori %147, %146 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %149 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i9>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i9>
    %151 = addi %150, %122 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %152:2 = fork [2] %151 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %153 = trunci %152#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %154 = constant %130#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %155 = cmpi ult, %152#1, %154 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %156 = buffer %155, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i1>
    %157:5 = fork [5] %156 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %157#0, %153 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %158 = buffer %157#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %158, %148 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %159 = buffer %falseResult_31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i16>
    %trueResult_40, %falseResult_41 = cond_br %157#1, %159 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %157#3, %130#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %160 = constant %130#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %157#4, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %161 = mux %index_47 [%27, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %162 = extui %161 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %162, %0#1 : <i32>, <>
  }
}

