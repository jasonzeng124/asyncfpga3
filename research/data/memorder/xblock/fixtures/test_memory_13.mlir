module {
  handshake.func @test_memory_13(%arg0: memref<4xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "a_start", "b_start", "start"], resNames = ["a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%addressResult_2, %14, %addressResult_10, %dataResult_11) %37#1 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<4xi32>] %arg2 (%addressResult, %28, %addressResult_14, %dataResult_15) %37#0 {connectedBlocks = [1 : i32, 3 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i2>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %5 = mux %index [%3, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i2>, <i2>] to <i2>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i2>
    %result, %index = control_merge [%4, %trueResult_18]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 5 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%6#1] %outputs_0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store3", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i2>, <i32>, <i2>, <i32>
    %addressResult_2, %dataResult_3 = load[%6#0] %outputs {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i2>, <i32>, <i2>, <i32>
    %9 = cmpi sgt, %dataResult_3, %8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %10#0, %6#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i2>
    %trueResult_4, %falseResult_5 = cond_br %10#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_6, %falseResult_7 = cond_br %10#1, %dataResult {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_6 {handshake.name = "sink0"} : <i32>
    %11 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i2>
    %12:2 = fork [2] %11 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i2>
    %result_8, %index_9 = control_merge [%trueResult_4]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_9 {handshake.name = "sink1"} : <i1>
    %13:4 = fork [4] %result_8 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <>
    %14 = constant %13#1 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %15 = constant %13#3 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 0 : i32} : <>, <i32>
    %addressResult_10, %dataResult_11 = store[%12#0] %15 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %16 = constant %13#0 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %17 = br %16 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i1>
    %18 = extui %17 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %19 = br %12#1 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i2>
    %20 = br %13#2 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <>
    %21 = mux %26#1 [%falseResult_7, %18] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %26#0 [%falseResult, %19] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %23:2 = fork [2] %22 {handshake.bb = 3 : ui32, handshake.name = "fork5"} : <i2>
    %24 = extui %23#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i2> to <i3>
    %25 = constant %30 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 1 : i3} : <>, <i3>
    %result_12, %index_13 = control_merge [%falseResult_5, %20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %26:2 = fork [2] %index_13 {handshake.bb = 3 : ui32, handshake.name = "fork6"} : <i1>
    %27:2 = fork [2] %result_12 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <>
    %28 = constant %27#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %29 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %30 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %addressResult_14, %dataResult_15 = store[%23#0] %21 {handshake.bb = 3 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %31 = addi %24, %25 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i3>
    %32:2 = fork [2] %31 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i3>
    %33 = trunci %32#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i3> to <i2>
    %34 = constant %29 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -4 : i3} : <>, <i3>
    %35 = cmpi ult, %32#1, %34 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i3>
    %36:2 = fork [2] %35 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %36#0, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i2>
    sink %falseResult_17 {handshake.name = "sink2"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %36#1, %27#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %result_20, %index_21 = control_merge [%falseResult_19]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_21 {handshake.name = "sink3"} : <i1>
    %37:2 = fork [2] %result_20 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_1, %memEnd, %0#1 : <>, <>, <>
  }
}

