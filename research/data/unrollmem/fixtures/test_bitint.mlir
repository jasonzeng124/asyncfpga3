module {
  handshake.func @test_bitint(%arg0: memref<10xi16>, %arg1: memref<10xi5>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["arr", "weight", "arr_start", "weight_start", "start"], resNames = ["out0", "arr_end", "weight_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<10xi5>] %arg3 (%addressResult_2, %addressResult_6) %36#1 {connectedBlocks = [1 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i4>, !handshake.channel<i4>) -> (!handshake.channel<i5>, !handshake.channel<i5>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg0 : memref<10xi16>] %arg2 (%addressResult, %addressResult_4) %36#0 {connectedBlocks = [1 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i4>, !handshake.channel<i4>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %4 = extui %3#1 {handshake.bb = 0 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %5 = extui %3#0 {handshake.bb = 1 : ui32, handshake.name = "extui11"} : <i1> to <i4>
    %6 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <>
    %7 = mux %12#0 [%5, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i4>, <i4>] to <i4>
    %8:4 = fork [4] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i4>
    %9 = extui %8#3 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i4> to <i5>
    %10 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i5} : <>, <i5>
    %11 = mux %12#1 [%4, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%6, %trueResult_10]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %addressResult, %dataResult = load[%8#2] %outputs_0#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i4>, <i16>, <i4>, <i16>
    %16 = extui %dataResult {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i16> to <i21>
    %addressResult_2, %dataResult_3 = load[%8#1] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i4>, <i5>, <i4>, <i5>
    %17 = extui %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i5> to <i21>
    %18 = muli %16, %17 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i21>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i21> to <i32>
    %20 = addi %11, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %21 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i4} : <>, <i4>
    %22 = addi %8#0, %21 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i4>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i4>
    %addressResult_4, %dataResult_5 = load[%23#1] %outputs_0#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i4>, <i16>, <i4>, <i16>
    %24 = extui %dataResult_5 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i16> to <i21>
    %addressResult_6, %dataResult_7 = load[%23#0] %outputs#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i4>, <i5>, <i4>, <i5>
    %25 = extui %dataResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui8"} : <i5> to <i21>
    %26 = muli %24, %25 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i21>
    %27 = extui %26 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i21> to <i32>
    %28 = addi %20, %27 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %29 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i5>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i5>
    %31 = trunci %30#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i5> to <i4>
    %32 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 10 : i5} : <>, <i5>
    %33 = cmpi ult, %30#1, %32 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i5>
    %34:3 = fork [3] %33 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %trueResult, %falseResult = cond_br %34#0, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i4>
    sink %falseResult {handshake.name = "sink0"} : <i4>
    %trueResult_8, %falseResult_9 = cond_br %34#1, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %34#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %35 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink1"} : <i1>
    %36:2 = fork [2] %result_12 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %35, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

