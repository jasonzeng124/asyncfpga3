module {
  handshake.func @mul_example(%arg0: memref<100xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = buffer %falseResult_7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer4"} : <>
    %2 = buffer %1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer5"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg1 (%14, %addressResult, %addressResult_0, %dataResult_1, %addressResult_2, %addressResult_4, %dataResult_5) %2 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %3 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %4 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i7>
    %5 = mux %index [%4, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i7>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i7>
    %8:4 = fork [4] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %9 = extui %8#3 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i7> to <i8>
    %10 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i8} : <>, <i8>
    %result, %index = control_merge [%0#2, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %14 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %addressResult, %dataResult = load[%8#2] %outputs#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %18:3 = fork [3] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %19 = muli %18#0, %18#1 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %20 = muli %19, %18#2 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %addressResult_0, %dataResult_1 = store[%8#1] %20 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %21 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i7} : <>, <i7>
    %22 = addi %8#0, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i7>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i7>
    %addressResult_2, %dataResult_3 = load[%23#1] %outputs#1 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i32>, <i7>, <i32>
    %24:3 = fork [3] %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %25 = muli %24#0, %24#1 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %26 = muli %25, %24#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %addressResult_4, %dataResult_5 = store[%23#0] %26 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i7>, <i32>, <i7>, <i32>
    %27 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i8>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i8>
    %29 = trunci %28#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %30 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 100 : i8} : <>, <i8>
    %31 = cmpi ult, %28#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i8>
    %32:2 = fork [2] %31 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult, %falseResult = cond_br %32#0, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_6, %falseResult_7 = cond_br %32#1, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

