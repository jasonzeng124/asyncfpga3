module {
  handshake.func @fir(%arg0: memref<1000xi32>, %arg1: memref<1000xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["di", "idx", "di_start", "idx_start", "start"], resNames = ["out0", "di_end", "idx_end", "end"]} {
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<1000xi32>] %arg3 (%addressResult, %addressResult_4) %result_12 {connectedBlocks = [1 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg0 : memref<1000xi32>] %arg2 (%addressResult_2, %addressResult_6) %result_12 {connectedBlocks = [1 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %2 = br %arg4 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <>
    %3 = mux %index [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = mux %index [%1, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%2, %trueResult_10]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1000 : i32} : <>, <i32>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 999 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 998 : i32} : <>, <i32>
    %15 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %16 = trunci %15 {handshake.bb = 1 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%16] %outputs#0 {handshake.bb = 1 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %17 = subi %12, %3 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %19 = trunci %18 {handshake.bb = 1 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_2, %dataResult_3 = load[%19] %outputs_0#0 {handshake.bb = 1 : ui32, handshake.name = "load1"} : <i32>, <i32>, <i32>, <i32>
    %20 = muli %dataResult, %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %21 = addi %4, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = addi %3, %10 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %23 = extui %22 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %24 = trunci %23 {handshake.bb = 1 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_4, %dataResult_5 = load[%24] %outputs#1 {handshake.bb = 1 : ui32, handshake.name = "load2"} : <i32>, <i32>, <i32>, <i32>
    %25 = subi %14, %3 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %26 = extui %25 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %27 = trunci %26 {handshake.bb = 1 : ui32, handshake.name = "index_cast3"} : <i64> to <i32>
    %addressResult_6, %dataResult_7 = load[%27] %outputs_0#1 {handshake.bb = 1 : ui32, handshake.name = "load3"} : <i32>, <i32>, <i32>, <i32>
    %28 = muli %dataResult_5, %dataResult_7 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %29 = addi %21, %28 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %30 = addi %3, %8 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %31 = cmpi ult, %30, %6 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %31, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %31, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %31, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %32 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %32, %memEnd_1, %memEnd, %arg4 : <i32>, <>, <>, <>
  }
}

