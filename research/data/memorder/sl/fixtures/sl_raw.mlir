module {
  handshake.func @sl_raw(%arg0: memref<16xi32>, %arg1: memref<16xi32>, %arg2: memref<16xi32>, %arg3: !handshake.channel<i32>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "c", "n", "a_start", "b_start", "c_start", "start"], resNames = ["out0", "a_end", "b_end", "c_end", "end"]} {
    %0:5 = fork [5] %arg7 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %outputs, %memEnd = mem_controller[%arg2 : memref<16xi32>] %arg6 (%addressResult_12) %36#2 {connectedBlocks = [1 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i4>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg1 : memref<16xi32>] %arg5 (%addressResult) %36#1 {connectedBlocks = [1 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i4>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg0 : memref<16xi32>] %arg4 (%20, %addressResult_10, %dataResult_11, %addressResult_14) %36#0 {connectedBlocks = [1 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i4>, !handshake.channel<i32>, !handshake.channel<i4>) -> !handshake.channel<i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %6 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %7 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %8 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %9 = extui %trueResult_4 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %4#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink1"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %4#2, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %10 = mux %18#0 [%6, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i4>
    %13 = trunci %11#1 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i4>
    %14 = mux %18#1 [%9, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %16 = mux %18#2 [%trueResult_6, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_8, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %18:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %19:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %20 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %24 = addi %15#1, %11#3 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %addressResult, %dataResult = load[%13] %outputs_0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i4>, <i32>, <i4>, <i32>
    %25 = trunci %dataResult {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i4>
    %addressResult_10, %dataResult_11 = store[%25] %24 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load3", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i4>, <i32>, <i4>, <i32>
    %addressResult_12, %dataResult_13 = load[%12] %outputs {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i4>, <i32>, <i4>, <i32>
    %26 = trunci %dataResult_13 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i4>
    %addressResult_14, %dataResult_15 = load[%26] %outputs_2 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i4>, <i32>, <i4>, <i32>
    %27:2 = fork [2] %dataResult_15 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %28 = shli %27#0, %23#1 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %29 = addi %27#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %30 = addi %15#0, %29 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %31 = addi %11#2, %23#0 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %33 = cmpi slt, %32#1, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %34#3, %32#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink2"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %34#2, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %34#1, %17#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink3"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %34#0, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %35 = mux %index_25 [%8, %falseResult_19] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_24, %index_25 = control_merge [%falseResult_9, %falseResult_23]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %36:3 = fork [3] %result_24 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %35, %memEnd_3, %memEnd_1, %memEnd, %0#2 : <i32>, <>, <>, <>, <>
  }
}

