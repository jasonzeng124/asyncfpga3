module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %4 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -1 : i8} : <>, <i8>
    %5 = andi %3, %4 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %6:2 = fork [2] %5 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %7 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = 0 : i8} : <>, <i8>
    %8 = cmpi ugt, %6#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %9:5 = fork [5] %8 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %10 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %9#4, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %11 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    %trueResult_0, %falseResult_1 = cond_br %9#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_1 {handshake.name = "sink1"} : <i64>
    %12 = constant %0#2 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_2, %falseResult_3 = cond_br %9#3, %12 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i57>
    %13 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i57> to <i64>
    %14 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i57> to <i64>
    %trueResult_4, %falseResult_5 = cond_br %9#0, %6#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_5 {handshake.name = "sink2"} : <i8>
    %trueResult_6, %falseResult_7 = cond_br %9#2, %0#4 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %15 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i8>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i8>
    %17 = mux %35#0 [%11, %16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %19 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i9} : <>, <i9>
    %20 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %22 = mux %35#2 [%trueResult_0, %21] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %24 = buffer %trueResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %26 = mux %35#3 [%14, %25] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %28 = buffer %trueResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i8>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i8>
    %30 = mux %35#1 [%trueResult_4, %29] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i8>, <i8>] to <i8>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i8>
    %32 = extui %31#0 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %33 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %result, %index = control_merge [%trueResult_6, %34]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %35:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 11 : i64} : <>, <i64>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i64} : <>, <i64>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 7 : i64} : <>, <i64>
    %43 = shli %27#1, %42 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %44 = xori %23#4, %43 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %45 = addi %27#0, %44 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %46:3 = fork [3] %45 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %47 = cmpi ult, %46#2, %23#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %48 = shrui %23#2, %40 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %49 = addi %46#1, %48 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %50 = select %47[%49, %46#0] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %51 = shrui %23#1, %38 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %52 = xori %23#0, %51 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %53 = addi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i9>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i9>
    %55 = trunci %54#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i9> to <i8>
    %56 = cmpi ult, %54#1, %32 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i9>
    %57:5 = fork [5] %56 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %57#0, %55 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i8>
    sink %falseResult_9 {handshake.name = "sink3"} : <i8>
    %trueResult_10, %falseResult_11 = cond_br %57#1, %52 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %57#2, %50 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_14, %falseResult_15 = cond_br %57#4, %31#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %falseResult_15 {handshake.name = "sink5"} : <i8>
    %trueResult_16, %falseResult_17 = cond_br %57#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %58 = mux %index_19 [%13, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i64>
    %result_18, %index_19 = control_merge [%falseResult_7, %falseResult_17]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_18 {handshake.name = "sink6"} : <>
    %60 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %61 = constant %60 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 32 : i64} : <>, <i64>
    %62 = shrui %59#1, %61 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %63 = xori %59#0, %62 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i64>
    %64 = trunci %63 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %64, %0#3 : <i32>, <>
  }
}

