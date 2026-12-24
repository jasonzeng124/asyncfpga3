module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i8>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i8>
    %14 = mux %26#1 [%10, %13] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %15 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %16 = mux %26#2 [%11, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %19 = mux %26#0 [%8, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %23 = extui %22#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %24 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <>
    %result, %index = control_merge [%0#2, %25]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %26:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %27 = cmpi eq, %18#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %30:4 = fork [4] %29 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %31 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %trueResult, %falseResult = cond_br %30#1, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i8>
    %33 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %34 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_0, %falseResult_1 = cond_br %30#3, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %35 = buffer %22#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %trueResult_2, %falseResult_3 = cond_br %30#0, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %36 = buffer %18#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %30#2, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %37 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i16>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i16>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %40 = extui %39#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %41 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i8>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i8>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %44 = extui %43#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %45 = buffer %52#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <>
    %46 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %47:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %48 = trunci %47#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %49 = constant %52#1 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %52:3 = fork [3] %51 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %53 = constant %52#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %55:2 = fork [2] %54 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %56 = buffer %47#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %58 = shrui %57, %53 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %59 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i1>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %61 = andi %60, %49 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %62 = constant %55#0 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %63 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %65 = cmpi eq, %64, %62 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %66 = constant %55#1 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 0 : i16} : <>, <i16>
    %67 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -19456 : i16} : <>, <i16>
    %68 = select %65[%66, %67] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %69 = extui %68 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %70 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %72 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %74 = xori %71, %73 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %76 = addi %44, %46 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %77 = cmpi eq, %75#1, %40 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i1>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %80:5 = fork [5] %79 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %80#2, %76 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %81 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_8, %falseResult_9 = cond_br %80#4, %81 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %82 = buffer %39#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i16>
    %trueResult_10, %falseResult_11 = cond_br %80#0, %82 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %80#1, %43#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %83 = buffer %75#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %80#3, %84 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %85 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i8>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i8>
    %87 = extui %86 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %88 = constant %97 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 2 : i9} : <>, <i9>
    %89 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %92 = trunci %91#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %93 = constant %100#0 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %94 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <>
    %96:3 = fork [3] %95 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    %97 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %98 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %99 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <>
    %101 = constant %100#1 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %102 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %103:2 = fork [2] %102 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %104 = shrui %91#1, %101 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %105 = andi %92, %93 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %106 = constant %103#0 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %107 = cmpi eq, %105, %106 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %108 = constant %103#1 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 0 : i16} : <>, <i16>
    %109 = constant %98 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = -19456 : i16} : <>, <i16>
    %110 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i1>
    %112 = select %111[%108, %109] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %113 = extui %112 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i16> to <i32>
    %114 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %116 = xori %115, %113 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %117 = addi %87, %88 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i9>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i9>
    %120:2 = fork [2] %119 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i9>
    %121 = trunci %120#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i9> to <i8>
    %122 = constant %96#0 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = -256 : i9} : <>, <i9>
    %123 = cmpi ult, %120#1, %122 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i9>
    %124:5 = fork [5] %123 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %124#0, %121 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %falseResult_17 {handshake.name = "sink8"} : <i8>
    %125 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %127 = buffer %124#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %127, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink9"} : <i32>
    %128 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i16>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i16>
    %130 = buffer %124#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i1>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %131, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i16>
    sink %falseResult_21 {handshake.name = "sink10"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %124#3, %96#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %132 = constant %96#1 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -256 : i9} : <>, <i9>
    %trueResult_24, %falseResult_25 = cond_br %124#4, %132 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i9>
    sink %trueResult_24 {handshake.name = "sink11"} : <i9>
    %133 = mux %index_27 [%33, %trueResult_6, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i2>, [<i9>, <i9>, <i9>] to <i9>
    %134 = extui %133 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i9> to <i32>
    %result_26, %index_27 = control_merge [%trueResult_0, %trueResult_8, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>, <>] to <>, <i2>
    sink %result_26 {handshake.name = "sink12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %134, %0#1 : <i32>, <>
  }
}

