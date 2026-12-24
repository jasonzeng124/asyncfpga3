module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %18 = buffer %17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %21 = extui %20#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = cmpi eq, %16#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = buffer %12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %trueResult, %falseResult = cond_br %25#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %28 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %29 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %30 = buffer %25#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %30, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %31 = buffer %20#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %trueResult_2, %falseResult_3 = cond_br %25#0, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %32 = buffer %16#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %33 = buffer %25#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %33, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %34 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i16>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %36 = extui %35#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %37 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i8>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %39 = extui %38#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %40 = constant %46#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %41:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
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
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %61 = buffer %40, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i9>
    %62 = addi %39, %61 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %63 = cmpi eq, %60#1, %36 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %64:5 = fork [5] %63 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %64#2, %62 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %65 = buffer %64#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %65, %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %64#0, %35#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %64#1, %38#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %64#3, %60#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %66 = buffer %falseResult_11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i16>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %68 = extui %67#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %69 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i8>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %71 = extui %70#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %72 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %73:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %74 = trunci %73#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %75 = constant %79#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %80 = constant %79#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %82:2 = fork [2] %81 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %83 = buffer %73#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %84 = buffer %80, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %85 = shrui %83, %84 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %86 = andi %74, %75 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %87 = constant %82#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %88 = cmpi eq, %86, %87 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %89 = constant %82#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %90 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %91 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %92 = select %91[%89, %90] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %93 = extui %92 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %94 = xori %85, %93 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %95:2 = fork [2] %94 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %96 = addi %71, %72 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %97 = cmpi eq, %95#1, %68 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %98:5 = fork [5] %97 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %98#2, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %trueResult_18, %falseResult_19 = cond_br %98#4, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %98#0, %67#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %98#1, %70#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %99 = buffer %95#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %98#3, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %100 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer25"} : <i16>
    %101:2 = fork [2] %100 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %102 = extui %101#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %103 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i8>
    %104:2 = fork [2] %103 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %105 = extui %104#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %106 = constant %112 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %107 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer24"} : <i32>
    %108:2 = fork [2] %107 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %109 = trunci %108#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %110 = constant %115#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %111 = buffer %falseResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <>
    %112 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %113 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %114 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %115:2 = fork [2] %114 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %116 = constant %115#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %117 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %118:2 = fork [2] %117 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %119 = shrui %108#1, %116 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %120 = andi %109, %110 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %121 = constant %118#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %122 = cmpi eq, %120, %121 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %123 = constant %118#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %124 = constant %113 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %125 = select %122[%123, %124] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %126 = extui %125 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %127 = buffer %119, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i32>
    %128 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i32>
    %129 = xori %127, %128 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %131 = addi %105, %106 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %132 = cmpi eq, %130#1, %102 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %133:5 = fork [5] %132 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %133#2, %131 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %133#4, %111 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %133#0, %101#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %133#1, %104#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %trueResult_34, %falseResult_35 = cond_br %133#3, %130#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %134 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %135 = constant %142 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %136 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %138 = trunci %137#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %139 = constant %145#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %140 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <>
    %141:3 = fork [3] %140 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %142 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %143 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %144 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %145:2 = fork [2] %144 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %146 = constant %145#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %147 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %148:2 = fork [2] %147 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %149 = shrui %137#1, %146 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %150 = andi %138, %139 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %151 = constant %148#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %152 = cmpi eq, %150, %151 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %153 = constant %148#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %154 = constant %143 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %155 = select %152[%153, %154] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %156 = extui %155 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %157 = xori %149, %156 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %158 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i9>
    %159 = addi %158, %135 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %160:2 = fork [2] %159 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %161 = trunci %160#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %162 = constant %141#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %163 = cmpi ult, %160#1, %162 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %164:5 = fork [5] %163 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %164#0, %161 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %164#2, %157 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %165 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i16>
    %trueResult_40, %falseResult_41 = cond_br %164#1, %165 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %164#3, %141#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %166 = constant %141#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %164#4, %166 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %167 = mux %index_47 [%28, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %168 = extui %167 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %168, %0#1 : <i32>, <>
  }
}

