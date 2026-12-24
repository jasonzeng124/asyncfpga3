module {
  handshake.func @prime(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i8>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.021739129999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [4 : ui32, 3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %3 = constant %4 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %4 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = andi %2, %3 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i1>
    %7 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %8 = cmpi eq, %6, %7 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i1>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %10:2 = fork [2] %9 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %10#0, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %10#1, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %11 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13:2 = fork [2] %falseResult_1 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 9 : i32} : <>, <i32>
    %16 = cmpi ult, %12#1, %15 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %18:3 = fork [3] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %18#2, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %19 = trunci %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i4>
    %20 = extui %19 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i4> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %18#1, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %21 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %18#0, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_6 {handshake.name = "sink1"} : <i1>
    %22 = extsi %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i1> to <i2>
    %23 = extui %22 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i2> to <i32>
    %24 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %25 = constant %24 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %26 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %27 = cmpi eq, %26, %25 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i1>
    %29 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 3 : ui32, handshake.name = "fork6"} : <i32>
    %31:3 = fork [3] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i32>
    %32 = muli %31#1, %31#2 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %33 = cmpi ugt, %32, %30#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i1>
    %35:3 = fork [3] %34 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %36 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %35#2, %36 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %37 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_10, %falseResult_11 = cond_br %35#1, %37 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %38 = buffer %31#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %35#0, %38 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink4"} : <i32>
    %39 = mux %45#0 [%23, %falseResult_13] {handshake.bb = 4 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i32>
    %41:3 = fork [3] %40 {handshake.bb = 4 : ui32, handshake.name = "fork9"} : <i32>
    %42 = mux %45#1 [%falseResult_3, %falseResult_9] {handshake.bb = 4 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i32>
    %44:3 = fork [3] %43 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%falseResult_5, %falseResult_11]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %45:2 = fork [2] %index {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i1>
    %46 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <>
    %47:2 = fork [2] %46 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <>
    %48 = constant %47#1 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %49 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %50 = constant %49 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %51 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %52 = constant %51 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %53 = divui %44#2, %41#2 {handshake.bb = 4 : ui32, handshake.name = "divui0"} : <i32>
    %54 = buffer %41#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i32>
    %55 = muli %53, %54 {handshake.bb = 4 : ui32, handshake.name = "muli1"} : <i32>
    %56 = buffer %44#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i32>
    %57 = subi %56, %55 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i32>
    %59 = cmpi eq, %58, %52 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i1>
    %61:4 = fork [4] %60 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i1>
    %62 = buffer %41#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i32>
    %63 = addi %62, %50 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %61#3, %48 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    sink %falseResult_15 {handshake.name = "sink5"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %61#2, %47#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %64 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %61#1, %64 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink6"} : <i32>
    %65 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %61#0, %65 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink7"} : <i32>
    %66 = mux %index_23 [%20, %trueResult_8] {handshake.bb = 5 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_22, %index_23 = control_merge [%trueResult_4, %trueResult_10]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %67 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %68 = constant %67 {handshake.bb = 5 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %69 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i32>
    %70 = cmpi ugt, %69, %68 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i1>
    %72 = mux %index_25 [%28, %trueResult_14, %71] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i2>, [<i1>, <i1>, <i1>] to <i1>
    %result_24, %index_25 = control_merge [%trueResult_0, %trueResult_16, %result_22]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_24 {handshake.name = "sink8"} : <>
    %73 = extui %72 {handshake.bb = 6 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %73, %0#0 : <i8>, <>
  }
}

