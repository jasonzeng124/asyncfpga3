module {
  handshake.func @test_memory_8(%arg0: memref<4xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:4 = fork [4] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %outputs:3, %memEnd = mem_controller[%arg0 : memref<4xi32>] %arg2 (%addressResult, %addressResult_4, %32, %addressResult_14, %addressResult_16, %dataResult_17, %addressResult_18, %dataResult_19) %result_28 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i2>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -2 : i2} : <>, <i2>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i2>
    sink %falseResult {handshake.name = "sink0"} : <i2>
    %6 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i2> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %7 = mux %14#0 [%6, %trueResult_22] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %10 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -1 : i2} : <>, <i2>
    %11 = trunci %8#1 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %12 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = -2 : i2} : <>, <i2>
    %13 = mux %14#1 [%trueResult_0, %trueResult_24] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_26]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -5 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %19 = addi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i2>
    %addressResult, %dataResult = load[%19] %outputs#0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store3", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i2>, <i32>, <i2>, <i32>
    %20 = addi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i2>
    %addressResult_4, %dataResult_5 = load[%20] %outputs#1 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i2>, <i32>, <i2>, <i32>
    %21 = addi %dataResult, %dataResult_5 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %22 = cmpi sgt, %21, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %23#2, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %23#1, %8#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %23#0, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %24 = merge %trueResult_6 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %25 = merge %trueResult_8 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %26:4 = fork [4] %25 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %27 = trunci %26#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %28 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = -1 : i2} : <>, <i2>
    %29 = trunci %26#1 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %30 = trunci %26#2 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %result_12, %index_13 = control_merge [%trueResult_10]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink2"} : <i1>
    %31:3 = fork [3] %result_12 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %32 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %33 = constant %31#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 0 : i32} : <>, <i32>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %addressResult_14, %dataResult_15 = load[%30] %outputs#2 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store3", loopDepth : 0, distance : 0, isActive : false}, {dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i2>, <i32>, <i2>, <i32>
    %35 = addi %27, %28 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i2>
    %addressResult_16, %dataResult_17 = store[%35] %dataResult_15 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load2", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i2>, <i32>, <i2>, <i32>
    %addressResult_18, %dataResult_19 = store[%29] %33 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store3", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load1", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i2>, <i32>, <i2>, <i32>
    %36 = br %24 {handshake.bb = 2 : ui32, handshake.name = "br1"} : <i32>
    %37 = br %26#3 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %38 = br %31#1 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <>
    %39 = mux %42#0 [%falseResult_7, %36] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %40:2 = fork [2] %39 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %41 = mux %42#1 [%falseResult_9, %37] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%falseResult_11, %38]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %42:2 = fork [2] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i1>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %45 = addi %41, %44 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %47 = cmpi slt, %46#1, %40#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %48:3 = fork [3] %47 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %48#2, %46#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink3"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %48#1, %40#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink4"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %48#0, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %result_28, %index_29 = control_merge [%falseResult_3, %falseResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %index_29 {handshake.name = "sink5"} : <i1>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

