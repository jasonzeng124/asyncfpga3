module {
  handshake.func @test_stdint(%arg0: memref<100xi8>, %arg1: !handshake.channel<i8>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "a_start", "start"], resNames = ["a_end", "end"]} {
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<100xi8>] %arg2 (%4, %addressResult, %addressResult_0, %dataResult_1, %addressResult_2, %addressResult_4, %dataResult_5) %result_10 {connectedBlocks = [1 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i8>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i8>) -> (!handshake.channel<i8>, !handshake.channel<i8>)
    %0 = constant %arg3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %2 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i8>
    %3 = br %arg3 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %4 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant1", value = 2 : i32} : <>, <i32>
    %5 = mux %index [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %index [%2, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i8>, <i8>] to <i8>
    %result, %index = control_merge [%3, %trueResult_8]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 100 : i32} : <>, <i32>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %13 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %14 = trunci %13 {handshake.bb = 1 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%14] %outputs#0 {handshake.bb = 1 : ui32, handshake.name = "load0"} : <i32>, <i8>, <i32>, <i8>
    %15 = muli %dataResult, %dataResult {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i8>
    %16 = muli %15, %dataResult {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i8>
    %17 = addi %16, %6 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i8>
    %18 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %19 = trunci %18 {handshake.bb = 1 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_0, %dataResult_1 = store[%19] %17 {handshake.bb = 1 : ui32, handshake.name = "store1"} : <i32>, <i8>, <i32>, <i8>
    %20 = addi %5, %12 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %21 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %22 = trunci %21 {handshake.bb = 1 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_2, %dataResult_3 = load[%22] %outputs#1 {handshake.bb = 1 : ui32, handshake.name = "load2"} : <i32>, <i8>, <i32>, <i8>
    %23 = muli %dataResult_3, %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i8>
    %24 = muli %23, %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i8>
    %25 = addi %24, %6 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i8>
    %26 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %27 = trunci %26 {handshake.bb = 1 : ui32, handshake.name = "index_cast3"} : <i64> to <i32>
    %addressResult_4, %dataResult_5 = store[%27] %25 {handshake.bb = 1 : ui32, handshake.name = "store3"} : <i32>, <i8>, <i32>, <i8>
    %28 = addi %5, %10 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %29 = cmpi ult, %28, %8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %29, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %29, %6 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i8>
    %trueResult_8, %falseResult_9 = cond_br %29, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %result_10, %index_11 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %arg3 : <>, <>
  }
}

