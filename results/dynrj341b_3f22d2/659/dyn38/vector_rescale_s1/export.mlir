module {
  handshake.func @vector_rescale(%arg0: memref<1000xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<1000xi32>] %arg2 (%17, %addressResult, %addressResult_0, %dataResult_1, %addressResult_2, %addressResult_4, %dataResult_5) %falseResult_9 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i10>
    %3 = mux %13#0 [%2, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i10>, <i10>] to <i10>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i10>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i10>
    %6:4 = fork [4] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i10>
    %7 = extui %6#3 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i10> to <i11>
    %8 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i11} : <>, <i11>
    %9 = mux %13#1 [%arg1, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_8]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %14 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %17 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %addressResult, %dataResult = load[%6#2] %outputs#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %21 = muli %dataResult, %12#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %22 = buffer %6#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i10>
    %23 = buffer %22, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i10>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i10>
    %addressResult_0, %dataResult_1 = store[%24] %21 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %25 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i10} : <>, <i10>
    %26 = addi %6#0, %25 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i10>
    %addressResult_2, %dataResult_3 = load[%27#1] %outputs#1 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %28 = muli %dataResult_3, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %29 = buffer %27#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i10>
    %30 = buffer %29, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i10>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i10>
    %addressResult_4, %dataResult_5 = store[%31] %28 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %32 = addi %7, %8 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i11>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i11>
    %34 = trunci %33#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i11> to <i10>
    %35 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 1000 : i11} : <>, <i11>
    %36 = cmpi ult, %33#1, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i11>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %39:3 = fork [3] %38 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %40 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i10>
    %trueResult, %falseResult = cond_br %39#0, %40 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i10>
    sink %falseResult {handshake.name = "sink0"} : <i10>
    %trueResult_6, %falseResult_7 = cond_br %39#1, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink1"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %39#2, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

