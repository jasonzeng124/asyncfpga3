module {
  handshake.func @test_memory_18(%arg0: memref<4xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "y", "x_start", "y_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["x_end", "y_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%addressResult_2) %31#1 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i2>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg0 : memref<4xi32>] %arg2 (%15, %addressResult, %addressResult_4, %addressResult_6, %dataResult_7) %31#0 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i2>, !handshake.channel<i2>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i2>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i2>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i2>
    %5 = mux %index [%2, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i2>, <i2>] to <i2>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i2>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i2>
    %8:4 = fork [4] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i2>
    %9 = extui %8#3 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i3>
    %10 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i3} : <>, <i3>
    %11 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %result, %index = control_merge [%0#2, %12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %15 = constant %14#1 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %addressResult, %dataResult = load[%8#2] %outputs_0#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i2>, <i32>, <i2>, <i32>
    %addressResult_2, %dataResult_3 = load[%8#1] %outputs {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i2>, <i32>, <i2>, <i32>
    %18 = muli %dataResult, %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %19 = buffer %14#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %20 = buffer %19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 0 : i2} : <>, <i2>
    %addressResult_4, %dataResult_5 = load[%21] %outputs_0#1 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i2>, <i32>, <i2>, <i32>
    %22 = addi %18, %dataResult_5 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %23 = buffer %8#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i2>
    %24 = buffer %23, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i2>
    %addressResult_6, %dataResult_7 = store[%24] %22 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %25 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i3>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i3>
    %27 = trunci %26#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i3> to <i2>
    %28 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -4 : i3} : <>, <i3>
    %29 = cmpi ult, %26#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i3>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %trueResult, %falseResult = cond_br %30#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i2>
    sink %falseResult {handshake.name = "sink0"} : <i2>
    %trueResult_8, %falseResult_9 = cond_br %30#1, %14#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <>
    %31:2 = fork [2] %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd_1, %memEnd, %0#1 : <>, <>, <>
  }
}

