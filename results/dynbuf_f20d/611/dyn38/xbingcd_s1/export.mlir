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
    %12 = mux %21#0 [%11#1, %falseResult_29] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = mux %21#1 [%9, %falseResult_25] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = mux %21#2 [%6, %falseResult_23] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %18 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %19 = mux %21#3 [%11#0, %falseResult_31] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %20 = mux %21#4 [%falseResult_7, %falseResult_33] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_27]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %24 = andi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %25 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %26 = cmpi eq, %24, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %28 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %27#0, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %29 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %27#1, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %30 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %27#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %31 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %27#3, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %trueResult_16, %falseResult_17 = cond_br %27#4, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %trueResult_18, %falseResult_19 = cond_br %27#5, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i64} : <>, <i64>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %35 = shrui %trueResult_16, %34#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i64>
    %36 = shrui %trueResult_14, %34#0 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %37:2 = fork [2] %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i64>
    %38:3 = fork [3] %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %39:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i64} : <>, <i64>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %43 = xori %39#1, %38#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %44 = shrui %43, %42#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %45 = andi %39#0, %38#1 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i64>
    %46 = addi %44, %45 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %47 = shrui %falseResult_15, %42#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %48 = addi %47, %37#1 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %49 = mux %54#0 [%35, %46] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %50 = mux %54#1 [%36, %48] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %51 = mux %54#2 [%trueResult_8, %37#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %52 = mux %54#3 [%trueResult_10, %38#0] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %53 = mux %54#4 [%trueResult_12, %falseResult_13] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %result_20, %index_21 = control_merge [%trueResult_18, %falseResult_19]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %54:5 = fork [5] %index_21 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %55 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %56 = constant %55 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %57 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %58 = constant %57 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 0 : i64} : <>, <i64>
    %59 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i64>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i64>
    %61 = shrui %60, %56 {handshake.bb = 4 : ui32, handshake.name = "shrui4"} : <i64>
    %62:2 = fork [2] %61 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %63 = cmpi eq, %62#1, %58 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i64>
    %64:6 = fork [6] %63 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %65 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i64>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i64>
    %trueResult_22, %falseResult_23 = cond_br %64#5, %66 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i64>
    %67 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i64>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i64>
    %trueResult_24, %falseResult_25 = cond_br %64#4, %68 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %69 = buffer %result_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_26, %falseResult_27 = cond_br %64#3, %69 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_28, %falseResult_29 = cond_br %64#2, %62#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    sink %trueResult_28 {handshake.name = "sink4"} : <i64>
    %70 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i64>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i64>
    %trueResult_30, %falseResult_31 = cond_br %64#1, %71 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink5"} : <i64>
    %72 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i64>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %64#0, %73 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i64>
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

