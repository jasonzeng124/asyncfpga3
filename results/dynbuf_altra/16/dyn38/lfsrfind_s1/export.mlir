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
    %12 = mux %18#1 [%10, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %18#2 [%11, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %15 = mux %18#0 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %17 = extui %16#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %19 = cmpi eq, %14#1, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult, %falseResult = cond_br %20#1, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i8>
    %21 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %trueResult_0, %falseResult_1 = cond_br %20#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %20#0, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %20#2, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %22 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i16>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i16>
    %24 = extui %falseResult {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %25 = constant %34#0 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i9} : <>, <i9>
    %26:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %27 = trunci %26#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %28 = constant %34#1 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %29 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <>
    %31:3 = fork [3] %30 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %34:3 = fork [3] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %35 = constant %34#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %38 = shrui %26#1, %35 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = andi %27, %28 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %40 = constant %37#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %41 = cmpi eq, %39, %40 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %42 = constant %37#1 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 0 : i16} : <>, <i16>
    %43 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = -19456 : i16} : <>, <i16>
    %44 = select %41[%42, %43] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i16> to <i32>
    %46 = xori %38, %45 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %47 = addi %24, %25 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i9>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i9>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i9>
    %51 = trunci %50#0 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i9> to <i8>
    %52 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -256 : i9} : <>, <i9>
    %53 = cmpi ult, %50#1, %52 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i9>
    %54:5 = fork [5] %53 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %54#0, %51 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_7 {handshake.name = "sink3"} : <i8>
    %55 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %54#2, %56 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink4"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %54#1, %23 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i16>
    sink %falseResult_11 {handshake.name = "sink5"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %54#3, %31#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %57 = constant %31#1 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -256 : i9} : <>, <i9>
    %trueResult_14, %falseResult_15 = cond_br %54#4, %57 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i9>
    sink %trueResult_14 {handshake.name = "sink6"} : <i9>
    %58 = mux %index_17 [%21, %falseResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i9>, <i9>] to <i9>
    %59 = extui %58 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i9> to <i32>
    %result_16, %index_17 = control_merge [%trueResult_0, %falseResult_13]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    sink %result_16 {handshake.name = "sink7"} : <>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %59, %0#1 : <i32>, <>
  }
}

