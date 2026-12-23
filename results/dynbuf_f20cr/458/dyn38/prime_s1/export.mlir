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
    %8 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %9 = cmpi eq, %8, %7 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i1>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer1"} : <i1>
    %11:2 = fork [2] %10 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %11#0, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %11#1, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %12 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %14:2 = fork [2] %falseResult_1 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 9 : i32} : <>, <i32>
    %17 = cmpi ult, %13#1, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %19:3 = fork [3] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %19#2, %13#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %20 = trunci %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i4>
    %21 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i4> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %19#1, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %22 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %19#0, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_6 {handshake.name = "sink1"} : <i1>
    %23 = extsi %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i1> to <i2>
    %24 = extui %23 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i2> to <i32>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %27 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %28 = cmpi eq, %27, %26 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i1>
    %30 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 3 : ui32, handshake.name = "fork6"} : <i32>
    %32:3 = fork [3] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i32>
    %33 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %34 = muli %32#1, %32#2 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %35 = cmpi ugt, %34, %31#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i1>
    %37:3 = fork [3] %36 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %38 = buffer %31#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %37#2, %38 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %37#1, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %39 = buffer %32#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %37#0, %39 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink4"} : <i32>
    %40 = mux %46#0 [%24, %falseResult_13] {handshake.bb = 4 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i32>
    %42:3 = fork [3] %41 {handshake.bb = 4 : ui32, handshake.name = "fork9"} : <i32>
    %43 = mux %46#1 [%falseResult_3, %falseResult_9] {handshake.bb = 4 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i32>
    %45:3 = fork [3] %44 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%falseResult_5, %falseResult_11]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %46:2 = fork [2] %index {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i1>
    %47 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer16"} : <>
    %48:2 = fork [2] %47 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <>
    %49 = constant %48#1 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %50 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %51 = constant %50 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %52 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %53 = constant %52 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %54 = divui %45#2, %42#2 {handshake.bb = 4 : ui32, handshake.name = "divui0"} : <i32>
    %55 = buffer %42#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i32>
    %56 = muli %54, %55 {handshake.bb = 4 : ui32, handshake.name = "muli1"} : <i32>
    %57 = buffer %45#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <i32>
    %58 = subi %57, %56 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer17"} : <i32>
    %60 = cmpi eq, %59, %53 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer18"} : <i1>
    %62:4 = fork [4] %61 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i1>
    %63 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i32>
    %64 = addi %63, %51 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %62#3, %49 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    sink %falseResult_15 {handshake.name = "sink5"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %62#2, %48#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %65 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %62#1, %65 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink6"} : <i32>
    %66 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %62#0, %66 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink7"} : <i32>
    %67 = mux %index_23 [%21, %trueResult_8] {handshake.bb = 5 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_22, %index_23 = control_merge [%trueResult_4, %trueResult_10]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %68 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 5 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %70 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i32>
    %71 = cmpi ugt, %70, %69 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i1>
    %73 = mux %index_25 [%29, %trueResult_14, %72] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i2>, [<i1>, <i1>, <i1>] to <i1>
    %result_24, %index_25 = control_merge [%trueResult_0, %trueResult_16, %result_22]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_24 {handshake.name = "sink8"} : <>
    %74 = extui %73 {handshake.bb = 6 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %74, %0#0 : <i8>, <>
  }
}

