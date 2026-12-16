module {
  handshake.func @sl_xb(%arg0: memref<8xi32>, %arg1: memref<8xi32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "n", "a_start", "b_start", "start"], resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:6 = fork [6] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg1 : memref<8xi32>] %arg4 (%addressResult_10) %58#1 {connectedBlocks = [1 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i3>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<8xi32>] %arg3 (%25, %addressResult, %dataResult, %addressResult_24) %58#0 {connectedBlocks = [1 : i32, 2 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i3>, !handshake.channel<i32>, !handshake.channel<i3>) -> !handshake.channel<i32>
    %1 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %2 = constant %1 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %3 = constant %0#5 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %4 = addi %arg2, %2 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %5:2 = fork [2] %4 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %6 = cmpi sgt, %5#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %7:5 = fork [5] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %8 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %7#0, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %9 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %10 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = true} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %7#1, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %11 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %12 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %13 = constant %0#2 {handshake.bb = 0 : ui32, handshake.name = "constant11", value = -3 : i3} : <>, <i3>
    %trueResult_4, %falseResult_5 = cond_br %7#2, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    sink %falseResult_5 {handshake.name = "sink1"} : <i3>
    %14 = extui %trueResult_4 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %trueResult_6, %falseResult_7 = cond_br %7#4, %5#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %7#3, %0#4 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %15 = mux %23#0 [%9, %trueResult_28] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %16:3 = fork [3] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %18 = trunci %16#1 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %19 = mux %23#1 [%12, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %20 = mux %23#2 [%14, %trueResult_32] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %22 = mux %23#3 [%trueResult_6, %trueResult_34] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_8, %trueResult_36]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %23:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %24:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %25 = constant %24#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 0 : i32} : <>, <i32>
    %addressResult, %dataResult = store[%18] %21#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i3>, <i32>, <i3>, <i32>
    %addressResult_10, %dataResult_11 = load[%17] %outputs {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i3>, <i32>, <i3>, <i32>
    %28 = cmpi sgt, %dataResult_11, %27 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %29:5 = fork [5] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %29#4, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %29#3, %16#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %29#2, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %29#1, %24#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %29#0, %21#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink3"} : <i32>
    %30 = merge %trueResult_12 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %31 = merge %trueResult_14 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %33 = trunci %32#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %34 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 1 : i3} : <>, <i3>
    %35 = merge %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %result_22, %index_23 = control_merge [%trueResult_18]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink4"} : <i1>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %37 = addi %33, %34 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i3>
    %addressResult_24, %dataResult_25 = load[%37] %outputs_0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i3>, <i32>, <i3>, <i32>
    %38:2 = fork [2] %dataResult_25 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %39 = addi %35, %38#0 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %40 = br %38#1 {handshake.bb = 2 : ui32, handshake.name = "br1"} : <i32>
    %41 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i32>
    %42 = br %30 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %43 = br %32#1 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %44 = br %result_22 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <>
    %45 = mux %50#0 [%falseResult_21, %40] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %50#1 [%falseResult_17, %41] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %50#2 [%falseResult_13, %42] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %49 = mux %50#3 [%falseResult_15, %43] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_26, %index_27 = control_merge [%falseResult_19, %44]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %50:4 = fork [4] %index_27 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %53 = addi %49, %52 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %55 = cmpi slt, %54#1, %48#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %56:5 = fork [5] %55 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %56#4, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink5"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %56#3, %46 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %56#2, %45 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink6"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %56#1, %48#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink7"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %56#0, %result_26 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %57 = mux %index_39 [%11, %falseResult_31] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%falseResult_9, %falseResult_37]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %58:2 = fork [2] %result_38 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %57, %memEnd_1, %memEnd, %0#3 : <i32>, <>, <>, <>
  }
}

