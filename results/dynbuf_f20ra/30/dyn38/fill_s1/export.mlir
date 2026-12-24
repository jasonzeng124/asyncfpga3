module {
  handshake.func @fill(%arg0: memref<32xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "x", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "a_end", "end"]} {
    %0:5 = fork [5] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %memEnd = mem_controller[%arg0 : memref<32xi32>] %arg3 (%31, %addressResult, %dataResult) %result_20 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> ()
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:5 = fork [5] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %8:2 = fork [2] %7 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %9 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %10 = extsi %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i2>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i5>
    %trueResult_2, %falseResult_3 = cond_br %4#4, %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %4#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %12 = mux %29#1 [%8#0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %16 = mux %29#0 [%11, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i5>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i5>
    %20 = mux %29#2 [%trueResult_2, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %24 = mux %29#3 [%8#1, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = mux %29#4 [%trueResult_4, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_18]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %29:5 = fork [5] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %30:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %31 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 5 : i32} : <>, <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %39 = constant %38 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %40 = shli %23#1, %37 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %41 = xori %23#0, %40 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %42 = addi %41, %15#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %addressResult, %dataResult = store[%19#1] %44#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i5>, <i32>, <i5>, <i32>
    %45 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 7 : i5} : <>, <i5>
    %46 = addi %19#0, %45 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i5>
    %47 = constant %34 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = -1 : i5} : <>, <i5>
    %48 = andi %46, %47 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i5>
    %49 = shrsi %44#2, %39 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %50 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i32>
    %52 = addi %51, %49 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %53 = addi %15#0, %33 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %56 = cmpi slt, %55#1, %28#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %57:6 = fork [6] %56 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %57#5, %55#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %57#0, %48 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_11 {handshake.name = "sink4"} : <i5>
    %trueResult_12, %falseResult_13 = cond_br %57#4, %44#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink5"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %57#3, %52 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %57#2, %28#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink6"} : <i32>
    %58 = buffer %30#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %trueResult_18, %falseResult_19 = cond_br %57#1, %58 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %59 = mux %index_21 [%6, %falseResult_15] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%falseResult_7, %falseResult_19]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %59, %memEnd, %0#2 : <i32>, <>, <>
  }
}

