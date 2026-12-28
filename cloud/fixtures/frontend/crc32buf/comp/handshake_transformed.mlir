module {
  handshake.func @crc32buf(%arg0: memref<256xi8>, %arg1: !handshake.channel<i64>, %arg2: memref<256xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["buf", "len", "crc_32_tab", "buf_start", "crc_32_tab_start", "start"], resNames = ["out0", "buf_end", "crc_32_tab_end", "end"]} {
    %0:5 = fork [5] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %outputs, %memEnd = mem_controller[%arg2 : memref<256xi32>] %arg4 (%addressResult_8) %39#1 {connectedBlocks = [1 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i8>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<256xi8>] %arg3 (%addressResult) %39#0 {connectedBlocks = [1 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i8>) -> !handshake.channel<i8>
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
    %12 = mux %17#0 [%11, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %14 = mux %17#1 [%falseResult_7, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %17#2 [%8, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i64} : <>, <i64>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 8 : i64} : <>, <i64>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 0 : i64} : <>, <i64>
    %26 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %addressResult, %dataResult = load[%26] %outputs_0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i8>, <i8>, <i8>, <i8>
    %27 = trunci %16#1 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i8>
    %28 = xori %dataResult, %27 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %addressResult_8, %dataResult_9 = load[%28] %outputs {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i8>, <i32>, <i8>, <i32>
    %29 = extui %dataResult_9 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %30 = shrui %16#0, %23 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %31 = xori %30, %29 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %32 = addi %14, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i64>
    %34 = addi %13#1, %19 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %35 = cmpi eq, %33#1, %25 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %36:4 = fork [4] %35 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %36#3, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %36#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %36#1, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    sink %trueResult_14 {handshake.name = "sink2"} : <i64>
    %trueResult_16, %falseResult_17 = cond_br %36#0, %33#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    sink %trueResult_16 {handshake.name = "sink3"} : <i64>
    %37 = mux %index_19 [%9, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %result_18, %index_19 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %39:2 = fork [2] %result_18 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 32 : i64} : <>, <i64>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = -1 : i64} : <>, <i64>
    %46 = xori %38#1, %45 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i64>
    %47 = shrui %46, %43 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %48 = xori %38#0, %47 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i64>
    %49 = trunci %48 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %50 = xori %49, %41 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %50, %memEnd_1, %memEnd, %0#2 : <i32>, <>, <>, <>
  }
}

