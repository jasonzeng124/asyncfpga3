module {
  handshake.func @sumi3_mem(%arg0: memref<1000xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], resNames = ["out0", "a_end", "end"]} {
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<1000xi32>] %arg1 (%addressResult, %addressResult_0) %result_6 {connectedBlocks = [1 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %2 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <>
    %3 = mux %index [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = mux %index [%1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%2, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1000 : i32} : <>, <i32>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %11 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %12 = trunci %11 {handshake.bb = 1 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%12] %outputs#0 {handshake.bb = 1 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %13 = muli %dataResult, %dataResult {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %14 = muli %13, %dataResult {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %15 = addi %4, %14 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %16 = addi %3, %10 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %17 = extui %16 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %18 = trunci %17 {handshake.bb = 1 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_0, %dataResult_1 = load[%18] %outputs#1 {handshake.bb = 1 : ui32, handshake.name = "load1"} : <i32>, <i32>, <i32>, <i32>
    %19 = muli %dataResult_1, %dataResult_1 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %20 = muli %19, %dataResult_1 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %21 = addi %15, %20 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %22 = addi %3, %8 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %23 = cmpi ult, %22, %6 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %23, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %23, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %23, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %24 = merge %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %result_6, %index_7 = control_merge [%falseResult_5]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %24, %memEnd, %arg2 : <i32>, <>, <>
  }
}

