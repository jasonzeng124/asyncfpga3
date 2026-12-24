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
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer13"} : <i1>
    %10:5 = fork [5] %9 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %11 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %10#4, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %12 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    %trueResult_0, %falseResult_1 = cond_br %10#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_1 {handshake.name = "sink1"} : <i64>
    %13 = constant %0#2 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_2, %falseResult_3 = cond_br %10#3, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i57>
    %14 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i57> to <i64>
    %15 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i57> to <i64>
    %trueResult_4, %falseResult_5 = cond_br %10#0, %6#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    sink %falseResult_5 {handshake.name = "sink2"} : <i8>
    %trueResult_6, %falseResult_7 = cond_br %10#2, %0#4 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %16 = mux %32#0 [%12, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %17 = extui %16 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i8> to <i9>
    %18 = constant %33 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i9} : <>, <i9>
    %19 = mux %32#2 [%trueResult_0, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %22:5 = fork [5] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %23 = mux %32#3 [%15, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %27 = mux %32#1 [%trueResult_4, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i8>, <i8>] to <i8>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i8>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i8>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i8>
    %31 = extui %30#0 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %result, %index = control_merge [%trueResult_6, %trueResult_16]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %32:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %35 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 11 : i64} : <>, <i64>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i64} : <>, <i64>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 7 : i64} : <>, <i64>
    %40 = shli %26#1, %39 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %41 = xori %22#4, %40 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i64>
    %42 = addi %26#0, %41 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %44 = cmpi ult, %43#2, %22#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %45 = shrui %22#2, %37 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %46 = addi %43#1, %45 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %47 = select %44[%46, %43#0] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %48 = shrui %22#1, %35 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i64>
    %49 = xori %22#0, %48 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %50 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i9>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i9>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i9>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i9>
    %54 = trunci %53#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i9> to <i8>
    %55 = cmpi ult, %53#1, %31 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i9>
    %56:5 = fork [5] %55 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %56#0, %54 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i8>
    sink %falseResult_9 {handshake.name = "sink3"} : <i8>
    %57 = buffer %49, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %56#1, %57 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    sink %falseResult_11 {handshake.name = "sink4"} : <i64>
    %58 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %56#2, %59 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_14, %falseResult_15 = cond_br %56#4, %30#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %falseResult_15 {handshake.name = "sink5"} : <i8>
    %60 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_16, %falseResult_17 = cond_br %56#3, %61 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %62 = mux %index_19 [%14, %falseResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i64>
    %64:2 = fork [2] %63 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i64>
    %result_18, %index_19 = control_merge [%falseResult_7, %falseResult_17]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_18 {handshake.name = "sink6"} : <>
    %65 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %66 = constant %65 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 32 : i64} : <>, <i64>
    %67 = shrui %64#1, %66 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %68 = xori %64#0, %67 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i64>
    %69 = trunci %68 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %69, %0#3 : <i32>, <>
  }
}

