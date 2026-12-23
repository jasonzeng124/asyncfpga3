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
    %12 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i8>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i8>
    %14 = mux %29#1 [%10, %13] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %15 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <i32>
    %16 = mux %29#2 [%11, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %20 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i16>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i16>
    %22 = mux %29#0 [%8, %21] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i16>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %26 = extui %25#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %27 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <>
    %result, %index = control_merge [%0#2, %28]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %29:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %30 = cmpi eq, %19#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %32 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %33 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %trueResult, %falseResult = cond_br %33, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %34 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %35 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_0, %falseResult_1 = cond_br %31#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %31#0, %25#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %31#2, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %36 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i16>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i16>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %39 = extui %38#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %40 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i8>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i8>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %43 = extui %42#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %44 = constant %54#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %45 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %48 = trunci %47#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %49 = constant %54#1 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %50 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %54:3 = fork [3] %53 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %55 = constant %54#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %57:2 = fork [2] %56 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %58 = buffer %47#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %59 = shrui %58, %55 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %60 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i1>
    %62 = andi %61, %49 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %63 = constant %57#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %64 = cmpi eq, %62, %63 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %65 = constant %57#1 {handshake.bb = 2 : ui32, handshake.name = "constant24", value = 0 : i16} : <>, <i16>
    %66 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant25", value = -19456 : i16} : <>, <i16>
    %67 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %69 = select %68[%65, %66] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %70 = extui %69 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %71 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %73 = xori %72, %70 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %75 = buffer %44, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i9>
    %76 = addi %43, %75 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %77 = buffer %74#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %79 = cmpi eq, %78, %39 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i1>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %82:5 = fork [5] %81 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %82#2, %76 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %82#4, %51 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %83 = buffer %38#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i16>
    %84 = buffer %83, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i16>
    %trueResult_10, %falseResult_11 = cond_br %82#0, %84 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %82#1, %42#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %85 = buffer %74#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %82#3, %86 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %87 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i16>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i16>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i16>
    %90 = extui %89#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %91 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i8>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i8>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i8>
    %94 = extui %93#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i8> to <i9>
    %95 = constant %103 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 2 : i9} : <>, <i9>
    %96 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %98:2 = fork [2] %97 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %99 = trunci %98#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %100 = constant %106#0 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = true} : <>, <i1>
    %101 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <>
    %103 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %104 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %105 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %107 = constant %106#1 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %108 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %109:2 = fork [2] %108 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <>
    %110 = shrui %98#1, %107 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %111 = andi %99, %100 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %112 = constant %109#0 {handshake.bb = 3 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %113 = cmpi eq, %111, %112 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %114 = constant %109#1 {handshake.bb = 3 : ui32, handshake.name = "constant29", value = 0 : i16} : <>, <i16>
    %115 = constant %104 {handshake.bb = 3 : ui32, handshake.name = "constant30", value = -19456 : i16} : <>, <i16>
    %116 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i1>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %118 = select %117[%114, %115] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i16>
    %120 = extui %119 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i16> to <i32>
    %121 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %122 = xori %121, %120 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %123:2 = fork [2] %122 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %124 = addi %94, %95 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %125 = buffer %123#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %127 = cmpi eq, %126, %90 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %130:5 = fork [5] %129 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %130#2, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i9>
    sink %falseResult_17 {handshake.name = "sink8"} : <i9>
    %trueResult_18, %falseResult_19 = cond_br %130#4, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %131 = buffer %89#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i16>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i16>
    %trueResult_20, %falseResult_21 = cond_br %130#0, %132 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i16>
    sink %trueResult_20 {handshake.name = "sink9"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %130#1, %93#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    sink %trueResult_22 {handshake.name = "sink10"} : <i8>
    %133 = buffer %123#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %130#3, %134 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink11"} : <i32>
    %135 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i16>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i16>
    %137:2 = fork [2] %136 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i16>
    %138 = extui %137#1 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i16> to <i32>
    %139 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i8>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i8>
    %141:2 = fork [2] %140 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i8>
    %142 = extui %141#1 {handshake.bb = 4 : ui32, handshake.name = "extui11"} : <i8> to <i9>
    %143 = constant %150 {handshake.bb = 4 : ui32, handshake.name = "constant31", value = 3 : i9} : <>, <i9>
    %144:2 = fork [2] %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %145 = buffer %144#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i32>
    %147 = trunci %146 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %148 = constant %153#0 {handshake.bb = 4 : ui32, handshake.name = "constant32", value = true} : <>, <i1>
    %149 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <>
    %150 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %151 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %152 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %153:2 = fork [2] %152 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    %154 = constant %153#1 {handshake.bb = 4 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %155 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %156:2 = fork [2] %155 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %157 = buffer %144#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i32>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i32>
    %159 = shrui %158, %154 {handshake.bb = 4 : ui32, handshake.name = "shrui2"} : <i32>
    %160 = andi %147, %148 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i1>
    %161 = constant %156#0 {handshake.bb = 4 : ui32, handshake.name = "constant33", value = false} : <>, <i1>
    %162 = cmpi eq, %160, %161 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i1>
    %163 = constant %156#1 {handshake.bb = 4 : ui32, handshake.name = "constant34", value = 0 : i16} : <>, <i16>
    %164 = constant %151 {handshake.bb = 4 : ui32, handshake.name = "constant35", value = -19456 : i16} : <>, <i16>
    %165 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i1>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i1>
    %167 = select %166[%163, %164] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer65"} : <i16>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer66"} : <i16>
    %170 = extui %169 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i16> to <i32>
    %171 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i32>
    %173 = xori %172, %170 {handshake.bb = 4 : ui32, handshake.name = "xori2"} : <i32>
    %174:2 = fork [2] %173 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %175 = addi %142, %143 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i9>
    %176 = cmpi eq, %174#1, %138 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer69"} : <i1>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer70"} : <i1>
    %179:5 = fork [5] %178 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %179#2, %175 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink13"} : <i9>
    %trueResult_28, %falseResult_29 = cond_br %179#4, %149 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %180 = buffer %137#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i16>
    %trueResult_30, %falseResult_31 = cond_br %179#0, %180 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i16>
    sink %trueResult_30 {handshake.name = "sink14"} : <i16>
    %trueResult_32, %falseResult_33 = cond_br %179#1, %141#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %trueResult_32 {handshake.name = "sink15"} : <i8>
    %181 = buffer %174#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer67"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %179#3, %182 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink16"} : <i32>
    %183 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer73"} : <i8>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer74"} : <i8>
    %185 = extui %184 {handshake.bb = 5 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %186 = constant %193 {handshake.bb = 5 : ui32, handshake.name = "constant36", value = 4 : i9} : <>, <i9>
    %187:2 = fork [2] %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %188 = trunci %187#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %189 = constant %196#0 {handshake.bb = 5 : ui32, handshake.name = "constant37", value = true} : <>, <i1>
    %190 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer71"} : <>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer72"} : <>
    %192:3 = fork [3] %191 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <>
    %193 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %194 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %195 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %196:2 = fork [2] %195 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <>
    %197 = constant %196#1 {handshake.bb = 5 : ui32, handshake.name = "constant22", value = 1 : i32} : <>, <i32>
    %198 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %199:2 = fork [2] %198 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <>
    %200 = buffer %187#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer77"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer78"} : <i32>
    %202 = shrui %201, %197 {handshake.bb = 5 : ui32, handshake.name = "shrui3"} : <i32>
    %203 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer79"} : <i1>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer80"} : <i1>
    %205 = andi %204, %189 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i1>
    %206 = constant %199#0 {handshake.bb = 5 : ui32, handshake.name = "constant38", value = false} : <>, <i1>
    %207 = cmpi eq, %205, %206 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i1>
    %208 = constant %199#1 {handshake.bb = 5 : ui32, handshake.name = "constant39", value = 0 : i16} : <>, <i16>
    %209 = constant %194 {handshake.bb = 5 : ui32, handshake.name = "constant40", value = -19456 : i16} : <>, <i16>
    %210 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer84"} : <i1>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer85"} : <i1>
    %212 = select %211[%208, %209] {handshake.bb = 5 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %213 = extui %212 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i16> to <i32>
    %214 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer83"} : <i32>
    %215 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer86"} : <i32>
    %216 = xori %214, %215 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i32>
    %217 = addi %185, %186 {handshake.bb = 5 : ui32, handshake.name = "addi3"} : <i9>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer88"} : <i9>
    %219:2 = fork [2] %218 {handshake.bb = 5 : ui32, handshake.name = "fork31"} : <i9>
    %220 = buffer %219#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer89"} : <i9>
    %221 = trunci %220 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i9> to <i8>
    %222 = constant %192#0 {handshake.bb = 5 : ui32, handshake.name = "constant41", value = -256 : i9} : <>, <i9>
    %223 = buffer %219#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer90"} : <i9>
    %224 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer91"} : <i9>
    %225 = cmpi ult, %223, %224 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i9>
    %226:5 = fork [5] %225 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %226#0, %221 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i8>
    sink %falseResult_37 {handshake.name = "sink18"} : <i8>
    %227 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer87"} : <i32>
    %228 = buffer %226#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer92"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %228, %227 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink19"} : <i32>
    %229 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer75"} : <i16>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer76"} : <i16>
    %trueResult_40, %falseResult_41 = cond_br %226#1, %230 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i16>
    sink %falseResult_41 {handshake.name = "sink20"} : <i16>
    %231 = buffer %192#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer82"} : <>
    %trueResult_42, %falseResult_43 = cond_br %226#3, %231 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %232 = buffer %192#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer81"} : <>
    %233 = constant %232 {handshake.bb = 5 : ui32, handshake.name = "constant42", value = -256 : i9} : <>, <i9>
    %trueResult_44, %falseResult_45 = cond_br %226#4, %233 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i9>
    sink %trueResult_44 {handshake.name = "sink21"} : <i9>
    %234 = mux %index_47 [%34, %trueResult_6, %trueResult_16, %trueResult_26, %falseResult_45] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i3>, [<i9>, <i9>, <i9>, <i9>, <i9>] to <i9>
    %235 = extui %234 {handshake.bb = 6 : ui32, handshake.name = "extui15"} : <i9> to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_8, %trueResult_18, %trueResult_28, %falseResult_43]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink22"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %235, %0#1 : <i32>, <>
  }
}

