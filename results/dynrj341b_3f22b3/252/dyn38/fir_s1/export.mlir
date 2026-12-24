module {
  handshake.func @fir(%arg0: memref<1000xi32>, %arg1: memref<1000xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["di", "idx", "di_start", "idx_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "di_end", "idx_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<1000xi32>] %arg3 (%addressResult, %addressResult_4) %47#1 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg0 : memref<1000xi32>] %arg2 (%addressResult_2, %addressResult_6) %47#0 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %4 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i1> to <i10>
    %5 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i10>
    %6 = mux %18#0 [%4, %5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i10>, <i10>] to <i10>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i10>
    %8:5 = fork [5] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i10>
    %9 = extui %8#4 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i10> to <i11>
    %10 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i11} : <>, <i11>
    %11 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i1>
    %12 = buffer %11, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %13 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %15 = mux %12 [%3, %14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %trueResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <>
    %result, %index = control_merge [%0#2, %17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %addressResult, %dataResult = load[%8#3] %outputs#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %24 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -25 : i10} : <>, <i10>
    %25 = subi %24, %8#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i10>
    %addressResult_2, %dataResult_3 = load[%25] %outputs_0#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %26 = muli %dataResult, %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %27 = addi %15, %26 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %28 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i10} : <>, <i10>
    %29 = addi %8#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_4, %dataResult_5 = load[%29] %outputs#1 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %30 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = -26 : i10} : <>, <i10>
    %31 = subi %30, %8#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i10>
    %addressResult_6, %dataResult_7 = load[%31] %outputs_0#1 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %32 = muli %dataResult_5, %dataResult_7 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %33 = buffer %27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %35 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i32>
    %36 = addi %34, %35 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %37 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i11>
    %38:2 = fork [2] %37 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i11>
    %39 = trunci %38#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i11> to <i10>
    %40 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1000 : i11} : <>, <i11>
    %41 = cmpi ult, %38#1, %40 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i11>
    %42:3 = fork [3] %41 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult, %falseResult = cond_br %42#0, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i10>
    sink %falseResult {handshake.name = "sink0"} : <i10>
    %43 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i1>
    %44 = buffer %43, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %45, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %46 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <>
    %trueResult_10, %falseResult_11 = cond_br %42#2, %46 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %47:2 = fork [2] %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %falseResult_9, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

