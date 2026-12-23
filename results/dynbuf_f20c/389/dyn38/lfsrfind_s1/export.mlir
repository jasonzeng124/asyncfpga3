module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = mux %21#1 [%10, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %21#2 [%11, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %17 = mux %21#0 [%8, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %20 = extui %19#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %22 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %23 = cmpi eq, %16#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25 = buffer %12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %trueResult, %falseResult = cond_br %24#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %27 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %28 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_0, %falseResult_1 = cond_br %24#3, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %29 = buffer %19#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %trueResult_2, %falseResult_3 = cond_br %24#0, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %24#2, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %30 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i16>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %33 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i8>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %36 = constant %43#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %37 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %39 = trunci %38#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %40 = constant %43#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %43:3 = fork [3] %42 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %44 = constant %43#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %47 = shrui %38#1, %44 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %48 = andi %39, %40 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %49 = constant %46#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %50 = cmpi eq, %48, %49 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %51 = constant %46#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %52 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %53 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i1>
    %54 = select %53[%51, %52] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %55 = extui %54 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %56 = buffer %47, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %57 = xori %56, %55 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %60 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i9>
    %61 = addi %35, %60 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %62 = cmpi eq, %59#1, %32 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %63:5 = fork [5] %62 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %63#2, %61 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %64 = buffer %falseResult_1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %trueResult_8, %falseResult_9 = cond_br %63#4, %64 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %63#0, %31#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %63#1, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %63#3, %59#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %65 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i16>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %67 = extui %66#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %68 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i8>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %70 = extui %69#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %71 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %72 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %74 = trunci %73#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %75 = constant %80#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %76 = buffer %falseResult_9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %81 = constant %80#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %84 = shrui %73#1, %81 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %85 = andi %74, %75 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %86 = constant %83#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %87 = cmpi eq, %85, %86 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %88 = constant %83#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %89 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %90 = select %87[%88, %89] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %91 = extui %90 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %92 = buffer %84, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %93 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %94 = xori %92, %93 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %96 = addi %70, %71 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %97 = cmpi eq, %95#1, %67 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %98:5 = fork [5] %97 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %98#2, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %trueResult_18, %falseResult_19 = cond_br %98#4, %76 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %98#0, %66#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %98#1, %69#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %trueResult_24, %falseResult_25 = cond_br %98#3, %95#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %99 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i16>
    %100:2 = fork [2] %99 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %101 = extui %100#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %102 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i8>
    %103:2 = fork [2] %102 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %104 = extui %103#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %105 = constant %111 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %106 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i32>
    %107:2 = fork [2] %106 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %108 = trunci %107#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %109 = constant %114#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %110 = buffer %falseResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer22"} : <>
    %111 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %112 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %113 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %114:2 = fork [2] %113 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %115 = constant %114#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %116 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %117:2 = fork [2] %116 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %118 = shrui %107#1, %115 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %119 = andi %108, %109 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %120 = constant %117#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %121 = cmpi eq, %119, %120 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %122 = constant %117#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %123 = constant %112 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %124 = select %121[%122, %123] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %125 = extui %124 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %126 = buffer %118, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i32>
    %127 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %128 = xori %126, %127 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %129:2 = fork [2] %128 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %130 = addi %104, %105 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %131 = cmpi eq, %129#1, %101 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %132:5 = fork [5] %131 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %132#2, %130 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %132#4, %110 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %132#0, %100#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %132#1, %103#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %trueResult_34, %falseResult_35 = cond_br %132#3, %129#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %133 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %134 = constant %141 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %135 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i32>
    %136:2 = fork [2] %135 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %137 = trunci %136#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %138 = constant %144#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %139 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <>
    %140:3 = fork [3] %139 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %141 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %142 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %143 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %144:2 = fork [2] %143 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %145 = constant %144#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %146 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %147:2 = fork [2] %146 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %148 = shrui %136#1, %145 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %149 = andi %137, %138 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %150 = constant %147#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %151 = cmpi eq, %149, %150 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %152 = constant %147#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %153 = constant %142 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %154 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer33"} : <i1>
    %155 = select %154[%152, %153] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %156 = extui %155 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %157 = buffer %148, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i32>
    %158 = xori %157, %156 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %159 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i9>
    %160 = addi %159, %134 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer34"} : <i9>
    %162:2 = fork [2] %161 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %163 = trunci %162#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %164 = constant %140#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %165 = cmpi ult, %162#1, %164 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %166:5 = fork [5] %165 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %166#0, %163 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %166#2, %158 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %167 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i16>
    %trueResult_40, %falseResult_41 = cond_br %166#1, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %166#3, %140#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %168 = constant %140#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %166#4, %168 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %169 = mux %index_47 [%27, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %170 = extui %169 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %170, %0#1 : <i32>, <>
  }
}

