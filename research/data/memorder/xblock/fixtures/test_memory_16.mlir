module {
  handshake.func @test_memory_16(%arg0: memref<4xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "a_start", "b_start", "start"], resNames = ["a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%addressResult, %14, %addressResult_6, %dataResult_7) %45#1 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<4xi32>] %arg2 (%addressResult_10, %36, %addressResult_14, %dataResult_15) %45#0 {connectedBlocks = [3 : i32, 4 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i2>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %5 = mux %index [%3, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i2>, <i2>] to <i2>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i2>
    %result, %index = control_merge [%4, %trueResult_18]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 5 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%6#0] %outputs {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i2>, <i32>, <i2>, <i32>
    %9 = cmpi sgt, %dataResult, %8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %10#0, %6#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i2>
    %trueResult_2, %falseResult_3 = cond_br %10#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %11 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i2>
    %12:2 = fork [2] %11 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i2>
    %result_4, %index_5 = control_merge [%trueResult_2]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_5 {handshake.name = "sink0"} : <i1>
    %13:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <>
    %14 = constant %13#1 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %15 = constant %13#3 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 0 : i32} : <>, <i32>
    %addressResult_6, %dataResult_7 = store[%12#0] %15 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i2>, <i32>, <i2>, <i32>
    %16 = constant %13#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %17 = br %16 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i1>
    %18 = extui %17 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %19 = br %12#1 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i2>
    %20 = br %13#2 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %21 = merge %falseResult {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i2>
    %22:2 = fork [2] %21 {handshake.bb = 3 : ui32, handshake.name = "fork5"} : <i2>
    %result_8, %index_9 = control_merge [%falseResult_3]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_9 {handshake.name = "sink1"} : <i1>
    %23 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %24 = constant %23 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %addressResult_10, %dataResult_11 = load[%22#0] %outputs_0 {handshake.bb = 3 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store3", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i2>, <i32>, <i2>, <i32>
    %25 = addi %dataResult_11, %24 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %26 = br %25 {handshake.bb = 3 : ui32, handshake.name = "br8"} : <i32>
    %27 = br %22#1 {handshake.bb = 3 : ui32, handshake.name = "br9"} : <i2>
    %28 = br %result_8 {handshake.bb = 3 : ui32, handshake.name = "br10"} : <>
    %29 = mux %34#1 [%18, %26] {handshake.bb = 4 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %34#0 [%19, %27] {handshake.bb = 4 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %31:2 = fork [2] %30 {handshake.bb = 4 : ui32, handshake.name = "fork6"} : <i2>
    %32 = extui %31#1 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i2> to <i3>
    %33 = constant %38 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i3} : <>, <i3>
    %result_12, %index_13 = control_merge [%20, %28]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %34:2 = fork [2] %index_13 {handshake.bb = 4 : ui32, handshake.name = "fork7"} : <i1>
    %35:2 = fork [2] %result_12 {handshake.bb = 4 : ui32, handshake.name = "fork8"} : <>
    %36 = constant %35#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %37 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %38 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %addressResult_14, %dataResult_15 = store[%31#0] %29 {handshake.bb = 4 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %39 = addi %32, %33 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i3>
    %40:2 = fork [2] %39 {handshake.bb = 4 : ui32, handshake.name = "fork9"} : <i3>
    %41 = trunci %40#0 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i3> to <i2>
    %42 = constant %37 {handshake.bb = 4 : ui32, handshake.name = "constant13", value = -4 : i3} : <>, <i3>
    %43 = cmpi ult, %40#1, %42 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i3>
    %44:2 = fork [2] %43 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %44#0, %41 {handshake.bb = 4 : ui32, handshake.name = "cond_br4"} : <i1>, <i2>
    sink %falseResult_17 {handshake.name = "sink2"} : <i2>
    %trueResult_18, %falseResult_19 = cond_br %44#1, %35#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %result_20, %index_21 = control_merge [%falseResult_19]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_21 {handshake.name = "sink3"} : <i1>
    %45:2 = fork [2] %result_20 {handshake.bb = 5 : ui32, handshake.name = "fork11"} : <>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %memEnd_1, %memEnd, %0#1 : <>, <>, <>
  }
}

