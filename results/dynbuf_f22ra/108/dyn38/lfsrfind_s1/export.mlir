module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i8>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i8>
    %14 = mux %31#1 [%10, %13] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %15 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i32>
    %17 = mux %31#2 [%11, %16] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %21 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i16>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i16>
    %23 = mux %31#0 [%8, %22] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i16>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %27 = extui %26#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %28 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <>
    %result, %index = control_merge [%0#2, %29]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %30 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %31:3 = fork [3] %30 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %32 = cmpi eq, %20#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %36 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %trueResult, %falseResult = cond_br %35#1, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i8>
    %38 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %39 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_0, %falseResult_1 = cond_br %35#3, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %40 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i16>
    %trueResult_2, %falseResult_3 = cond_br %35#0, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %41 = buffer %20#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %35#2, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %42 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i16>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i16>
    %44 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i8>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i8>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i8>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i8>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %49 = constant %63#0 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i9} : <>, <i9>
    %50 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %55 = trunci %54#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %56 = constant %63#1 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %57 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <>
    %60:3 = fork [3] %59 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %61 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %62 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %63:3 = fork [3] %62 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %64 = constant %63#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %65 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %66:2 = fork [2] %65 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %67 = shrui %54#1, %64 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %68 = andi %55, %56 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %69 = constant %66#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %70 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %72 = cmpi eq, %71, %69 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %73 = constant %66#1 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 0 : i16} : <>, <i16>
    %74 = constant %61 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = -19456 : i16} : <>, <i16>
    %75 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %77 = select %76[%73, %74] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %78 = extui %77 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i16> to <i32>
    %79 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %81 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %83 = xori %80, %82 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %84 = addi %48, %49 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i9>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i9>
    %87:2 = fork [2] %86 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i9>
    %88 = buffer %87#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i9>
    %89 = trunci %88 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i9> to <i8>
    %90 = constant %60#0 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -256 : i9} : <>, <i9>
    %91 = cmpi ult, %87#1, %90 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i9>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %94:5 = fork [5] %93 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %94#0, %89 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_7 {handshake.name = "sink3"} : <i8>
    %95 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %97 = buffer %94#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %97, %96 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink4"} : <i32>
    %98 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i16>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i16>
    %trueResult_10, %falseResult_11 = cond_br %94#1, %99 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i16>
    sink %falseResult_11 {handshake.name = "sink5"} : <i16>
    %100 = buffer %60#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_12, %falseResult_13 = cond_br %94#3, %100 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %101 = constant %60#1 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -256 : i9} : <>, <i9>
    %102 = buffer %101, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i9>
    %trueResult_14, %falseResult_15 = cond_br %94#4, %102 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i9>
    sink %trueResult_14 {handshake.name = "sink6"} : <i9>
    %103 = buffer %index_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i1>
    %104 = mux %103 [%38, %falseResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i9>, <i9>] to <i9>
    %105 = extui %104 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i9> to <i32>
    %result_16, %index_17 = control_merge [%trueResult_0, %falseResult_13]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    sink %result_16 {handshake.name = "sink7"} : <>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %105, %0#1 : <i32>, <>
  }
}

