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
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer16"} : <i1>
    %10:5 = fork [5] %9 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %11 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %10#4, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %12 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    %trueResult_0, %falseResult_1 = cond_br %10#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_1 {handshake.name = "sink1"} : <i64>
    %13 = constant %0#2 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_2, %falseResult_3 = cond_br %10#3, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i57>
    %14 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer17"} : <i57>
    %15 = extui %14 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i57> to <i64>
    %16 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i57> to <i64>
    %trueResult_4, %falseResult_5 = cond_br %10#0, %6#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_5 {handshake.name = "sink2"} : <i8>
    %trueResult_6, %falseResult_7 = cond_br %10#2, %0#4 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %17 = mux %33#0 [%12, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %19 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i9} : <>, <i9>
    %20 = mux %33#2 [%trueResult_0, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %24 = mux %33#3 [%16, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %28 = mux %33#1 [%trueResult_4, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i8>, <i8>] to <i8>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i8>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i8>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i8>
    %32 = extui %31#0 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %result, %index = control_merge [%trueResult_6, %trueResult_16]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %33:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 11 : i64} : <>, <i64>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i64} : <>, <i64>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 7 : i64} : <>, <i64>
    %41 = shli %27#1, %40 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %42 = xori %23#4, %41 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %43 = addi %27#0, %42 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %46:3 = fork [3] %45 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %47 = buffer %23#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %48 = cmpi ult, %46#2, %47 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %49 = buffer %23#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %50 = shrui %49, %38 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %51 = addi %46#1, %50 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %52 = select %48[%51, %46#0] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %53 = shrui %23#1, %36 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %54 = xori %23#0, %53 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %55 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i9>
    %56 = addi %55, %19 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i9>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i9>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i9>
    %59:2 = fork [2] %58 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i9>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i9> to <i8>
    %61 = cmpi ult, %59#1, %32 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i9>
    %62:5 = fork [5] %61 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %62#0, %60 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i8>
    sink %falseResult_9 {handshake.name = "sink3"} : <i8>
    %63 = buffer %54, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %62#1, %63 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %62#2, %52 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_14, %falseResult_15 = cond_br %62#4, %31#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %falseResult_15 {handshake.name = "sink5"} : <i8>
    %64 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_16, %falseResult_17 = cond_br %62#3, %65 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %66 = buffer %index_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %67 = mux %66 [%15, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %68:2 = fork [2] %67 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i64>
    %result_18, %index_19 = control_merge [%falseResult_7, %falseResult_17]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_18 {handshake.name = "sink6"} : <>
    %69 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %70 = constant %69 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 32 : i64} : <>, <i64>
    %71 = shrui %68#1, %70 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %72 = xori %68#0, %71 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i64>
    %73 = trunci %72 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %73, %0#3 : <i32>, <>
  }
}

