module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %25 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %26 = buffer %22#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %26, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %22#0, %18#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %22#2, %15#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %27:2 = fork [2] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %28 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %29 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i8>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %31 = extui %30#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %32 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %33:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %34 = trunci %33#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %35 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %38:3 = fork [3] %37 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %39 = constant %38#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %42 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %43 = shrui %42, %39 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %44 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i1>
    %45 = andi %44, %35 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %46 = constant %41#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %47 = cmpi eq, %45, %46 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %48 = constant %41#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %49 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %50 = select %47[%48, %49] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %51 = extui %50 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %52 = xori %43, %51 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %54 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %55 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %56 = cmpi eq, %53#1, %55 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %57:5 = fork [5] %56 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %57#2, %54 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %58 = buffer %57#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %58, %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %59 = buffer %27#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i16>
    %60 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %60, %59 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %61 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i8>
    %62 = buffer %57#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %62, %61 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %57#3, %53#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %63:2 = fork [2] %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %64 = extui %63#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %65:2 = fork [2] %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %66 = extui %65#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %67 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %68:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %69 = buffer %68#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %70 = trunci %69 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %71 = constant %75#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %76 = constant %75#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %78:2 = fork [2] %77 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %79 = buffer %68#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %80 = shrui %79, %76 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %81 = andi %70, %71 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %82 = constant %78#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %83 = cmpi eq, %81, %82 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %84 = constant %78#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %85 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %86 = select %83[%84, %85] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %87 = extui %86 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %88 = xori %80, %87 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %90 = addi %66, %67 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %91 = cmpi eq, %89#1, %64 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %92:5 = fork [5] %91 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %93 = buffer %92#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %93, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %94 = buffer %92#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %94, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %92#0, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %95 = buffer %92#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %95, %65#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %trueResult_24, %falseResult_25 = cond_br %92#3, %89#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %96 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i16>
    %97:2 = fork [2] %96 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %98 = extui %97#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %99:2 = fork [2] %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %100 = extui %99#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %101 = constant %106 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %102 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer21"} : <i32>
    %103:2 = fork [2] %102 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %104 = trunci %103#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %105 = constant %109#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %106 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %107 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %108 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %109:2 = fork [2] %108 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %110 = constant %109#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %111 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %112:2 = fork [2] %111 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %113 = shrui %103#1, %110 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %114 = andi %104, %105 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %115 = constant %112#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %116 = cmpi eq, %114, %115 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %117 = constant %112#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %118 = constant %107 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %119 = select %116[%117, %118] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %120 = extui %119 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %121 = xori %113, %120 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %123 = addi %100, %101 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %124 = cmpi eq, %122#1, %98 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %125:5 = fork [5] %124 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %125#2, %123 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %125#4, %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %126 = buffer %97#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i16>
    %trueResult_30, %falseResult_31 = cond_br %125#0, %126 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %125#1, %99#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %trueResult_34, %falseResult_35 = cond_br %125#3, %122#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %127 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i16>
    %128 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %129 = constant %136 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %130 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i32>
    %131:2 = fork [2] %130 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %132 = trunci %131#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %133 = constant %139#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %134 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <>
    %135:3 = fork [3] %134 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %136 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %137 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %138 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %139:2 = fork [2] %138 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %140 = constant %139#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %141 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %142:2 = fork [2] %141 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %143 = shrui %131#1, %140 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %144 = andi %132, %133 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %145 = constant %142#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %146 = cmpi eq, %144, %145 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %147 = constant %142#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %148 = constant %137 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %149 = select %146[%147, %148] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %150 = extui %149 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %151 = xori %143, %150 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %152 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i9>
    %153 = addi %152, %129 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %154:2 = fork [2] %153 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %155 = trunci %154#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %156 = constant %135#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %157 = cmpi ult, %154#1, %156 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %158:5 = fork [5] %157 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %158#0, %155 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %159 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %158#2, %159 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %158#1, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %158#3, %135#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %160 = constant %135#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %158#4, %160 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %161 = mux %index_47 [%24, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %162 = extui %161 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %162, %0#1 : <i32>, <>
  }
}

