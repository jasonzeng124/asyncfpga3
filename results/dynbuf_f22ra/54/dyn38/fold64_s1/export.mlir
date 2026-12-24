module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %4 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -1 : i8} : <>, <i8>
    %5 = andi %3, %4 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer34"} : <i8>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer35"} : <i8>
    %8:2 = fork [2] %7 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %9 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = 0 : i8} : <>, <i8>
    %10 = cmpi ugt, %8#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer36"} : <i1>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer37"} : <i1>
    %13:5 = fork [5] %12 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %14 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %13#4, %14 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %15 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    %trueResult_0, %falseResult_1 = cond_br %13#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_1 {handshake.name = "sink1"} : <i64>
    %16 = constant %0#2 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_2, %falseResult_3 = cond_br %13#3, %16 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i57>
    %17 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer38"} : <i57>
    %18 = extui %17 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i57> to <i64>
    %19 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i57> to <i64>
    %trueResult_4, %falseResult_5 = cond_br %13#0, %8#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_5 {handshake.name = "sink2"} : <i8>
    %trueResult_6, %falseResult_7 = cond_br %13#2, %0#4 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %20 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i8>
    %21 = mux %43#0 [%15, %20] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %22 = extui %21 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %23 = constant %44 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i9} : <>, <i9>
    %24 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %25 = mux %43#2 [%trueResult_0, %24] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %28:5 = fork [5] %27 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %29 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i64>
    %31 = mux %43#3 [%19, %30] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %34:2 = fork [2] %33 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %35 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i8>
    %36 = mux %43#1 [%trueResult_4, %35] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i8>, <i8>] to <i8>
    %37:2 = fork [2] %36 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i8>
    %38 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i8>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i8>
    %40 = extui %39 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %41 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <>
    %result, %index = control_merge [%trueResult_6, %42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %43:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %44 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 11 : i64} : <>, <i64>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i64} : <>, <i64>
    %49 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %50 = constant %49 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 7 : i64} : <>, <i64>
    %51 = shli %34#1, %50 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %52 = xori %28#4, %51 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %53 = buffer %34#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %54 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %56 = addi %53, %55 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %59:3 = fork [3] %58 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %60 = buffer %28#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %61 = cmpi ult, %59#2, %60 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %62 = buffer %28#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %63 = shrui %62, %48 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %64 = addi %59#1, %63 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %65 = buffer %59#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %66 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %68 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %70 = select %67[%69, %65] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %71 = shrui %28#1, %46 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %72 = xori %28#0, %71 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %73 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i9>
    %74 = addi %73, %23 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i9>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i9>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i9>
    %77:2 = fork [2] %76 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i9>
    %78 = buffer %77#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i9>
    %79 = trunci %78 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i9> to <i8>
    %80 = cmpi ult, %77#1, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i9>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %82:5 = fork [5] %81 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %82#0, %79 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i8>
    sink %falseResult_9 {handshake.name = "sink3"} : <i8>
    %83 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %82#1, %84 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %82#2, %70 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %85 = buffer %37#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i8>
    %trueResult_14, %falseResult_15 = cond_br %82#4, %85 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %falseResult_15 {handshake.name = "sink5"} : <i8>
    %86 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_16, %falseResult_17 = cond_br %82#3, %86 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %87 = buffer %index_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %88 = mux %87 [%18, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i64>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i64>
    %91:2 = fork [2] %90 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i64>
    %result_18, %index_19 = control_merge [%falseResult_7, %falseResult_17]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_18 {handshake.name = "sink6"} : <>
    %92 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %93 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 32 : i64} : <>, <i64>
    %94 = shrui %91#1, %93 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %95 = xori %91#0, %94 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %96, %0#3 : <i32>, <>
  }
}

