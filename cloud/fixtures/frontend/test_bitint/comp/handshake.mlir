module {
  handshake.func @test_bitint(%arg0: memref<10xi16>, %arg1: memref<10xi5>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["arr", "weight", "arr_start", "weight_start", "start"], resNames = ["out0", "arr_end", "weight_end", "end"]} {
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<10xi5>] %arg3 (%addressResult_2, %addressResult_6) %result_12 {connectedBlocks = [1 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i5>, !handshake.channel<i5>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg0 : memref<10xi16>] %arg2 (%addressResult, %addressResult_4) %result_12 {connectedBlocks = [1 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %0 = constant %arg4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i32>
    %2 = br %arg4 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <>
    %3 = mux %index [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = mux %index [%1, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%2, %trueResult_10]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 10 : i32} : <>, <i32>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %11 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %12 = trunci %11 {handshake.bb = 1 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%12] %outputs_0#0 {handshake.bb = 1 : ui32, handshake.name = "load0"} : <i32>, <i16>, <i32>, <i16>
    %13 = extui %dataResult {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i16> to <i21>
    %14 = extui %3 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %15 = trunci %14 {handshake.bb = 1 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_2, %dataResult_3 = load[%15] %outputs#0 {handshake.bb = 1 : ui32, handshake.name = "load1"} : <i32>, <i5>, <i32>, <i5>
    %16 = extui %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i5> to <i21>
    %17 = muli %13, %16 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i21>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i21> to <i32>
    %19 = addi %4, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = addi %3, %10 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %21 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i32> to <i64>
    %22 = trunci %21 {handshake.bb = 1 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_4, %dataResult_5 = load[%22] %outputs_0#1 {handshake.bb = 1 : ui32, handshake.name = "load2"} : <i32>, <i16>, <i32>, <i16>
    %23 = extui %dataResult_5 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i16> to <i21>
    %24 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i32> to <i64>
    %25 = trunci %24 {handshake.bb = 1 : ui32, handshake.name = "index_cast3"} : <i64> to <i32>
    %addressResult_6, %dataResult_7 = load[%25] %outputs#1 {handshake.bb = 1 : ui32, handshake.name = "load3"} : <i32>, <i5>, <i32>, <i5>
    %26 = extui %dataResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui8"} : <i5> to <i21>
    %27 = muli %23, %26 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i21>
    %28 = extui %27 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i21> to <i32>
    %29 = addi %19, %28 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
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

