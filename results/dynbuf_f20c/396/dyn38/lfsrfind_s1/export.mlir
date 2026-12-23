module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.11111111 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = mux %21#1 [%10, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %21#2 [%11, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %16 = mux %21#0 [%8, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %19 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %20 = extui %19 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %22 = buffer %15#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %23 = cmpi eq, %22, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %trueResult, %falseResult = cond_br %25#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i8>
    %28 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %29 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %30 = buffer %25#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %30, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %31 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %trueResult_2, %falseResult_3 = cond_br %25#0, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %32 = buffer %15#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %25#2, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %33 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i16>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %36 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i8>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %38 = extui %37#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %39 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %41:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %42 = trunci %41#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %43 = constant %46#1 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %46:3 = fork [3] %45 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %47 = constant %46#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %50 = shrui %41#1, %47 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %51 = andi %42, %43 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %52 = constant %49#0 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %53 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i1>
    %54 = cmpi eq, %53, %52 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %55 = constant %49#1 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 0 : i16} : <>, <i16>
    %56 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -19456 : i16} : <>, <i16>
    %57 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i1>
    %58 = select %57[%55, %56] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %59 = extui %58 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %60 = buffer %50, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %61 = xori %60, %59 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %64 = addi %38, %40 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %65 = cmpi eq, %63#1, %35 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %66:5 = fork [5] %65 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %66#2, %64 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %67 = buffer %66#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %67, %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %66#0, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %66#1, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %66#3, %63#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %68 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i16>
    %69 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i8>
    %70 = extui %69 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %71 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 2 : i9} : <>, <i9>
    %72 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %74 = buffer %73#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %75 = trunci %74 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %76 = constant %81#0 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %77:3 = fork [3] %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %79 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <>
    %82 = constant %81#1 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %83 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %85 = buffer %73#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %86 = shrui %85, %82 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %87 = andi %75, %76 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %88 = constant %84#0 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %89 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %90 = cmpi eq, %89, %88 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %91 = constant %84#1 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 0 : i16} : <>, <i16>
    %92 = constant %79 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = -19456 : i16} : <>, <i16>
    %93 = select %90[%91, %92] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %94 = extui %93 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i16> to <i32>
    %95 = buffer %86, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %96 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %97 = xori %95, %96 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %98 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i9>
    %99 = addi %98, %71 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i9>
    %101:2 = fork [2] %100 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i9>
    %102 = buffer %101#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i9>
    %103 = trunci %102 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i9> to <i8>
    %104 = constant %77#0 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = -256 : i9} : <>, <i9>
    %105 = cmpi ult, %101#1, %104 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i9>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %107:5 = fork [5] %106 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %107#0, %103 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %falseResult_17 {handshake.name = "sink8"} : <i8>
    %trueResult_18, %falseResult_19 = cond_br %107#2, %97 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink9"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %107#1, %68 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i16>
    sink %falseResult_21 {handshake.name = "sink10"} : <i16>
    %108 = buffer %77#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <>
    %trueResult_22, %falseResult_23 = cond_br %107#3, %108 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %109 = constant %77#1 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -256 : i9} : <>, <i9>
    %110 = buffer %109, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i9>
    %trueResult_24, %falseResult_25 = cond_br %107#4, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i9>
    sink %trueResult_24 {handshake.name = "sink11"} : <i9>
    %111 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i9>
    %112 = mux %index_27 [%28, %111, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i2>, [<i9>, <i9>, <i9>] to <i9>
    %113 = extui %112 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i9> to <i32>
    %result_26, %index_27 = control_merge [%trueResult_0, %trueResult_8, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>, <>] to <>, <i2>
    sink %result_26 {handshake.name = "sink12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %113, %0#1 : <i32>, <>
  }
}

