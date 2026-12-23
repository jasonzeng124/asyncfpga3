module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i8>
    %13 = mux %24#1 [%10, %12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %14 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %15 = mux %24#2 [%11, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %18 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i16>
    %19 = mux %24#0 [%8, %18] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i16>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %22 = extui %21#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %23 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <>
    %result, %index = control_merge [%0#2, %23]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %24:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %25 = cmpi eq, %17#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %26:4 = fork [4] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %27 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %trueResult, %falseResult = cond_br %26#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i8>
    %28 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %trueResult_0, %falseResult_1 = cond_br %26#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %26#0, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %26#2, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %29 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i16>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %31 = extui %30#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %32 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i8>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %34 = extui %33#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %35 = constant %43#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %36 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %38 = trunci %37#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %39 = constant %43#1 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %40 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %43:3 = fork [3] %42 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %44 = constant %43#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %47 = shrui %37#1, %44 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %48 = andi %38, %39 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %49 = constant %46#0 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %50 = cmpi eq, %48, %49 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %51 = constant %46#1 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 0 : i16} : <>, <i16>
    %52 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -19456 : i16} : <>, <i16>
    %53 = select %50[%51, %52] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %54 = extui %53 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %55 = xori %47, %54 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %58 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i9>
    %59 = addi %34, %58 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %60 = cmpi eq, %57#1, %31 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %61:5 = fork [5] %60 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %61#2, %59 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %61#4, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %61#0, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %61#1, %33#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %61#3, %57#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %62 = extui %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %63 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 2 : i9} : <>, <i9>
    %64:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %65 = trunci %64#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %66 = constant %71#0 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %67:3 = fork [3] %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <>
    %72 = constant %71#1 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %75 = shrui %64#1, %72 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %76 = andi %65, %66 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %77 = constant %74#0 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %78 = cmpi eq, %76, %77 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %79 = constant %74#1 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 0 : i16} : <>, <i16>
    %80 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = -19456 : i16} : <>, <i16>
    %81 = select %78[%79, %80] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %82 = extui %81 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i16> to <i32>
    %83 = xori %75, %82 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %84 = addi %62, %63 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i9>
    %86 = trunci %85#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i9> to <i8>
    %87 = constant %67#0 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = -256 : i9} : <>, <i9>
    %88 = cmpi ult, %85#1, %87 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i9>
    %89:5 = fork [5] %88 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %89#0, %86 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %falseResult_17 {handshake.name = "sink8"} : <i8>
    %trueResult_18, %falseResult_19 = cond_br %89#2, %83 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink9"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %89#1, %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i16>
    sink %falseResult_21 {handshake.name = "sink10"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %89#3, %67#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %90 = constant %67#1 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -256 : i9} : <>, <i9>
    %trueResult_24, %falseResult_25 = cond_br %89#4, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i9>
    sink %trueResult_24 {handshake.name = "sink11"} : <i9>
    %91 = mux %index_27 [%28, %trueResult_6, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i2>, [<i9>, <i9>, <i9>] to <i9>
    %92 = extui %91 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i9> to <i32>
    %result_26, %index_27 = control_merge [%trueResult_0, %trueResult_8, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>, <>] to <>, <i2>
    sink %result_26 {handshake.name = "sink12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %92, %0#1 : <i32>, <>
  }
}

