module {
  handshake.func @prime(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i8>, !handshake.control<>) attributes {argNames = ["n", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.023255814 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [4 : ui32, 3 : ui32]}>, resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %3 = constant %4 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %4 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = andi %2, %3 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i1>
    %7 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %8 = cmpi eq, %6, %7 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i1>
    %9:2 = fork [2] %8 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %9#0, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %9#1, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %10:2 = fork [2] %falseResult {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11:2 = fork [2] %falseResult_1 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 9 : i32} : <>, <i32>
    %14 = cmpi ult, %10#1, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %15#2, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %16 = trunci %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i4>
    %17 = extui %16 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i4> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %15#1, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %18 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %15#0, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_6 {handshake.name = "sink1"} : <i1>
    %19 = extsi %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i1> to <i2>
    %20 = extui %19 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i2> to <i32>
    %21 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %22 = constant %21 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %23 = cmpi eq, %trueResult, %22 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %24 = buffer %falseResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %25:2 = fork [2] %24 {handshake.bb = 3 : ui32, handshake.name = "fork6"} : <i32>
    %26:3 = fork [3] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i32>
    %27 = muli %26#1, %26#2 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %28 = cmpi ugt, %27, %25#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %29:3 = fork [3] %28 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %29#2, %25#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %30 = buffer %falseResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <>
    %trueResult_10, %falseResult_11 = cond_br %29#1, %30 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %31 = buffer %26#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %29#0, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink4"} : <i32>
    %32 = mux %38#0 [%20, %falseResult_13] {handshake.bb = 4 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer2"} : <i32>
    %34:3 = fork [3] %33 {handshake.bb = 4 : ui32, handshake.name = "fork9"} : <i32>
    %35 = mux %38#1 [%falseResult_3, %falseResult_9] {handshake.bb = 4 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <i32>
    %37:3 = fork [3] %36 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i32>
    %result, %index = control_merge [%falseResult_5, %falseResult_11]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %38:2 = fork [2] %index {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i1>
    %39 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <>
    %40:2 = fork [2] %39 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <>
    %41 = constant %40#1 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %42 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %43 = constant %42 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %44 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %45 = constant %44 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %46 = divui %37#2, %34#2 {handshake.bb = 4 : ui32, handshake.name = "divui0"} : <i32>
    %47 = buffer %34#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <i32>
    %48 = muli %46, %47 {handshake.bb = 4 : ui32, handshake.name = "muli1"} : <i32>
    %49 = buffer %37#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i32>
    %50 = subi %49, %48 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i32>
    %51 = cmpi eq, %50, %45 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %52:4 = fork [4] %51 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i1>
    %53 = addi %34#0, %43 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %52#3, %41 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    sink %falseResult_15 {handshake.name = "sink5"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %52#2, %40#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %54 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %52#1, %54 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink6"} : <i32>
    %55 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %52#0, %55 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink7"} : <i32>
    %56 = mux %index_23 [%17, %trueResult_8] {handshake.bb = 5 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_22, %index_23 = control_merge [%trueResult_4, %trueResult_10]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %57 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %58 = constant %57 {handshake.bb = 5 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %59 = cmpi ugt, %56, %58 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i32>
    %60 = mux %index_25 [%23, %trueResult_14, %59] {handshake.bb = 6 : ui32, handshake.name = "mux3"} : <i2>, [<i1>, <i1>, <i1>] to <i1>
    %result_24, %index_25 = control_merge [%trueResult_0, %trueResult_16, %result_22]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_24 {handshake.name = "sink8"} : <>
    %61 = extui %60 {handshake.bb = 6 : ui32, handshake.name = "extui0"} : <i1> to <i8>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %61, %0#0 : <i8>, <>
  }
}

