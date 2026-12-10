module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], resNames = ["a_end", "end"]} {
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%19, %addressResult, %dataResult) %result_16 {connectedBlocks = [3 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> ()
    %0 = constant %arg3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %2 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %3 = br %arg3 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %4 = mux %index [%1, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%2, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%3, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %8 = muli %4, %4 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %9 = cmpi slt, %8, %5 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %10 = addi %4, %7 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %trueResult, %falseResult = cond_br %9, %5 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %9, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %9, %10 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %9, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %11 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %12 = merge %trueResult_0 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %13 = merge %trueResult_2 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %result_6, %index_7 = control_merge [%trueResult_4]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %14 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %15 = constant %14 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %16 = muli %13, %13 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %17 = cmpi slt, %16, %11 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %18 = addi %12, %15 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %17, %18 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %17, %11 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %17, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %17, %13 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %19 = constant %result_16 {handshake.bb = 3 : ui32, handshake.name = "constant1", value = 1 : i32} : <>, <i32>
    %20 = mux %index_17 [%falseResult_1, %falseResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_16, %index_17 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %21 = constant %result_16 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 0 : i32} : <>, <i32>
    %addressResult, %dataResult = store[%21] %20 {handshake.bb = 3 : ui32, handshake.name = "store0"} : <i32>, <i32>, <i32>, <i32>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %memEnd, %arg3 : <>, <>
  }
}

