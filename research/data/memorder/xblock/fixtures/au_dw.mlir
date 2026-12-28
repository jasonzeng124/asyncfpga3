module {
  handshake.func @au_dw(%arg0: memref<8xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "m", "a_start", "start"], resNames = ["out0", "a_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<8xi32>] %arg3 (%16, %addressResult, %dataResult, %addressResult_8) %result_6 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i3>, !handshake.channel<i32>, !handshake.channel<i3>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %3 = extui %2 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %4 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %5 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %6 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %7 = mux %14#0 [%3, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8:5 = fork [5] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %10 = mux %14#1 [%4, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %12 = mux %14#2 [%5, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13:4 = fork [4] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%6, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %15:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 7 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 3 : i32} : <>, <i32>
    %23 = muli %8#4, %13#3 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %24 = addi %23, %22 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %25 = addi %8#3, %13#2 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %26 = muli %24, %25 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %27 = subi %13#1, %8#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %28 = muli %26, %27 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %29 = addi %28, %20 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %addressResult, %dataResult = store[%9] %29 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i3>, <i32>, <i3>, <i32>
    %30 = addi %8#1, %18 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %32 = cmpi slt, %31#1, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult, %falseResult = cond_br %33#3, %31#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    %34 = trunci %falseResult {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %trueResult_0, %falseResult_1 = cond_br %33#2, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %33#1, %13#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %35 = trunci %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %trueResult_4, %falseResult_5 = cond_br %33#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %36 = merge %34 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i3>
    %37 = merge %35 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i3>
    %result_6, %index_7 = control_merge [%falseResult_5]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_7 {handshake.name = "sink1"} : <i1>
    %38 = addi %36, %37 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i3>
    %addressResult_8, %dataResult_9 = load[%38] %outputs {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i3>, <i32>, <i3>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %dataResult_9, %memEnd, %0#1 : <i32>, <>, <>
  }
}

