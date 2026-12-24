module {
  handshake.func @crc32buf(%arg0: memref<256xi8>, %arg1: !handshake.channel<i64>, %arg2: memref<256xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["buf", "len", "crc_32_tab", "buf_start", "crc_32_tab_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "buf_end", "crc_32_tab_end", "end"]} {
    %0:5 = fork [5] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %outputs, %memEnd = mem_controller[%arg2 : memref<256xi32>] %arg4 (%addressResult_8) %49#1 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i8>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<256xi8>] %arg3 (%addressResult) %49#0 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i8>) -> !handshake.channel<i8>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extsi %falseResult {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %7 = extsi %trueResult {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i1> to <i32>
    %8 = extui %6 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %9 = extui %7 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %4#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %10 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink0"} : <i1>
    %11 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %12 = mux %20#0 [%11, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %15 = mux %20#1 [%falseResult_7, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = mux %20#2 [%8, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = buffer %16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i64} : <>, <i64>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 8 : i64} : <>, <i64>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 0 : i64} : <>, <i64>
    %29 = trunci %14#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %addressResult, %dataResult = load[%29] %outputs_0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i8>, <i8>, <i8>, <i8>
    %30 = trunci %19#1 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i8>
    %31 = xori %dataResult, %30 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %addressResult_8, %dataResult_9 = load[%31] %outputs {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i8>, <i32>, <i8>, <i32>
    %32 = extui %dataResult_9 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %33 = buffer %19#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %34 = shrui %33, %26 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %35 = xori %34, %32 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %36 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %38 = addi %37, %24 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %41 = buffer %14#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %42 = addi %41, %22 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %43 = cmpi eq, %40#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %44#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %45 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_12, %falseResult_13 = cond_br %44#2, %45 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %44#1, %42 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %44#0, %40#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %46 = mux %index_19 [%9, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i64>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %result_18, %index_19 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %49:2 = fork [2] %result_18 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %50 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %51 = constant %50 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %52 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %53 = constant %52 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 32 : i64} : <>, <i64>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %55 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = -1 : i64} : <>, <i64>
    %56 = xori %48#1, %55 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i64>
    %57 = shrui %56, %53 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %58 = xori %48#0, %57 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i64>
    %59 = trunci %58 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %60 = xori %59, %51 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %60, %memEnd_1, %memEnd, %0#2 : <i32>, <>, <>, <>
  }
}

