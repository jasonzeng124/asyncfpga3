module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 4 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4:5 = fork [5] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %9 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %10 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %4#4, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %4#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %11:2 = fork [2] %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i64>
    sink %trueResult_4 {handshake.name = "sink0"} : <i64>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %12 = mux %22#0 [%11#1, %falseResult_29] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = mux %22#1 [%9, %falseResult_25] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = mux %22#2 [%6, %falseResult_23] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %18 = trunci %17#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %19 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %20 = mux %22#3 [%11#0, %falseResult_31] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %21 = mux %22#4 [%falseResult_7, %falseResult_33] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_27]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %25 = andi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %26 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %27 = cmpi eq, %25, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %28:6 = fork [6] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %29 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %28#0, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %31 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %28#1, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %33 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %28#2, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %35 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %28#3, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %trueResult_16, %falseResult_17 = cond_br %28#4, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %37 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_18, %falseResult_19 = cond_br %28#5, %37 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i64} : <>, <i64>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %41 = shrui %trueResult_16, %40#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i64>
    %42 = shrui %trueResult_14, %40#0 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %43:2 = fork [2] %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i64>
    %44:3 = fork [3] %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %45:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i64} : <>, <i64>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %49 = xori %45#1, %44#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %50 = shrui %49, %48#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %51 = andi %45#0, %44#1 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i64>
    %52 = addi %50, %51 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %53 = shrui %falseResult_15, %48#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %54 = addi %53, %43#1 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %55 = mux %60#0 [%41, %52] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %56 = mux %60#1 [%42, %54] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %57 = mux %60#2 [%trueResult_8, %43#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %58 = mux %60#3 [%trueResult_10, %44#0] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %59 = mux %60#4 [%trueResult_12, %falseResult_13] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %result_20, %index_21 = control_merge [%trueResult_18, %falseResult_19]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %60:5 = fork [5] %index_21 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %61 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %62 = constant %61 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %63 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 0 : i64} : <>, <i64>
    %65 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i64>
    %66 = shrui %65, %62 {handshake.bb = 4 : ui32, handshake.name = "shrui4"} : <i64>
    %67:2 = fork [2] %66 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %68 = cmpi eq, %67#1, %64 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i64>
    %69:6 = fork [6] %68 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %70 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i64>
    %trueResult_22, %falseResult_23 = cond_br %69#5, %70 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i64>
    %71 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i64>
    %trueResult_24, %falseResult_25 = cond_br %69#4, %71 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_26, %falseResult_27 = cond_br %69#3, %result_20 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_28, %falseResult_29 = cond_br %69#2, %67#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    sink %trueResult_28 {handshake.name = "sink4"} : <i64>
    %72 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i64>
    %trueResult_30, %falseResult_31 = cond_br %69#1, %72 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink5"} : <i64>
    %73 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %69#0, %73 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i64>
    sink %trueResult_32 {handshake.name = "sink6"} : <i64>
    %74 = mux %78#0 [%7, %trueResult_22] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %75:2 = fork [2] %74 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <i64>
    %76 = mux %78#1 [%10, %trueResult_24] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %77:2 = fork [2] %76 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i64>
    %result_34, %index_35 = control_merge [%trueResult_2, %trueResult_26]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %78:2 = fork [2] %index_35 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    sink %result_34 {handshake.name = "sink7"} : <>
    %79 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %80 = constant %79 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 32 : i64} : <>, <i64>
    %81 = xori %75#1, %77#1 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i64>
    %82 = shrui %81, %80 {handshake.bb = 5 : ui32, handshake.name = "shrui5"} : <i64>
    %83 = xori %77#0, %82 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i64>
    %84 = xori %83, %75#0 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i64>
    %85 = trunci %84 {handshake.bb = 5 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %85, %0#2 : <i32>, <>
  }
}

