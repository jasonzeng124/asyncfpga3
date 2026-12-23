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
    %26:6 = fork [6] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %26#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_10, %falseResult_11 = cond_br %26#1, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %26#2, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %trueResult_14, %falseResult_15 = cond_br %26#3, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %trueResult_16, %falseResult_17 = cond_br %26#4, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i64>
    %trueResult_18, %falseResult_19 = cond_br %26#5, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i64} : <>, <i64>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %30 = shrui %trueResult_16, %29#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i64>
    %31 = shrui %trueResult_14, %29#0 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %32:2 = fork [2] %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i64>
    %33:3 = fork [3] %falseResult_11 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %34:2 = fork [2] %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %35 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %36 = constant %35 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i64} : <>, <i64>
    %37:2 = fork [2] %36 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %38 = xori %34#1, %33#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %39 = shrui %38, %37#1 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %40 = andi %34#0, %33#1 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i64>
    %41 = addi %39, %40 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i64>
    %42 = shrui %falseResult_15, %37#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %43 = addi %42, %32#1 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %44 = mux %49#0 [%30, %41] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %45 = mux %49#1 [%31, %43] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %46 = mux %49#2 [%trueResult_8, %32#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %47 = mux %49#3 [%trueResult_10, %33#0] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %48 = mux %49#4 [%trueResult_12, %falseResult_13] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %result_20, %index_21 = control_merge [%trueResult_18, %falseResult_19]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %49:5 = fork [5] %index_21 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %50 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %51 = constant %50 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %52 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %53 = constant %52 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 0 : i64} : <>, <i64>
    %54 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i64>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i64>
    %56 = shrui %55, %51 {handshake.bb = 4 : ui32, handshake.name = "shrui4"} : <i64>
    %57:2 = fork [2] %56 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i64>
    %58 = cmpi eq, %57#1, %53 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i64>
    %59:6 = fork [6] %58 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %60 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer0"} : <i64>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer1"} : <i64>
    %trueResult_22, %falseResult_23 = cond_br %59#5, %61 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i64>
    %62 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer2"} : <i64>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <i64>
    %trueResult_24, %falseResult_25 = cond_br %59#4, %63 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i64>
    %64 = buffer %result_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_26, %falseResult_27 = cond_br %59#3, %65 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_28, %falseResult_29 = cond_br %59#2, %57#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    sink %trueResult_28 {handshake.name = "sink4"} : <i64>
    %66 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i64>
    %trueResult_30, %falseResult_31 = cond_br %59#1, %67 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i64>
    sink %trueResult_30 {handshake.name = "sink5"} : <i64>
    %68 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i64>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %59#0, %69 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i64>
    sink %trueResult_32 {handshake.name = "sink6"} : <i64>
    %70 = mux %74#0 [%7, %trueResult_22] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %71:2 = fork [2] %70 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <i64>
    %72 = mux %74#1 [%10, %trueResult_24] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %73:2 = fork [2] %72 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i64>
    %result_34, %index_35 = control_merge [%trueResult_2, %trueResult_26]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %74:2 = fork [2] %index_35 {handshake.bb = 5 : ui32, handshake.name = "fork17"} : <i1>
    sink %result_34 {handshake.name = "sink7"} : <>
    %75 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %76 = constant %75 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 32 : i64} : <>, <i64>
    %77 = xori %71#1, %73#1 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i64>
    %78 = shrui %77, %76 {handshake.bb = 5 : ui32, handshake.name = "shrui5"} : <i64>
    %79 = xori %73#0, %78 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i64>
    %80 = xori %79, %71#0 {handshake.bb = 5 : ui32, handshake.name = "xori3"} : <i64>
    %81 = trunci %80 {handshake.bb = 5 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %81, %0#2 : <i32>, <>
  }
}

