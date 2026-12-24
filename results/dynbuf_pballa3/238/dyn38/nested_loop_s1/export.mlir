module {
  handshake.func @nested_loop(%arg0: memref<1000xi32>, %arg1: memref<1000xi32>, %arg2: memref<1000xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "c", "a_start", "b_start", "c_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "b_end", "c_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<1000xi32>] %arg5 (%38, %addressResult_7, %dataResult_8) %62#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<1000xi32>] %arg4 (%addressResult_5) %62#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<1000xi32>] %arg3 (%addressResult) %62#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = mux %index [%1, %trueResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i1>, <i1>] to <i1>
    %3:2 = fork [2] %2 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i1>
    %4 = extui %3#1 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_17]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 8 : i32} : <>, <i32>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 7 : i32} : <>, <i32>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 4 : i32} : <>, <i32>
    %13 = shli %5#0, %12 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %14 = shli %5#1, %10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %15 = shli %5#2, %8 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i32>
    %16 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %17 = addi %13, %16 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %18 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %20 = mux %34#1 [%19, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %23:4 = fork [4] %22 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i32>
    %24 = buffer %23#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %25 = trunci %24 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %26 = trunci %23#1 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %27 = trunci %23#2 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i10>
    %28 = mux %34#0 [%3#0, %trueResult_9] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %29 = mux %34#2 [%17, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %33 = trunci %32#0 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i32> to <i10>
    %result_3, %index_4 = control_merge [%6#1, %trueResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %34:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %35 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %38 = constant %37#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1000 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%27] %outputs_1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %addressResult_5, %dataResult_6 = load[%26] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %43 = muli %dataResult, %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %45 = addi %25, %33 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult_7, %dataResult_8 = store[%45] %44#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %46 = cmpi slt, %44#1, %42 {dynamatic.speculate = {max_predictions = 8 : i64, style = "standard"}, dynamatic.speculate.result_idx = 0 : i32, handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %48 = addi %23#3, %40 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %49 = buffer %48, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult, %falseResult = cond_br %47#3, %49 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %50 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i1>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %47#0, %51 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %trueResult_11, %falseResult_12 = cond_br %47#2, %32#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_12 {handshake.name = "sink1"} : <i32>
    %trueResult_13, %falseResult_14 = cond_br %47#1, %37#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %52 = extui %falseResult_10 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i1> to <i2>
    %53 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = 1 : i2} : <>, <i2>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %56 = addi %52, %53 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i2>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i2>
    %58 = trunci %57#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i2> to <i1>
    %59 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = -2 : i2} : <>, <i2>
    %60 = cmpi ult, %57#1, %59 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i2>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %61#0, %58 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    sink %falseResult_16 {handshake.name = "sink3"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %61#1, %falseResult_14 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %62:3 = fork [3] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

