module {
  handshake.func @au_it(%arg0: memref<8xi32>, %arg1: memref<8xi32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "n", "a_start", "b_start", "start"], resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:4 = fork [4] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %outputs, %memEnd = mem_controller[%arg1 : memref<8xi32>] %arg4 (%addressResult) %59#1 {connectedBlocks = [1 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i3>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<8xi32>] %arg3 (%18, %addressResult_6, %dataResult_7, %addressResult_20) %59#0 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i3>, !handshake.channel<i32>, !handshake.channel<i3>) -> !handshake.channel<i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %8:2 = fork [2] %7 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink0"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %9 = mux %16#0 [%8#0, %trueResult_24] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %12 = trunci %10#1 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %13 = mux %16#1 [%8#1, %trueResult_26] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14:4 = fork [4] %13 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %15 = mux %16#2 [%trueResult_2, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_30]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %17:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %18 = constant %17#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 5 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 3 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 0 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%12] %outputs {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i3>, <i32>, <i3>, <i32>
    %27:4 = fork [4] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %28 = trunci %27#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %29 = muli %27#1, %14#3 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %30 = addi %29, %24 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %31 = subi %27#2, %14#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %32 = muli %30, %31 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %33 = addi %14#1, %22 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %34 = muli %32, %33 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %35 = addi %34, %20 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %addressResult_6, %dataResult_7 = store[%11] %35 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i3>, <i32>, <i3>, <i32>
    %36 = cmpi sgt, %27#3, %26 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %37:5 = fork [5] %36 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %37#4, %15 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %37#3, %10#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %37#2, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %37#0, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i3>
    sink %falseResult_15 {handshake.name = "sink1"} : <i3>
    %trueResult_16, %falseResult_17 = cond_br %37#1, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %38 = merge %trueResult_8 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %39 = merge %trueResult_10 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %40 = merge %trueResult_12 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %41 = merge %trueResult_14 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i3>
    %result_18, %index_19 = control_merge [%trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink2"} : <i1>
    %addressResult_20, %dataResult_21 = load[%41] %outputs_0 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i3>, <i32>, <i3>, <i32>
    %42 = addi %40, %dataResult_21 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %43 = br %42 {handshake.bb = 2 : ui32, handshake.name = "br1"} : <i32>
    %44 = br %38 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %45 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %46 = br %result_18 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <>
    %47 = mux %51#0 [%falseResult_13, %43] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = mux %51#1 [%falseResult_9, %44] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %50 = mux %51#2 [%falseResult_11, %45] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_22, %index_23 = control_merge [%falseResult_17, %46]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %51:3 = fork [3] %index_23 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %54 = addi %50, %53 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %56 = cmpi slt, %55#1, %49#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %57:4 = fork [4] %56 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %57#3, %55#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink3"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %57#2, %47 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %57#1, %49#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink4"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %57#0, %result_22 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %58 = mux %index_33 [%6, %falseResult_27] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%falseResult_5, %falseResult_31]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %59:2 = fork [2] %result_32 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %58, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

