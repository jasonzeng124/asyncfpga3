module {
  handshake.func @test_memory_12(%arg0: memref<4xi32>, %arg1: !handshake.control<>, %arg2: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "a_start", "start"], resNames = ["a_end", "end"]} {
    %memEnd = mem_controller[%arg0 : memref<4xi32>] %arg1 (%0, %addressResult, %dataResult, %addressResult_0, %dataResult_1, %addressResult_2, %dataResult_3, %9, %addressResult_4, %dataResult_5) %result_8 {connectedBlocks = [0 : i32, 1 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> ()
    %0 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 3 : i32} : <>, <i32>
    %1 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 2 : i32} : <>, <i32>
    %2 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %3 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %5 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %6 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %addressResult, %dataResult = store[%6] %3 {handshake.bb = 0 : ui32, handshake.name = "store0"} : <i32>, <i32>, <i32>, <i32>
    %addressResult_0, %dataResult_1 = store[%2] %4 {handshake.bb = 0 : ui32, handshake.name = "store1"} : <i32>, <i32>, <i32>, <i32>
    %addressResult_2, %dataResult_3 = store[%1] %5 {handshake.bb = 0 : ui32, handshake.name = "store2"} : <i32>, <i32>, <i32>, <i32>
    %7 = br %3 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %8 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <>
    %9 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %10 = mux %index [%7, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%8, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 4 : i32} : <>, <i32>
    %13 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %16 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %addressResult_4, %dataResult_5 = store[%16] %13 {handshake.bb = 1 : ui32, handshake.name = "store3"} : <i32>, <i32>, <i32>, <i32>
    %17 = addi %10, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = cmpi ult, %17, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %18, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %18, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <>
    %result_8, %index_9 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %arg2 : <>, <>
  }
}

