module {
  handshake.func @fir(%arg0: memref<1000xi32>, %arg1: memref<1000xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["di", "idx", "di_start", "idx_start", "start"], resNames = ["out0", "di_end", "idx_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<1000xi32>] %arg3 (%addressResult, %addressResult_4) %35#1 {connectedBlocks = [1 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg0 : memref<1000xi32>] %arg2 (%addressResult_2, %addressResult_6) %35#0 {connectedBlocks = [1 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i1>
    %4 = extui %3#1 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %5 = extui %3#0 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i1> to <i10>
    %6 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <>
    %7 = mux %12#0 [%5, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i10>, <i10>] to <i10>
    %8:5 = fork [5] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i10>
    %9 = extui %8#4 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i10> to <i11>
    %10 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i11} : <>, <i11>
    %11 = mux %12#1 [%4, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%6, %trueResult_10]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %addressResult, %dataResult = load[%8#3] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %18 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -25 : i10} : <>, <i10>
    %19 = subi %18, %8#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i10>
    %addressResult_2, %dataResult_3 = load[%19] %outputs_0#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %20 = muli %dataResult, %dataResult_3 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %21 = addi %11, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i10} : <>, <i10>
    %23 = addi %8#1, %22 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_4, %dataResult_5 = load[%23] %outputs#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %24 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = -26 : i10} : <>, <i10>
    %25 = subi %24, %8#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i10>
    %addressResult_6, %dataResult_7 = load[%25] %outputs_0#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %26 = muli %dataResult_5, %dataResult_7 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %27 = addi %21, %26 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %28 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i11>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i11>
    %30 = trunci %29#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i11> to <i10>
    %31 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1000 : i11} : <>, <i11>
    %32 = cmpi ult, %29#1, %31 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i11>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult, %falseResult = cond_br %33#0, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i10>
    sink %falseResult {handshake.name = "sink0"} : <i10>
    %trueResult_8, %falseResult_9 = cond_br %33#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %33#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %34 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink1"} : <i1>
    %35:2 = fork [2] %result_12 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %34, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

