module {
  handshake.func @wrap_if(%arg0: memref<100xi32>, %arg1: memref<100xi32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "c", "a_start", "b_start", "start"], resNames = ["a_end", "b_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg1 : memref<100xi32>] %arg4 (%26, %addressResult_9, %dataResult_10) %68#1 {connectedBlocks = [2 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg0 : memref<100xi32>] %arg3 (%addressResult, %49, %addressResult_13, %dataResult_14) %68#0 {connectedBlocks = [1 : i32, 3 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i7>, !handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i1> to <i7>
    %4 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %6 = mux %9#0 [%3, %trueResult_15] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %8 = mux %9#1 [%4, %trueResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%5, %trueResult_19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%7#0] %outputs {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %14:3 = fork [3] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = shli %14#0, %11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %16 = addi %14#1, %15 {dynamatic.predict = {location = "start", marker = 0 : i32, type = "int", values = "[3,-4,5]"}, dynamatic.predict.result_idx = 0 : i32, handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %17 = cmpi sgt, %14#2, %13 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %18:4 = fork [4] %17 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %trueResult, %falseResult = cond_br %18#3, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_1, %falseResult_2 = cond_br %18#0, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i7>
    %trueResult_3, %falseResult_4 = cond_br %18#2, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_5, %falseResult_6 = cond_br %18#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %19 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %20:2 = fork [2] %19 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %21 = merge %trueResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i7>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %23 = merge %trueResult_3 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %result_7, %index_8 = control_merge [%trueResult_5]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_8 {handshake.name = "sink0"} : <i1>
    %25:2 = fork [2] %result_7 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %26 = constant %25#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 3 : i32} : <>, <i32>
    %31 = addi %24#1, %20#1 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %33 = shli %32#1, %28 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i32>
    %34 = shli %32#0, %30 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i32>
    %35 = addi %33, %34 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %addressResult_9, %dataResult_10 = store[%22#0] %35 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %36 = br %24#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %37 = br %20#0 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %38 = br %22#1 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i7>
    %39 = br %25#1 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %40 = mux %47#1 [%falseResult_4, %36] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %47#2 [%falseResult, %37] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %43 = mux %47#0 [%falseResult_2, %38] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i7>, <i7>] to <i7>
    %44:2 = fork [2] %43 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i7>
    %45 = extui %44#1 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i7> to <i8>
    %46 = constant %52#0 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i8} : <>, <i8>
    %result_11, %index_12 = control_merge [%falseResult_6, %39]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %47:3 = fork [3] %index_12 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %48:2 = fork [2] %result_11 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <>
    %49 = constant %48#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    %53 = constant %52#1 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %56 = subi %40, %42#1 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = shli %57#2, %53 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i32>
    %59 = shli %57#1, %55 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i32>
    %60 = addi %58, %59 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %61 = addi %57#0, %60 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %addressResult_13, %dataResult_14 = store[%44#0] %61 {handshake.bb = 3 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i7>, <i32>, <i7>, <i32>
    %62 = addi %45, %46 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i8>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i8>
    %64 = trunci %63#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %65 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 100 : i8} : <>, <i8>
    %66 = cmpi ult, %63#1, %65 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i8>
    %67:3 = fork [3] %66 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %67#0, %64 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i7>
    sink %falseResult_16 {handshake.name = "sink1"} : <i7>
    %trueResult_17, %falseResult_18 = cond_br %67#1, %42#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_18 {handshake.name = "sink2"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %67#2, %48#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %result_21, %index_22 = control_merge [%falseResult_20]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_22 {handshake.name = "sink3"} : <i1>
    %68:2 = fork [2] %result_21 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_0, %memEnd, %0#1 : <>, <>, <>
  }
}

