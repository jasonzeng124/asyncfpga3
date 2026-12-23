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
    %12 = mux %18#1 [%10, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %13 = mux %18#2 [%11, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %15 = mux %18#0 [%8, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i16>
    %17 = extui %16#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %19 = cmpi eq, %14#1, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult, %falseResult = cond_br %20#1, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i8>
    %21 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %trueResult_0, %falseResult_1 = cond_br %20#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %20#0, %16#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i16>
    sink %trueResult_2 {handshake.name = "sink0"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %20#2, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink1"} : <i32>
    %22 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i16>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i16>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i16>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %26 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i8>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i8>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i8> to <i9>
    %30 = constant %40#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i9} : <>, <i9>
    %31 = buffer %falseResult_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %34 = trunci %33#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %35 = constant %40#1 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %36 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %40:3 = fork [3] %39 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %41 = constant %40#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <>
    %44 = shrui %33#1, %41 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %45 = andi %34, %35 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %46 = constant %43#0 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %47 = cmpi eq, %45, %46 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i1>
    %48 = constant %43#1 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 0 : i16} : <>, <i16>
    %49 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -19456 : i16} : <>, <i16>
    %50 = select %47[%48, %49] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %51 = extui %50 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i16> to <i32>
    %52 = xori %44, %51 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %54 = addi %29, %30 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %55 = cmpi eq, %53#1, %25 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %56:5 = fork [5] %55 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %56#2, %54 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i9>
    sink %falseResult_7 {handshake.name = "sink3"} : <i9>
    %trueResult_8, %falseResult_9 = cond_br %56#4, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %56#0, %24#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i16>
    sink %trueResult_10 {handshake.name = "sink4"} : <i16>
    %trueResult_12, %falseResult_13 = cond_br %56#1, %28#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %trueResult_12 {handshake.name = "sink5"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %56#3, %53#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink6"} : <i32>
    %57 = extui %falseResult_13 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i8> to <i9>
    %58 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 2 : i9} : <>, <i9>
    %59:2 = fork [2] %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %60 = trunci %59#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %61 = constant %66#0 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %62:3 = fork [3] %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <>
    %67 = constant %66#1 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <>
    %70 = shrui %59#1, %67 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %71 = andi %60, %61 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %72 = constant %69#0 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %73 = cmpi eq, %71, %72 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i1>
    %74 = constant %69#1 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 0 : i16} : <>, <i16>
    %75 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = -19456 : i16} : <>, <i16>
    %76 = select %73[%74, %75] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %77 = extui %76 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i16> to <i32>
    %78 = xori %70, %77 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %79 = addi %57, %58 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i9>
    %80:2 = fork [2] %79 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i9>
    %81 = trunci %80#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i9> to <i8>
    %82 = constant %62#0 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = -256 : i9} : <>, <i9>
    %83 = cmpi ult, %80#1, %82 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i9>
    %84:5 = fork [5] %83 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %84#0, %81 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    sink %falseResult_17 {handshake.name = "sink8"} : <i8>
    %trueResult_18, %falseResult_19 = cond_br %84#2, %78 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink9"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %84#1, %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i16>
    sink %falseResult_21 {handshake.name = "sink10"} : <i16>
    %trueResult_22, %falseResult_23 = cond_br %84#3, %62#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %85 = constant %62#1 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = -256 : i9} : <>, <i9>
    %trueResult_24, %falseResult_25 = cond_br %84#4, %85 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i9>
    sink %trueResult_24 {handshake.name = "sink11"} : <i9>
    %86 = mux %index_27 [%21, %trueResult_6, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i2>, [<i9>, <i9>, <i9>] to <i9>
    %87 = extui %86 {handshake.bb = 4 : ui32, handshake.name = "extui9"} : <i9> to <i32>
    %result_26, %index_27 = control_merge [%trueResult_0, %trueResult_8, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>, <>] to <>, <i2>
    sink %result_26 {handshake.name = "sink12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %87, %0#1 : <i32>, <>
  }
}

