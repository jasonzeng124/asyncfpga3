module {
  handshake.func @xbingcd(%arg0: !handshake.channel<i64>, %arg1: !handshake.channel<i64>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32, 4 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 1 : ui32]}>, resNames = ["out0", "end"]} {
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
    %12 = mux %20#0 [%11#1, %falseResult_29] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = mux %20#1 [%9, %falseResult_25] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = mux %20#2 [%6, %falseResult_23] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %16 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i1>
    %17 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %18 = mux %20#3 [%11#0, %falseResult_31] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %19 = mux %20#4 [%falseResult_7, %falseResult_33] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_27]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = andi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %24 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %25 = cmpi eq, %23, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %28:6 = fork [6] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %29 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %28#0, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %31 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %28#1, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %33 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %trueResult_12, %falseResult_13 = cond_br %28#2, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %35 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %trueResult_14, %falseResult_15 = cond_br %28#3, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %37 = buffer %15#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %28#4, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %39 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_18, %falseResult_19 = cond_br %28#5, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i64} : <>, <i64>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %44 = shrui %trueResult_16, %43#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i64>
    %45 = shrui %trueResult_14, %43#0 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %46:2 = fork [2] %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i64>
    %47:3 = fork [3] %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %48:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i64} : <>, <i64>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %52 = xori %48#1, %47#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %53 = shrui %52, %51#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %54 = andi %48#0, %47#1 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i64>
    %55 = addi %53, %54 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %56 = shrui %falseResult_15, %51#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %57 = addi %56, %46#1 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %58 = mux %63#0 [%44, %55] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %59 = mux %63#1 [%45, %57] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %60 = mux %63#2 [%trueResult_8, %46#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %61 = mux %63#3 [%trueResult_10, %47#0] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %62 = mux %63#4 [%trueResult_12, %falseResult_13] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %result_20, %index_21 = control_merge [%trueResult_18, %falseResult_19]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %63:5 = fork [5] %index_21 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %64 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %65 = constant %64 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %66 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %67 = constant %66 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 0 : i64} : <>, <i64>
    %68 = shrui %62, %65 {handshake.bb = 4 : ui32, handshake.name = "shrui4"} : <i64>
    %69:2 = fork [2] %68 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %70 = cmpi eq, %69#1, %67 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i64>
    %71:6 = fork [6] %70 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %71#5, %58 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i64>
    %trueResult_24, %falseResult_25 = cond_br %71#4, %59 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %trueResult_26, %falseResult_27 = cond_br %71#3, %result_20 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_28, %falseResult_29 = cond_br %71#2, %69#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    sink %trueResult_28 {handshake.name = "sink4"} : <i64>
    %trueResult_30, %falseResult_31 = cond_br %71#1, %60 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink5"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %71#0, %61 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i64>
    sink %trueResult_32 {handshake.name = "sink6"} : <i64>
    %72 = mux %76#0 [%7, %trueResult_22] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %73:2 = fork [2] %72 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <i64>
    %74 = mux %76#1 [%10, %trueResult_24] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %75:2 = fork [2] %74 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i64>
    %result_34, %index_35 = control_merge [%trueResult_2, %trueResult_26]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %76:2 = fork [2] %index_35 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    sink %result_34 {handshake.name = "sink7"} : <>
    %77 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %78 = constant %77 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 32 : i64} : <>, <i64>
    %79 = xori %73#1, %75#1 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i64>
    %80 = shrui %79, %78 {handshake.bb = 5 : ui32, handshake.name = "shrui5"} : <i64>
    %81 = xori %75#0, %80 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i64>
    %82 = xori %81, %73#0 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i64>
    %83 = trunci %82 {handshake.bb = 5 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %83, %0#2 : <i32>, <>
  }
}

