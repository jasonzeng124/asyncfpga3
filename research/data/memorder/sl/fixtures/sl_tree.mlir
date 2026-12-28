module {
  handshake.func @sl_tree(%arg0: memref<8xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "n", "a_start", "start"], resNames = ["out0", "a_end", "end"]} {
    %0:6 = fork [6] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<8xi32>] %arg2 (%28, %addressResult, %dataResult, %addressResult_8, %addressResult_10) %result_22 {connectedBlocks = [1 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i3>, !handshake.channel<i32>, !handshake.channel<i3>, !handshake.channel<i3>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %2 = constant %1 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -2 : i32} : <>, <i32>
    %3 = constant %0#5 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %4 = addi %arg1, %2 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %5:2 = fork [2] %4 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %6 = cmpi sgt, %5#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %7:5 = fork [5] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %10 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant9", value = true} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %7#1, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %11 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %12 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %13 = constant %0#2 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = -3 : i3} : <>, <i3>
    %trueResult_2, %falseResult_3 = cond_br %7#2, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i3>
    sink %falseResult_3 {handshake.name = "sink1"} : <i3>
    %14 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %7#4, %5#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink2"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %7#3, %0#4 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %15 = mux %26#0 [%9, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %16:4 = fork [4] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %18 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 2 : i3} : <>, <i3>
    %19 = trunci %16#1 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %20 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i3} : <>, <i3>
    %21 = trunci %16#2 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %22 = mux %26#1 [%12, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %23 = mux %26#2 [%14, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %24 = mux %26#3 [%trueResult_4, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%trueResult_6, %trueResult_20]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %26:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %27:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %28 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %32 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %addressResult, %dataResult = store[%21] %23 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load1", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i3>, <i32>, <i3>, <i32>
    %34 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i3>
    %addressResult_8, %dataResult_9 = load[%34] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i3>, <i32>, <i3>, <i32>
    %35:2 = fork [2] %dataResult_9 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %36 = shli %35#0, %33#1 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %37 = addi %35#1, %36 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %38 = addi %22, %37 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %39 = addi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i3>
    %addressResult_10, %dataResult_11 = load[%39] %outputs#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i3>, <i32>, <i3>, <i32>
    %40 = addi %16#3, %33#0 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %42 = cmpi slt, %41#1, %25#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %43:5 = fork [5] %42 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %43#4, %41#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink3"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %43#3, %38 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %43#2, %dataResult_11 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink4"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %43#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %43#0, %27#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %44 = mux %index_23 [%11, %falseResult_15] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_22, %index_23 = control_merge [%falseResult_7, %falseResult_21]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %44, %memEnd, %0#3 : <i32>, <>, <>
  }
}

