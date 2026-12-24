module {
  handshake.func @share_test_1(%arg0: memref<1000xi32>, %arg1: memref<1000xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "a_start", "b_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [1 : ui32]}>, resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<1000xi32>] %arg3 (%addressResult_2, %addressResult_14) %68#1 {connectedBlocks = [1 : i32, 2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg0 : memref<1000xi32>] %arg2 (%addressResult, %addressResult_12) %68#0 {connectedBlocks = [1 : i32, 2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i10>
    %5 = buffer %12#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i1>
    %6 = buffer %5, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i1>
    %7 = mux %6 [%3, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %12#0 [%4, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i10>, <i10>] to <i10>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i10>
    %10 = extui %9#2 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i10> to <i11>
    %11 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i11} : <>, <i11>
    %result, %index = control_merge [%0#2, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %13 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%9#1] %outputs_0#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %21 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -25 : i10} : <>, <i10>
    %22 = subi %21, %9#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i10>
    %addressResult_2, %dataResult_3 = load[%22] %outputs#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %23 = muli %dataResult, %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %25 = shli %24#1, %20 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %26 = addi %24#0, %25 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %27 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %29 = addi %28, %26 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %30 = addi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i11>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i11>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i11>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i11>
    %34 = trunci %33#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i11> to <i10>
    %35 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1000 : i11} : <>, <i11>
    %36 = cmpi ult, %33#1, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i11>
    %37:4 = fork [4] %36 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %38 = buffer %37#1, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %trueResult, %falseResult = cond_br %38, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %37#0, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i10>
    sink %falseResult_5 {handshake.name = "sink0"} : <i10>
    %trueResult_6, %falseResult_7 = cond_br %37#2, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %39 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_8, %falseResult_9 = cond_br %37#3, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_8 {handshake.name = "sink1"} : <i1>
    %40 = extui %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i10>
    %41 = buffer %47#1, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i1>
    %42 = mux %41 [%falseResult, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %47#0 [%40, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i10>, <i10>] to <i10>
    %44:3 = fork [3] %43 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i10>
    %45 = extui %44#2 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i10> to <i11>
    %46 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i11} : <>, <i11>
    %result_10, %index_11 = control_merge [%falseResult_7, %trueResult_20]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %47:2 = fork [2] %index_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -25 : i10} : <>, <i10>
    %52 = subi %51, %44#0 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i10>
    %addressResult_12, %dataResult_13 = load[%52] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %addressResult_14, %dataResult_15 = load[%44#1] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %53 = muli %dataResult_13, %dataResult_15 {handshake.bb = 2 : ui32, handshake.name = "muli2"} : <i32>
    %54 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %56 = addi %55, %53 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %57 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i11>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i11>
    %59 = addi %58, %46 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i11>
    %60:2 = fork [2] %59 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i11>
    %61 = trunci %60#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i11> to <i10>
    %62 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1000 : i11} : <>, <i11>
    %63 = cmpi ult, %60#1, %62 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i11>
    %64:3 = fork [3] %63 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i1>
    %65 = buffer %64#1, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %65, %56 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %64#0, %61 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i10>
    sink %falseResult_19 {handshake.name = "sink2"} : <i10>
    %66 = buffer %result_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_20, %falseResult_21 = cond_br %64#2, %67 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %68:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %falseResult_17, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

