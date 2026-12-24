module {
  handshake.func @share_test_1(%arg0: memref<1000xi32>, %arg1: memref<1000xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "a_start", "b_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [1 : ui32]}>, resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<1000xi32>] %arg3 (%addressResult_2, %addressResult_14) %68#1 {connectedBlocks = [1 : i32, 2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg0 : memref<1000xi32>] %arg2 (%addressResult, %addressResult_12) %68#0 {connectedBlocks = [1 : i32, 2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2:2 = fork [2] %1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %3 = extui %2#1 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %4 = extui %2#0 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i10>
    %5 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i1>
    %6 = buffer %5, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %7 = mux %6 [%3, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %14#0 [%4, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i10>, <i10>] to <i10>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i10>
    %10 = buffer %9#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i10>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i10>
    %12 = extui %11 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i10> to <i11>
    %13 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i11} : <>, <i11>
    %result, %index = control_merge [%0#2, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %15 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%9#1] %outputs_0#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %23 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -25 : i10} : <>, <i10>
    %24 = subi %23, %9#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i10>
    %addressResult_2, %dataResult_3 = load[%24] %outputs#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %25 = muli %dataResult, %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %27 = shli %26#1, %22 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %28 = addi %26#0, %27 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %29 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i32>
    %31 = addi %30, %28 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %32 = addi %12, %13 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i11>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i11>
    %34 = trunci %33#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i11> to <i10>
    %35 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1000 : i11} : <>, <i11>
    %36 = cmpi ult, %33#1, %35 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i11>
    %37:4 = fork [4] %36 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %38 = buffer %37#1, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %trueResult, %falseResult = cond_br %38, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %37#0, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i10>
    sink %falseResult_5 {handshake.name = "sink0"} : <i10>
    %trueResult_6, %falseResult_7 = cond_br %37#2, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %39 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_8, %falseResult_9 = cond_br %37#3, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_8 {handshake.name = "sink1"} : <i1>
    %40 = extui %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i10>
    %41 = buffer %51#1, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i1>
    %42 = mux %41 [%falseResult, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i10>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i10>
    %45 = mux %51#0 [%40, %44] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i10>, <i10>] to <i10>
    %46:3 = fork [3] %45 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i10>
    %47 = extui %46#2 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i10> to <i11>
    %48 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i11} : <>, <i11>
    %49 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <>
    %result_10, %index_11 = control_merge [%falseResult_7, %50]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %51:2 = fork [2] %index_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -25 : i10} : <>, <i10>
    %56 = subi %55, %46#0 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i10>
    %addressResult_12, %dataResult_13 = load[%56] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %addressResult_14, %dataResult_15 = load[%46#1] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %57 = muli %dataResult_13, %dataResult_15 {handshake.bb = 2 : ui32, handshake.name = "muli2"} : <i32>
    %58 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %60 = addi %59, %57 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %61 = addi %47, %48 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i11>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i11>
    %63 = trunci %62#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i11> to <i10>
    %64 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1000 : i11} : <>, <i11>
    %65 = cmpi ult, %62#1, %64 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i11>
    %66:3 = fork [3] %65 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i1>
    %67 = buffer %66#1, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %67, %60 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %66#0, %63 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i10>
    sink %falseResult_19 {handshake.name = "sink2"} : <i10>
    %trueResult_20, %falseResult_21 = cond_br %66#2, %result_10 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %68:2 = fork [2] %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %falseResult_17, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

