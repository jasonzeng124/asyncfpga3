module {
  handshake.func @path_profiling(%arg0: memref<20xi32>, %arg1: memref<20xi32>, %arg2: memref<20xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "var", "a_start", "b_start", "var_start", "start"], resNames = ["a_end", "b_end", "var_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg2 : memref<20xi32>] %arg5 (%addressResult, %addressResult_14) %63#2 {connectedBlocks = [1 : i32, 4 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i5>, !handshake.channel<i5>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %memEnd_0 = mem_controller[%arg1 : memref<20xi32>] %arg4 (%41, %addressResult_22, %dataResult_23, %48, %addressResult_26, %dataResult_27) %63#1 {connectedBlocks = [5 : i32, 6 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> ()
    %memEnd_1 = mem_controller[%arg0 : memref<20xi32>] %arg3 (%18, %addressResult_6, %dataResult_7, %25, %addressResult_10, %dataResult_11) %63#0 {connectedBlocks = [2 : i32, 3 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant19", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br6"} : <>
    %5 = mux %index [%3, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%4, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %addressResult, %dataResult = load[%6#0] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i5>, <i32>, <i5>, <i32>
    %9 = trunci %dataResult {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %10 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = true} : <>, <i1>
    %11 = andi %9, %10 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %12 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = false} : <>, <i1>
    %13 = cmpi eq, %11, %12 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i1>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %14#0, %6#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    %trueResult_2, %falseResult_3 = cond_br %14#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %15 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i5>
    %16:2 = fork [2] %15 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %result_4, %index_5 = control_merge [%trueResult_2]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_5 {handshake.name = "sink0"} : <i1>
    %17:3 = fork [3] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <>
    %18 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %19 = constant %17#2 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %addressResult_6, %dataResult_7 = store[%16#0] %19 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i5>, <i32>, <i5>, <i32>
    %20 = br %16#1 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i5>
    %21 = br %17#1 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %22 = merge %falseResult {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i5>
    %23:2 = fork [2] %22 {handshake.bb = 3 : ui32, handshake.name = "fork5"} : <i5>
    %result_8, %index_9 = control_merge [%falseResult_3]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_9 {handshake.name = "sink1"} : <i1>
    %24:3 = fork [3] %result_8 {handshake.bb = 3 : ui32, handshake.name = "fork6"} : <>
    %25 = constant %24#0 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %26 = constant %24#2 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 3 : i32} : <>, <i32>
    %addressResult_10, %dataResult_11 = store[%23#0] %26 {handshake.bb = 3 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i5>, <i32>, <i5>, <i32>
    %27 = br %23#1 {handshake.bb = 3 : ui32, handshake.name = "br9"} : <i5>
    %28 = br %24#1 {handshake.bb = 3 : ui32, handshake.name = "br10"} : <>
    %29 = mux %index_13 [%20, %27] {handshake.bb = 4 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %30:2 = fork [2] %29 {handshake.bb = 4 : ui32, handshake.name = "fork7"} : <i5>
    %result_12, %index_13 = control_merge [%21, %28]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %31 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %32 = constant %31 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 3 : i32} : <>, <i32>
    %33 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %34 = constant %33 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 0 : i32} : <>, <i32>
    %addressResult_14, %dataResult_15 = load[%30#0] %outputs#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i5>, <i32>, <i5>, <i32>
    %35 = remsi %dataResult_15, %32 {handshake.bb = 4 : ui32, handshake.name = "remsi0"} : <i32>
    %36 = cmpi eq, %35, %34 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 4 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %37#0, %30#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_18, %falseResult_19 = cond_br %37#1, %result_12 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %38 = merge %trueResult_16 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i5>
    %39:2 = fork [2] %38 {handshake.bb = 5 : ui32, handshake.name = "fork9"} : <i5>
    %result_20, %index_21 = control_merge [%trueResult_18]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_21 {handshake.name = "sink2"} : <i1>
    %40:3 = fork [3] %result_20 {handshake.bb = 5 : ui32, handshake.name = "fork10"} : <>
    %41 = constant %40#0 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %42 = constant %40#2 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %addressResult_22, %dataResult_23 = store[%39#0] %42 {handshake.bb = 5 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store5", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i5>, <i32>, <i5>, <i32>
    %43 = br %39#1 {handshake.bb = 5 : ui32, handshake.name = "br11"} : <i5>
    %44 = br %40#1 {handshake.bb = 5 : ui32, handshake.name = "br12"} : <>
    %45 = merge %falseResult_17 {handshake.bb = 6 : ui32, handshake.name = "merge3"} : <i5>
    %46:2 = fork [2] %45 {handshake.bb = 6 : ui32, handshake.name = "fork11"} : <i5>
    %result_24, %index_25 = control_merge [%falseResult_19]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_25 {handshake.name = "sink3"} : <i1>
    %47:3 = fork [3] %result_24 {handshake.bb = 6 : ui32, handshake.name = "fork12"} : <>
    %48 = constant %47#0 {handshake.bb = 6 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %49 = constant %47#2 {handshake.bb = 6 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %addressResult_26, %dataResult_27 = store[%46#0] %49 {handshake.bb = 6 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i5>, <i32>, <i5>, <i32>
    %50 = br %46#1 {handshake.bb = 6 : ui32, handshake.name = "br13"} : <i5>
    %51 = br %47#1 {handshake.bb = 6 : ui32, handshake.name = "br14"} : <>
    %52 = mux %index_29 [%43, %50] {handshake.bb = 7 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %53 = extui %52 {handshake.bb = 7 : ui32, handshake.name = "extui7"} : <i5> to <i6>
    %54 = constant %56 {handshake.bb = 7 : ui32, handshake.name = "constant22", value = 1 : i6} : <>, <i6>
    %result_28, %index_29 = control_merge [%44, %51]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %55 = source {handshake.bb = 7 : ui32, handshake.name = "source4"} : <>
    %56 = source {handshake.bb = 7 : ui32, handshake.name = "source5"} : <>
    %57 = addi %53, %54 {handshake.bb = 7 : ui32, handshake.name = "addi0"} : <i6>
    %58:2 = fork [2] %57 {handshake.bb = 7 : ui32, handshake.name = "fork13"} : <i6>
    %59 = trunci %58#0 {handshake.bb = 7 : ui32, handshake.name = "trunci1"} : <i6> to <i5>
    %60 = constant %55 {handshake.bb = 7 : ui32, handshake.name = "constant23", value = 20 : i6} : <>, <i6>
    %61 = cmpi ult, %58#1, %60 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i6>
    %62:2 = fork [2] %61 {handshake.bb = 7 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %62#0, %59 {handshake.bb = 7 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink4"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %62#1, %result_28 {handshake.bb = 7 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %result_34, %index_35 = control_merge [%falseResult_33]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_35 {handshake.name = "sink5"} : <i1>
    %63:3 = fork [3] %result_34 {handshake.bb = 8 : ui32, handshake.name = "fork15"} : <>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %memEnd_1, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

