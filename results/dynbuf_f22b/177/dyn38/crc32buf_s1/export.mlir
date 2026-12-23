module {
  handshake.func @crc32buf(%arg0: memref<256xi8>, %arg1: !handshake.channel<i64>, %arg2: memref<256xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["buf", "len", "crc_32_tab", "buf_start", "crc_32_tab_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "buf_end", "crc_32_tab_end", "end"]} {
    %0:5 = fork [5] %arg5 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %outputs, %memEnd = mem_controller[%arg2 : memref<256xi32>] %arg4 (%addressResult_8) %54#1 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller2"} :    (!handshake.channel<i8>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<256xi8>] %arg3 (%addressResult) %54#0 {connectedBlocks = [1 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i8>) -> !handshake.channel<i8>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %3 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extsi %falseResult {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %7 = extsi %trueResult {handshake.bb = 0 : ui32, handshake.name = "extsi1"} : <i1> to <i32>
    %8 = extui %6 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %9 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 0 : ui32, handshake.name = "buffer12"} : <i32>
    %10 = extui %9 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %trueResult_2, %falseResult_3 = cond_br %4#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %11 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink0"} : <i1>
    %12 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i64>
    %trueResult_6, %falseResult_7 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %trueResult_6 {handshake.name = "sink1"} : <i64>
    %13 = mux %24#0 [%12, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %17 = mux %24#1 [%falseResult_7, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %18 = buffer %24#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %20 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %22 = mux %19 [%8, %21] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %24:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i64} : <>, <i64>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 8 : i64} : <>, <i64>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 0 : i64} : <>, <i64>
    %33 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %addressResult, %dataResult = load[%33] %outputs_0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i8>, <i8>, <i8>, <i8>
    %34 = trunci %23#1 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i8>
    %35 = xori %dataResult, %34 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %addressResult_8, %dataResult_9 = load[%35] %outputs {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i8>, <i32>, <i8>, <i32>
    %36 = extui %dataResult_9 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %37 = shrui %23#0, %30 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %39 = xori %38, %36 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %40 = addi %17, %28 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %43:2 = fork [2] %42 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %44 = addi %16#1, %26 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %45 = cmpi eq, %43#1, %32 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %46:4 = fork [4] %45 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %47 = buffer %46#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %47, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %48 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_12, %falseResult_13 = cond_br %46#2, %49 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %46#1, %44 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %46#0, %43#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %50 = mux %index_19 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %53 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %result_18, %index_19 = control_merge [%53, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %54:2 = fork [2] %result_18 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %56 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %57 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %58 = constant %57 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 32 : i64} : <>, <i64>
    %59 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %60 = constant %59 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = -1 : i64} : <>, <i64>
    %61 = xori %52#1, %60 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i64>
    %62 = shrui %61, %58 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %63 = xori %52#0, %62 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i64>
    %64 = trunci %63 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %65 = xori %64, %56 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %65, %memEnd_1, %memEnd, %0#2 : <i32>, <>, <>, <>
  }
}

