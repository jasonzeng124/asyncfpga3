module {
  handshake.func @test_memory_12(%arg0: memref<4xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:10 = fork [10] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<4xi32>] %arg1 (%1, %addressResult, %dataResult, %addressResult_0, %dataResult_1, %addressResult_2, %dataResult_3, %17, %addressResult_4, %dataResult_5) %falseResult_7 {connectedBlocks = [0 : i32, 1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "10": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "11": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "9": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %1 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = 3 : i32} : <>, <i32>
    %2 = constant %0#9 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = constant %0#8 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %4 = constant %0#7 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant14", value = 0 : i2} : <>, <i2>
    %addressResult, %dataResult = store[%5] %2 {handshake.bb = 0 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i2>, <i32>, <i2>, <i32>
    %6 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant15", value = 1 : i2} : <>, <i2>
    %addressResult_0, %dataResult_1 = store[%6] %3 {handshake.bb = 0 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i2>, <i32>, <i2>, <i32>
    %7 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant16", value = -2 : i2} : <>, <i2>
    %addressResult_2, %dataResult_3 = store[%7] %4 {handshake.bb = 0 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %8 = constant %0#2 {handshake.bb = 0 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %9 = extui %8 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i2>
    %10 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i2>
    %11 = mux %index [%9, %10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i2>, <i2>] to <i2>
    %12 = extui %11 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i2> to <i3>
    %13 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 2 : i3} : <>, <i3>
    %14 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %result, %index = control_merge [%0#6, %15]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:4 = fork [4] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %17 = constant %16#1 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %19 = constant %16#3 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %addressResult_4, %dataResult_5 = store[%21] %19 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %22 = addi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i3>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i3>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i3>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i3>
    %26 = trunci %25#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i3> to <i2>
    %27 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -4 : i3} : <>, <i3>
    %28 = cmpi ult, %25#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i3>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %29#0, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i2>
    sink %falseResult {handshake.name = "sink0"} : <i2>
    %30 = buffer %16#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <>
    %trueResult_6, %falseResult_7 = cond_br %29#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#5 : <>, <>
  }
}

