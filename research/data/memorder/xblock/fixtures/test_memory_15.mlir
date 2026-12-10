module {
  handshake.func @test_memory_15(%arg0: memref<4xi32>, %arg1: memref<4xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "a_start", "b_start", "start"], resNames = ["a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg1 : memref<4xi32>] %arg3 (%addressResult_2, %15, %addressResult_10, %dataResult_11) %47#1 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<4xi32>] %arg2 (%addressResult, %38, %addressResult_16, %dataResult_17) %47#0 {connectedBlocks = [1 : i32, 4 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i2>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %5 = mux %index [%3, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i2>, <i2>] to <i2>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i2>
    %result, %index = control_merge [%4, %trueResult_20]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 5 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%6#1] %outputs_0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store3", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i2>, <i32>, <i2>, <i32>
    %addressResult_2, %dataResult_3 = load[%6#0] %outputs {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i2>, <i32>, <i2>, <i32>
    %9 = cmpi sgt, %dataResult_3, %8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %10#0, %6#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i2>
    %trueResult_4, %falseResult_5 = cond_br %10#2, %dataResult {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %10#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %11 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i2>
    %12:2 = fork [2] %11 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i2>
    %13 = merge %trueResult_4 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_8, %index_9 = control_merge [%trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_9 {handshake.name = "sink0"} : <i1>
    %14:3 = fork [3] %result_8 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <>
    %15 = constant %14#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %16 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %18 = constant %14#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 0 : i32} : <>, <i32>
    %19 = addi %13, %17 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %addressResult_10, %dataResult_11 = store[%12#0] %18 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %20 = br %19 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %21 = br %12#1 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i2>
    %22 = br %14#1 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %23 = merge %falseResult {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i2>
    %24 = merge %falseResult_5 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_7]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink1"} : <i1>
    %25 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i32} : <>, <i32>
    %27 = addi %24, %26 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %28 = br %27 {handshake.bb = 3 : ui32, handshake.name = "br8"} : <i32>
    %29 = br %23 {handshake.bb = 3 : ui32, handshake.name = "br9"} : <i2>
    %30 = br %result_12 {handshake.bb = 3 : ui32, handshake.name = "br10"} : <>
    %31 = mux %36#1 [%20, %28] {handshake.bb = 4 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %36#0 [%21, %29] {handshake.bb = 4 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %33:2 = fork [2] %32 {handshake.bb = 4 : ui32, handshake.name = "fork5"} : <i2>
    %34 = extui %33#1 {handshake.bb = 4 : ui32, handshake.name = "extui5"} : <i2> to <i3>
    %35 = constant %40 {handshake.bb = 4 : ui32, handshake.name = "constant12", value = 1 : i3} : <>, <i3>
    %result_14, %index_15 = control_merge [%22, %30]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %36:2 = fork [2] %index_15 {handshake.bb = 4 : ui32, handshake.name = "fork6"} : <i1>
    %37:2 = fork [2] %result_14 {handshake.bb = 4 : ui32, handshake.name = "fork7"} : <>
    %38 = constant %37#0 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %39 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %40 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %addressResult_16, %dataResult_17 = store[%33#0] %31 {handshake.bb = 4 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %41 = addi %34, %35 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i3>
    %42:2 = fork [2] %41 {handshake.bb = 4 : ui32, handshake.name = "fork8"} : <i3>
    %43 = trunci %42#0 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i3> to <i2>
    %44 = constant %39 {handshake.bb = 4 : ui32, handshake.name = "constant13", value = -4 : i3} : <>, <i3>
    %45 = cmpi ult, %42#1, %44 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i3>
    %46:2 = fork [2] %45 {handshake.bb = 4 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %46#0, %43 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i2>
    sink %falseResult_19 {handshake.name = "sink2"} : <i2>
    %trueResult_20, %falseResult_21 = cond_br %46#1, %37#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %result_22, %index_23 = control_merge [%falseResult_21]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink3"} : <i1>
    %47:2 = fork [2] %result_22 {handshake.bb = 5 : ui32, handshake.name = "fork10"} : <>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %memEnd_1, %memEnd, %0#1 : <>, <>, <>
  }
}

