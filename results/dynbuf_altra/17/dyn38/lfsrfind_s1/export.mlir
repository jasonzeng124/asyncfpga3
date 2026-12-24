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
    %12 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i8>
    %13 = mux %25#1 [%10, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %14 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %16 = mux %25#2 [%11, %15] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %18 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i16>
    %20 = mux %25#0 [%8, %19] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %22 = extui %21#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %23 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <>
    %result, %index = control_merge [%0#2, %24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %26 = cmpi eq, %17#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %27:4 = fork [4] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult, %falseResult = cond_br %27#1, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i8>
    %28 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %trueResult_0, %falseResult_1 = cond_br %27#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %27#0, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %27#2, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %29 = extui %falseResult {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %30 = constant %38#0 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i9} : <>, <i9>
    %31:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %32 = trunci %31#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %33 = constant %38#1 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %34 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <>
    %35:3 = fork [3] %34 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %38:3 = fork [3] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %39 = constant %38#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %42 = shrui %31#1, %39 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %43 = andi %32, %33 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %44 = constant %41#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %45 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i1>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i1>
    %47 = cmpi eq, %46, %44 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %48 = constant %41#1 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 0 : i16} : <>, <i16>
    %49 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = -19456 : i16} : <>, <i16>
    %50 = select %47[%48, %49] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %51 = extui %50 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i16> to <i32>
    %52 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %54 = xori %53, %51 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %55 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i9>
    %56 = addi %55, %30 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i9>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i9>
    %59 = trunci %58#0 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i9> to <i8>
    %60 = constant %35#0 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -256 : i9} : <>, <i9>
    %61 = cmpi ult, %58#1, %60 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i9>
    %62:5 = fork [5] %61 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %62#0, %59 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_7 {handshake.name = "sink3"} : <i8>
    %trueResult_8, %falseResult_9 = cond_br %62#2, %54 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink4"} : <i32>
    %63 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i16>
    %trueResult_10, %falseResult_11 = cond_br %62#1, %63 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i16>
    sink %falseResult_11 {handshake.name = "sink5"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %62#3, %35#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %64 = constant %35#1 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -256 : i9} : <>, <i9>
    %trueResult_14, %falseResult_15 = cond_br %62#4, %64 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i9>
    sink %trueResult_14 {handshake.name = "sink6"} : <i9>
    %65 = mux %index_17 [%28, %falseResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i9>, <i9>] to <i9>
    %66 = extui %65 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i9> to <i32>
    %result_16, %index_17 = control_merge [%trueResult_0, %falseResult_13]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    sink %result_16 {handshake.name = "sink7"} : <>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %66, %0#1 : <i32>, <>
  }
}

