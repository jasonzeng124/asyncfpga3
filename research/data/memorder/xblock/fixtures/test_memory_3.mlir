module {
  handshake.func @test_memory_3(%arg0: memref<4xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:4 = fork [4] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %outputs, %memEnd = mem_controller[%arg0 : memref<4xi32>] %arg2 (%addressResult, %20, %addressResult_12, %dataResult_13) %result_22 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %6 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %7 = mux %12#0 [%6, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = mux %12#1 [%trueResult_0, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_20]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %addressResult, %dataResult = load[%9] %outputs {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i2>, <i32>, <i2>, <i32>
    %13 = cmpi eq, %dataResult, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %14#2, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %14#1, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %14#0, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %15 = merge %trueResult_4 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %16 = merge %trueResult_6 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %18 = trunci %17#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %result_10, %index_11 = control_merge [%trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink2"} : <i1>
    %19:3 = fork [3] %result_10 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %20 = constant %19#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %21 = constant %19#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 0 : i32} : <>, <i32>
    %addressResult_12, %dataResult_13 = store[%18] %21 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i2>, <i32>, <i2>, <i32>
    %22 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br1"} : <i32>
    %23 = br %17#1 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %24 = br %19#1 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <>
    %25 = mux %28#0 [%falseResult_5, %22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %26:2 = fork [2] %25 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %27 = mux %28#1 [%falseResult_7, %23] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_9, %24]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %28:2 = fork [2] %index_15 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %29 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %30 = constant %29 {handshake.bb = 3 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %31 = addi %27, %30 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %33 = cmpi slt, %32#1, %26#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %34:3 = fork [3] %33 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %34#2, %32#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink3"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %34#1, %26#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %34#0, %result_14 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %result_22, %index_23 = control_merge [%falseResult_3, %falseResult_21]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %index_23 {handshake.name = "sink5"} : <i1>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

