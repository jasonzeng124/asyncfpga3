module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 6 : ui32, 1 : ui32], "1" = [2 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "2" = [2 : ui32, 3 : ui32, 4 : ui32, 6 : ui32, 1 : ui32], "3" = [3 : ui32]}>, resNames = ["out0", "end"]} {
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
    %trueResult_8, %falseResult_9 = cond_br %22#2, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %26:2 = fork [2] %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %27 = trunci %26#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %28 = constant %30#1 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = -1 : i2} : <>, <i2>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %31 = andi %27, %28 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %32 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i2} : <>, <i2>
    %33 = cmpi eq, %31, %32 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %34:3 = fork [3] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %34#0, %26#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %34#1, %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %34#2, %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %35 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %36 = mux %40#0 [%trueResult_10, %35] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %38 = mux %40#1 [%trueResult_12, %37] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <>
    %result_16, %index_17 = control_merge [%trueResult_14, %39]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %40:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i1>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %46 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %47 = shrsi %46, %45#1 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %49 = trunci %48#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %50 = constant %42#1 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = -1 : i2} : <>, <i2>
    %51 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %52 = addi %51, %45#0 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %53 = andi %49, %50 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %54 = constant %42#0 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %55 = cmpi eq, %53, %54 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %56:3 = fork [3] %55 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %56#0, %48#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %56#1, %52 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %56#2, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %57 = mux %59#0 [%falseResult_13, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = mux %59#1 [%falseResult_11, %falseResult_19] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_15, %falseResult_23]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %59:2 = fork [2] %index_25 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %60 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %61 = constant %60 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %62 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i32>
    %63 = addi %62, %61 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i32>
    %64 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i32>
    %65 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %66 = constant %65 {handshake.bb = 5 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %67 = shrsi %trueResult_4, %66 {handshake.bb = 5 : ui32, handshake.name = "shrsi1"} : <i32>
    %68 = mux %72#0 [%64, %trueResult_6] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = mux %72#1 [%63, %67] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer13"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 6 : ui32, handshake.name = "fork15"} : <i32>
    %result_26, %index_27 = control_merge [%result_24, %trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %72:2 = fork [2] %index_27 {handshake.bb = 6 : ui32, handshake.name = "fork16"} : <i1>
    %73 = source {handshake.bb = 6 : ui32, handshake.name = "source8"} : <>
    %74 = constant %73 {handshake.bb = 6 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %75:2 = fork [2] %74 {handshake.bb = 6 : ui32, handshake.name = "fork17"} : <i32>
    %76 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer12"} : <i32>
    %77 = addi %76, %75#1 {handshake.bb = 6 : ui32, handshake.name = "addi2"} : <i32>
    %78 = cmpi sgt, %71#1, %75#0 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 6 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %79#2, %71#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink3"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %79#1, %77 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %79#0, %result_26 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %80 = mux %index_35 [%7, %falseResult_31] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%falseResult_3, %falseResult_33]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_34 {handshake.name = "sink4"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %80, %0#1 : <i32>, <>
  }
}

