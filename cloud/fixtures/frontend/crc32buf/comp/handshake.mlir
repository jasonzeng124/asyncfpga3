module {
  handshake.func @crc32buf(%arg0: memref<256xi8>, %arg1: !handshake.channel<i64>, %arg2: memref<256xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["buf", "len", "crc_32_tab", "buf_start", "crc_32_tab_start", "start"], resNames = ["out0", "buf_end", "crc_32_tab_end", "end"]} {
    %outputs, %memEnd = mem_controller[%arg2 : memref<256xi32>] %arg4 (%addressResult_8) %result_18 {connectedBlocks = [1 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<256xi8>] %arg3 (%addressResult) %result_18 {connectedBlocks = [1 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>) -> !handshake.channel<i8>
    %0 = constant %arg5 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %1 = constant %arg5 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 4294967295 : i64} : <>, <i64>
    %2 = cmpi eq, %arg1, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %trueResult, %falseResult = cond_br %2, %1 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg5 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %2, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    %trueResult_6, %falseResult_7 = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    %3 = mux %index [%falseResult_5, %falseResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %4 = mux %index [%falseResult_7, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %5 = mux %index [%falseResult, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %result, %index = control_merge [%falseResult_3, %falseResult_13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i64} : <>, <i64>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i64} : <>, <i64>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 8 : i64} : <>, <i64>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 0 : i64} : <>, <i64>
    %14 = trunci %3 {handshake.bb = 1 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%14] %outputs_0 {handshake.bb = 1 : ui32, handshake.name = "load0"} : <i32>, <i8>, <i32>, <i8>
    %15 = trunci %5 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i64> to <i8>
    %16 = xori %dataResult, %15 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %17 = extui %16 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i8> to <i64>
    %18 = trunci %17 {handshake.bb = 1 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_8, %dataResult_9 = load[%18] %outputs {handshake.bb = 1 : ui32, handshake.name = "load1"} : <i32>, <i32>, <i32>, <i32>
    %19 = extui %dataResult_9 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %20 = shrui %5, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i64>
    %21 = xori %20, %19 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i64>
    %22 = addi %4, %9 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i64>
    %23 = addi %3, %7 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %24 = cmpi eq, %22, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %trueResult_10, %falseResult_11 = cond_br %24, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %trueResult_12, %falseResult_13 = cond_br %24, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %24, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_16, %falseResult_17 = cond_br %24, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %25 = mux %index_19 [%trueResult, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i64>, <i64>] to <i64>
    %result_18, %index_19 = control_merge [%trueResult_2, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %27 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %29 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 32 : i64} : <>, <i64>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = -1 : i64} : <>, <i64>
    %32 = xori %25, %31 {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i64>
    %33 = shrui %32, %29 {handshake.bb = 2 : ui32, handshake.name = "shrui1"} : <i64>
    %34 = xori %25, %33 {handshake.bb = 2 : ui32, handshake.name = "xori3"} : <i64>
    %35 = trunci %34 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %36 = xori %35, %27 {handshake.bb = 2 : ui32, handshake.name = "xori4"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %36, %memEnd_1, %memEnd, %arg5 : <i32>, <>, <>, <>
  }
}

