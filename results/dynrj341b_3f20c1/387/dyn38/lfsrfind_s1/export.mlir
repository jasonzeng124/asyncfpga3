module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.076923077000000006 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = buffer %trueResult_36, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i8>
    %13 = mux %22#1 [%10, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %14 = mux %22#2 [%11, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %18 = mux %22#0 [%8, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %21 = extui %20#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %24 = cmpi eq, %17#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %26 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %trueResult, %falseResult = cond_br %25#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %28 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %29 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_0, %falseResult_1 = cond_br %25#3, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %30 = buffer %20#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %trueResult_2, %falseResult_3 = cond_br %25#0, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %25#2, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %31 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i16>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %33 = extui %32#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %34 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i8>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %36 = extui %35#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %37 = constant %44#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %38 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %40 = trunci %39#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %41 = constant %44#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44:3 = fork [3] %43 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %45 = constant %44#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %48 = buffer %39#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %49 = buffer %45, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %50 = shrui %48, %49 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %51 = andi %40, %41 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %52 = constant %47#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %53 = cmpi eq, %51, %52 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %54 = constant %47#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %55 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %56 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i1>
    %57 = select %56[%54, %55] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %58 = extui %57 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %59 = xori %50, %58 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %61:2 = fork [2] %60 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %62 = addi %36, %37 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %63 = cmpi eq, %61#1, %33 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %64:5 = fork [5] %63 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %65 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i9>
    %trueResult_6, %falseResult_7 = cond_br %64#2, %65 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %66 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %trueResult_8, %falseResult_9 = cond_br %64#4, %66 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %64#0, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %67 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i8>
    %trueResult_12, %falseResult_13 = cond_br %64#1, %67 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %64#3, %61#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %68 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i16>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %70 = extui %69#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %71 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i8>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %73 = extui %72#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %74 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %75 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %77 = trunci %76#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %78 = constant %83#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %79 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %83:2 = fork [2] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %84 = buffer %83#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <>
    %85 = constant %84 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %86 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %88 = shrui %76#1, %85 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %89 = andi %77, %78 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %90 = constant %87#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %91 = cmpi eq, %89, %90 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %92 = constant %87#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %93 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %94 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %95 = select %94[%92, %93] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %96 = extui %95 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %97 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %98 = xori %97, %96 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %100:2 = fork [2] %99 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %101 = addi %73, %74 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %102 = cmpi eq, %100#1, %70 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %103:5 = fork [5] %102 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %103#2, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %trueResult_18, %falseResult_19 = cond_br %103#4, %79 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %104 = buffer %103#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %104, %69#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %103#1, %72#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %trueResult_24, %falseResult_25 = cond_br %103#3, %100#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %105 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i16>
    %106:2 = fork [2] %105 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %107 = extui %106#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %108 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i8>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i8>
    %110:2 = fork [2] %109 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %111 = extui %110#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %112 = constant %116 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %113:2 = fork [2] %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %114 = trunci %113#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %115 = constant %119#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %116 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %117 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %118 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %119:2 = fork [2] %118 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %120 = constant %119#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %121 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %122:2 = fork [2] %121 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %123 = buffer %113#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %124 = shrui %123, %120 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %125 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i1>
    %126 = andi %125, %115 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %127 = constant %122#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %128 = cmpi eq, %126, %127 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %129 = constant %122#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %130 = constant %117 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %131 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i1>
    %132 = select %131[%129, %130] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i16>
    %134 = extui %133 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %135 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %136 = xori %135, %134 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %138 = addi %111, %112 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %139 = cmpi eq, %137#1, %107 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %140:5 = fork [5] %139 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %140#2, %138 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %141 = buffer %falseResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <>
    %trueResult_28, %falseResult_29 = cond_br %140#4, %141 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %142 = buffer %106#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i16>
    %trueResult_30, %falseResult_31 = cond_br %140#0, %142 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %143 = buffer %110#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i8>
    %144 = buffer %140#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %144, %143 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %145 = buffer %137#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %140#3, %145 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %146 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i16>
    %147 = extui %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %148 = constant %155 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %149 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %150:2 = fork [2] %149 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %151 = trunci %150#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %152 = constant %158#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %153 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <>
    %154:3 = fork [3] %153 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %155 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %156 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %157 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %158:2 = fork [2] %157 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %159 = constant %158#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %160 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %161:2 = fork [2] %160 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %162 = shrui %150#1, %159 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %163 = andi %151, %152 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %164 = constant %161#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %165 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i1>
    %166 = cmpi eq, %165, %164 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %167 = constant %161#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %168 = constant %156 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %169 = select %166[%167, %168] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i16>
    %171 = extui %170 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %172 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %173 = xori %172, %171 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %174 = addi %147, %148 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer48"} : <i9>
    %176:2 = fork [2] %175 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %177 = trunci %176#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %178 = constant %154#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %179 = cmpi ult, %176#1, %178 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %180:5 = fork [5] %179 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %180#0, %177 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %181 = buffer %180#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %181, %173 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %182 = buffer %146, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <i16>
    %trueResult_40, %falseResult_41 = cond_br %180#1, %182 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %trueResult_42, %falseResult_43 = cond_br %180#3, %154#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %183 = constant %154#1 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %180#4, %183 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %184 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer40"} : <i9>
    %185 = buffer %index_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer51"} : <i3>
    %186 = mux %185 [%28, %trueResult_6, %trueResult_16, %184, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %187 = extui %186 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %187, %0#1 : <i32>, <>
  }
}

