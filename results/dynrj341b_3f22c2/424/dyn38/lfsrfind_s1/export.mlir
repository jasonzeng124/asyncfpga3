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
    %12 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i8>
    %13 = mux %25#1 [%10, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %14 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %16 = mux %25#2 [%11, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %18 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i16>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i16>
    %20 = mux %25#0 [%8, %19] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %22 = extui %21#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %23 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <>
    %result, %index = control_merge [%0#2, %24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %26 = cmpi eq, %17#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %27:4 = fork [4] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult, %falseResult = cond_br %27#1, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %28 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %29 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <>
    %trueResult_0, %falseResult_1 = cond_br %27#3, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %27#0, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %27#2, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %30:2 = fork [2] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %31 = extui %30#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %32 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i8>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i8>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %35 = extui %34#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %36 = constant %43#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %37:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %38 = trunci %37#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %39 = constant %43#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %40 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %43:3 = fork [3] %42 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %44 = constant %43#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %47 = buffer %37#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %49 = buffer %44, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %50 = shrui %48, %49 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %51 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i1>
    %53 = andi %52, %39 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %54 = constant %46#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %55 = cmpi eq, %53, %54 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %56 = constant %46#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %57 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %58 = select %55[%56, %57] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i16>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i16>
    %61 = extui %60 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %62 = xori %50, %61 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %64 = buffer %36, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i9>
    %65 = addi %35, %64 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %66 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %68 = cmpi eq, %63#1, %67 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i1>
    %70:5 = fork [5] %69 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %71 = buffer %70#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %71, %65 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %72 = buffer %70#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %72, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %73 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i16>
    %trueResult_10, %falseResult_11 = cond_br %70#0, %73 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %74 = buffer %70#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i1>
    %75 = buffer %74, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %75, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %70#3, %63#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %76 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i16>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i16>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %79 = extui %78#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %80 = buffer %falseResult_13, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i8>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %82 = extui %81#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %83 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %84:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %85 = buffer %84#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %87 = trunci %86 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %88 = buffer %93#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %94 = constant %93#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %97 = shrui %84#1, %94 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %98 = andi %87, %89 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %99 = constant %96#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %100 = cmpi eq, %98, %99 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %101 = constant %96#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %102 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %103 = select %100[%101, %102] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %104 = extui %103 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %105 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %107 = xori %106, %104 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %110 = addi %82, %83 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %111 = cmpi eq, %109#1, %79 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %113:5 = fork [5] %112 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %114 = buffer %113#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %114, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %trueResult_18, %falseResult_19 = cond_br %113#4, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %113#0, %78#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %115 = buffer %113#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %115, %81#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %116 = buffer %109#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %117 = buffer %113#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %117, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %118 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i16>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i16>
    %120:2 = fork [2] %119 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %121 = extui %120#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %122 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i8>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i8>
    %124:2 = fork [2] %123 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %125 = extui %124#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %126 = constant %131 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %127:2 = fork [2] %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %128 = trunci %127#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %129 = constant %134#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %130 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <>
    %131 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %132 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %133 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %134:2 = fork [2] %133 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %135 = constant %134#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %136 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %137:2 = fork [2] %136 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %138 = shrui %127#1, %135 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %139 = andi %128, %129 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %140 = constant %137#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %141 = cmpi eq, %139, %140 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %142 = constant %137#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %143 = constant %132 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %144 = select %141[%142, %143] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i16>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i16>
    %147 = extui %146 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %148 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i32>
    %150 = xori %149, %147 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %151:2 = fork [2] %150 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %152 = addi %125, %126 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %153 = cmpi eq, %151#1, %121 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %154:5 = fork [5] %153 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %155 = buffer %154#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %155, %152 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %154#4, %130 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %156 = buffer %120#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i16>
    %trueResult_30, %falseResult_31 = cond_br %154#0, %156 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %154#1, %124#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %157 = buffer %151#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i32>
    %158 = buffer %154#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %158, %157 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %159 = buffer %falseResult_31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i16>
    %160 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %161 = constant %166 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %162:2 = fork [2] %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %163 = trunci %162#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %164 = constant %169#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %165:3 = fork [3] %falseResult_29 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %166 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %167 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %168 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %169:2 = fork [2] %168 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %170 = constant %169#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %171 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %172:2 = fork [2] %171 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %173 = shrui %162#1, %170 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %174 = andi %163, %164 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %175 = constant %172#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %176 = buffer %174, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer53"} : <i1>
    %177 = cmpi eq, %176, %175 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %178 = constant %172#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %179 = constant %167 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %180 = select %177[%178, %179] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %181 = extui %180 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %182 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i32>
    %183 = xori %182, %181 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %184 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i9>
    %185 = addi %184, %161 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %186:2 = fork [2] %185 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %187 = buffer %186#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i9>
    %188 = trunci %187 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %189 = buffer %165#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <>
    %190 = constant %189 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <i9>
    %192 = cmpi ult, %186#1, %191 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i1>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i1>
    %195:5 = fork [5] %194 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %195#0, %188 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %trueResult_38, %falseResult_39 = cond_br %195#2, %183 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %195#1, %159 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %196 = buffer %165#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <>
    %trueResult_42, %falseResult_43 = cond_br %195#3, %196 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %197 = buffer %165#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <>
    %198 = constant %197 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %195#4, %198 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %199 = mux %index_47 [%28, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %200 = extui %199 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %200, %0#1 : <i32>, <>
  }
}

