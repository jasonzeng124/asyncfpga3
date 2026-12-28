module {
  handshake.func @test_memory_17(%arg0: memref<4xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "a_start", "b_start", "start"], resNames = ["a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%addressResult, %16, %addressResult_7, %dataResult_8) %39#1 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %memEnd_0 = mem_controller[%arg0 : memref<4xi32>] %arg2 (%30, %addressResult_11, %dataResult_12) %39#0 {connectedBlocks = [3 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i2>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %5 = mux %index [%3, %trueResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i2>, <i2>] to <i2>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i2>
    %result, %index = control_merge [%4, %trueResult_15]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 5 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%6#0] %outputs {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i2>, <i32>, <i2>, <i32>
    %10 = cmpi sgt, %dataResult, %9 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %11#0, %6#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i2>
    %trueResult_1, %falseResult_2 = cond_br %11#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %12 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = true} : <>, <i1>
    %trueResult_3, %falseResult_4 = cond_br %11#1, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    sink %trueResult_3 {handshake.name = "sink0"} : <i1>
    %13 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i2>
    %14:2 = fork [2] %13 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i2>
    %result_5, %index_6 = control_merge [%trueResult_1]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_6 {handshake.name = "sink1"} : <i1>
    %15:4 = fork [4] %result_5 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %17 = constant %15#3 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 0 : i32} : <>, <i32>
    %addressResult_7, %dataResult_8 = store[%14#0] %17 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i2>, <i32>, <i2>, <i32>
    %18 = constant %15#0 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %19 = br %18 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i1>
    %20 = br %14#1 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i2>
    %21 = br %15#2 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <>
    %22 = mux %28#1 [%falseResult_4, %19] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i1>, <i1>] to <i1>
    %23 = extui %22 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %24 = mux %28#0 [%falseResult, %20] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %25:2 = fork [2] %24 {handshake.bb = 3 : ui32, handshake.name = "fork6"} : <i2>
    %26 = extui %25#1 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i2> to <i3>
    %27 = constant %32 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i3} : <>, <i3>
    %result_9, %index_10 = control_merge [%falseResult_2, %21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %28:2 = fork [2] %index_10 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i1>
    %29:2 = fork [2] %result_9 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <>
    %30 = constant %29#0 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %31 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %32 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %addressResult_11, %dataResult_12 = store[%25#0] %23 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %33 = addi %26, %27 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i3>
    %34:2 = fork [2] %33 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i3>
    %35 = trunci %34#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i3> to <i2>
    %36 = constant %31 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = -4 : i3} : <>, <i3>
    %37 = cmpi ult, %34#1, %36 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i3>
    %38:2 = fork [2] %37 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %38#0, %35 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i2>
    sink %falseResult_14 {handshake.name = "sink2"} : <i2>
    %trueResult_15, %falseResult_16 = cond_br %38#1, %29#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %result_17, %index_18 = control_merge [%falseResult_16]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_18 {handshake.name = "sink3"} : <i1>
    %39:2 = fork [2] %result_17 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

