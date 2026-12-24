module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %7 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %9 = mux %16#0 [%trueResult, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = trunci %12#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %14 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %15 = mux %16#1 [%8, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = andi %13, %14 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %20 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %21 = cmpi eq, %19, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %23 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %25 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %27:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %28 = trunci %27#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %29 = constant %31#1 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = -1 : i2} : <>, <i2>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %32 = andi %28, %29 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %33 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i2} : <>, <i2>
    %34 = cmpi eq, %32, %33 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %35:3 = fork [3] %34 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %35#0, %27#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %35#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %35#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %36 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %38 = mux %44#0 [%trueResult_10, %37] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %41 = mux %44#1 [%trueResult_12, %40] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <>
    %result_16, %index_17 = control_merge [%trueResult_14, %43]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %44:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i1>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %50 = shrsi %38, %49#1 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %52 = trunci %51#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %53 = constant %46#1 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = -1 : i2} : <>, <i2>
    %54 = addi %41, %49#0 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %55 = andi %52, %53 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %56 = constant %46#0 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %57 = cmpi eq, %55, %56 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %58:3 = fork [3] %57 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %58#0, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %58#1, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %58#2, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %59 = mux %61#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = mux %61#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %61:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %62 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %63 = constant %62 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %64 = addi %60, %63 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i32>
    %65 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %66 = constant %65 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %67 = shrsi %trueResult_4, %66 {handshake.bb = 5 : ui32, handshake.name = "shrsi1"} : <i32>
    %68 = mux %71#0 [%59, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = mux %71#1 [%64, %67] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %70:2 = fork [2] %69 {handshake.bb = 6 : ui32, handshake.name = "fork15"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %71:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork16"} : <i1>
    %72 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %73 = constant %72 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %74:2 = fork [2] %73 {handshake.bb = 6 : ui32, handshake.name = "fork17"} : <i32>
    %75 = addi %68, %74#1 {handshake.bb = 6 : ui32, handshake.name = "addi2"} : <i32>
    %76 = cmpi sgt, %70#1, %74#0 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %77:3 = fork [3] %76 {handshake.bb = 6 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %77#2, %70#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %77#1, %75 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %77#0, %result_26 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %78 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %78, %0#1 : <i32>, <>
  }
}

