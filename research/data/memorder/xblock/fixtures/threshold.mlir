module {
  handshake.func @threshold(%arg0: !handshake.channel<i32>, %arg1: memref<1000xi32>, %arg2: memref<1000xi32>, %arg3: memref<1000xi32>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["th", "red", "green", "blue", "red_start", "green_start", "blue_start", "start"], resNames = ["red_end", "green_end", "blue_end", "end"]} {
    %0:3 = fork [3] %arg7 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg3 : memref<1000xi32>] %arg6 (%addressResult_6, %19, %addressResult_18, %dataResult_19) %40#2 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg2 : memref<1000xi32>] %arg5 (%addressResult_4, %20, %addressResult_16, %dataResult_17) %40#1 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg1 : memref<1000xi32>] %arg4 (%addressResult, %21, %addressResult_14, %dataResult_15) %40#0 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i10>
    %4 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %6 = mux %10#0 [%3, %trueResult_22] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i10>, <i10>] to <i10>
    %7:4 = fork [4] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i10>
    %8 = mux %10#1 [%4, %trueResult_24] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%5, %trueResult_26]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %addressResult, %dataResult = load[%7#2] %outputs_2 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store3", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %addressResult_4, %dataResult_5 = load[%7#1] %outputs_0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %11 = addi %dataResult, %dataResult_5 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %addressResult_6, %dataResult_7 = load[%7#0] %outputs {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store5", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %12 = addi %11, %dataResult_7 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %13 = cmpi sgt, %12, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %trueResult, %falseResult = cond_br %14#2, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %14#0, %7#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i10>
    %trueResult_10, %falseResult_11 = cond_br %14#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %15 = merge %falseResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %16 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i10>
    %17:4 = fork [4] %16 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i10>
    %result_12, %index_13 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink0"} : <i1>
    %18:5 = fork [5] %result_12 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %19 = constant %18#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %20 = constant %18#1 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %21 = constant %18#2 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %22 = constant %18#4 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 0 : i32} : <>, <i32>
    %23:3 = fork [3] %22 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %addressResult_14, %dataResult_15 = store[%17#2] %23#2 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %addressResult_16, %dataResult_17 = store[%17#1] %23#1 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %addressResult_18, %dataResult_19 = store[%17#0] %23#0 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %24 = br %15 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %25 = br %17#3 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i10>
    %26 = br %18#3 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %27 = mux %31#1 [%trueResult, %24] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %31#0 [%trueResult_8, %25] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i10>, <i10>] to <i10>
    %29 = extui %28 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i10> to <i11>
    %30 = constant %33 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 1 : i11} : <>, <i11>
    %result_20, %index_21 = control_merge [%trueResult_10, %26]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %31:2 = fork [2] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %32 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %33 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %34 = addi %29, %30 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i11>
    %35:2 = fork [2] %34 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i11>
    %36 = trunci %35#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i11> to <i10>
    %37 = constant %32 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1000 : i11} : <>, <i11>
    %38 = cmpi ult, %35#1, %37 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i11>
    %39:3 = fork [3] %38 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %39#0, %36 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i10>
    sink %falseResult_23 {handshake.name = "sink1"} : <i10>
    %trueResult_24, %falseResult_25 = cond_br %39#1, %27 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink2"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %39#2, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %result_28, %index_29 = control_merge [%falseResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_29 {handshake.name = "sink3"} : <i1>
    %40:3 = fork [3] %result_28 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

