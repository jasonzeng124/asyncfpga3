module {
  handshake.func @nested_conditionals_1(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%addressResult, %60, %addressResult_14, %dataResult_15) %result_22 {connectedBlocks = [1 : i32, 4 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i7>, !handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i7>
    %4 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %6 = mux %9#0 [%3, %trueResult_16] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %8 = mux %9#1 [%4, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%5, %trueResult_20]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 8 : i32} : <>, <i32>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 2 : i32} : <>, <i32>
    %addressResult, %dataResult = load[%7#0] %outputs {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %14:3 = fork [3] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %15 = addi %14#0, %13 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %16 = cmpi sgt, %14#1, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %17:5 = fork [5] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %trueResult, %falseResult = cond_br %17#4, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %17#0, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i7>
    %trueResult_2, %falseResult_3 = cond_br %17#3, %15 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %17#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %trueResult_6, %falseResult_7 = cond_br %17#1, %14#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_6 {handshake.name = "sink0"} : <i32>
    %18 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %19:3 = fork [3] %18 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %20 = merge %trueResult_0 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i7>
    %21 = merge %trueResult_2 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %result_8, %index_9 = control_merge [%trueResult_4]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_9 {handshake.name = "sink1"} : <i1>
    %23 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 5 : i32} : <>, <i32>
    %27 = cmpi sgt, %19#2, %26 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %28 = shli %22#1, %24 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %29 = addi %22#0, %19#1 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %30 = select %27[%28, %29] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %31 = br %30 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %32 = br %19#0 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %33 = br %20 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i7>
    %34 = br %result_8 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <>
    %35 = merge %falseResult {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %36:3 = fork [3] %35 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i32>
    %37 = merge %falseResult_1 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i7>
    %38 = merge %falseResult_7 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %39 = merge %falseResult_3 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_5]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink2"} : <i1>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = -1 : i32} : <>, <i32>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %44 = cmpi eq, %36#2, %43 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %45 = addi %38, %41 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %46 = muli %39, %36#1 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %47 = select %44[%45, %46] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %48 = br %47 {handshake.bb = 3 : ui32, handshake.name = "br10"} : <i32>
    %49 = br %36#0 {handshake.bb = 3 : ui32, handshake.name = "br11"} : <i32>
    %50 = br %37 {handshake.bb = 3 : ui32, handshake.name = "br12"} : <i7>
    %51 = br %result_10 {handshake.bb = 3 : ui32, handshake.name = "br13"} : <>
    %52 = mux %58#1 [%31, %48] {handshake.bb = 4 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = mux %58#2 [%32, %49] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = mux %58#0 [%33, %50] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i7>, <i7>] to <i7>
    %55:2 = fork [2] %54 {handshake.bb = 4 : ui32, handshake.name = "fork8"} : <i7>
    %56 = extui %55#1 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i7> to <i8>
    %57 = constant %64 {handshake.bb = 4 : ui32, handshake.name = "constant4", value = 1 : i8} : <>, <i8>
    %result_12, %index_13 = control_merge [%34, %51]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %58:3 = fork [3] %index_13 {handshake.bb = 4 : ui32, handshake.name = "fork9"} : <i1>
    %59:2 = fork [2] %result_12 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <>
    %60 = constant %59#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %61 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %62 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %63 = constant %62 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 3 : i32} : <>, <i32>
    %64 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %65 = addi %52, %63 {dynamatic.predict = {location = "end", marker = 0 : i32, type = "", values = ""}, dynamatic.predict.result_idx = 0 : i32, handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i32>
    %addressResult_14, %dataResult_15 = store[%55#0] %65 {handshake.bb = 4 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %66 = addi %56, %57 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i8>
    %67:2 = fork [2] %66 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i8>
    %68 = trunci %67#0 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %69 = constant %61 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = 100 : i8} : <>, <i8>
    %70 = cmpi ult, %67#1, %69 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i8>
    %71:3 = fork [3] %70 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %71#0, %68 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i7>
    sink %falseResult_17 {handshake.name = "sink3"} : <i7>
    %trueResult_18, %falseResult_19 = cond_br %71#1, %53 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %71#2, %59#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %result_22, %index_23 = control_merge [%falseResult_21]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink5"} : <i1>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

