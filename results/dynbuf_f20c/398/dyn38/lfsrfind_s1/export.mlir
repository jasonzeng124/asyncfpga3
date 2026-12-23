module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = mux %22#1 [%10, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %22#2 [%11, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %17 = mux %22#0 [%8, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i16>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i16>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %21 = extui %20#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = cmpi eq, %16#1, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %24:4 = fork [4] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %trueResult, %falseResult = cond_br %24#1, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i8>
    %27 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %28 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %trueResult_0, %falseResult_1 = cond_br %24#3, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %24#0, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %24#2, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %29:2 = fork [2] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %30 = extui %29#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %31:2 = fork [2] %falseResult {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %33 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %34:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %35 = trunci %34#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %36 = constant %39#1 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %39:3 = fork [3] %38 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %40 = constant %39#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %43 = shrui %34#1, %40 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %44 = andi %35, %36 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %45 = constant %42#0 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %46 = cmpi eq, %44, %45 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %47 = constant %42#1 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 0 : i16} : <>, <i16>
    %48 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -19456 : i16} : <>, <i16>
    %49 = select %46[%47, %48] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %51 = xori %43, %50 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %53 = addi %32, %33 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %54 = cmpi eq, %52#1, %30 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %55:5 = fork [5] %54 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %55#2, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %55#4, %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %55#0, %29#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %55#1, %31#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %55#3, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %56 = extui %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %57 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 2 : i9} : <>, <i9>
    %58:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %59 = trunci %58#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %60 = constant %65#0 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %61:3 = fork [3] %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <>
    %66 = constant %65#1 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %69 = shrui %58#1, %66 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %70 = andi %59, %60 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %71 = constant %68#0 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %72 = cmpi eq, %70, %71 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %73 = constant %68#1 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 0 : i16} : <>, <i16>
    %74 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = -19456 : i16} : <>, <i16>
    %75 = select %72[%73, %74] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %76 = extui %75 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i16> to <i32>
    %77 = xori %69, %76 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %78 = addi %56, %57 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %79:2 = fork [2] %78 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i9>
    %80 = trunci %79#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i9> to <i8>
    %81 = constant %61#0 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = -256 : i9} : <>, <i9>
    %82 = cmpi ult, %79#1, %81 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i9>
    %83:5 = fork [5] %82 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %83#0, %80 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %falseResult_17 {handshake.name = "sink8"} : <i8>
    %trueResult_18, %falseResult_19 = cond_br %83#2, %77 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink9"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %83#1, %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i16>
    sink %falseResult_21 {handshake.name = "sink10"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %83#3, %61#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %84 = constant %61#1 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -256 : i9} : <>, <i9>
    %trueResult_24, %falseResult_25 = cond_br %83#4, %84 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i9>
    sink %trueResult_24 {handshake.name = "sink11"} : <i9>
    %85 = mux %index_27 [%27, %trueResult_6, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i2>, [<i9>, <i9>, <i9>] to <i9>
    %86 = extui %85 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i9> to <i32>
    %result_26, %index_27 = control_merge [%trueResult_0, %trueResult_8, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>, <>] to <>, <i2>
    sink %result_26 {handshake.name = "sink12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %86, %0#1 : <i32>, <>
  }
}

