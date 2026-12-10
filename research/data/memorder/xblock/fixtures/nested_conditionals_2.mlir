module {
  handshake.func @nested_conditionals_2(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %outputs, %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%addressResult, %66, %addressResult_16, %dataResult_17) %result_26 {connectedBlocks = [1 : i32, 4 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i7>, !handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %4 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %5 = constant %4 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = 3 : i32} : <>, <i32>
    %6 = shli %1#2, %3 {handshake.bb = 0 : ui32, handshake.name = "shli2"} : <i32>
    %7 = shli %1#1, %5 {handshake.bb = 0 : ui32, handshake.name = "shli3"} : <i32>
    %8 = addi %6, %7 {handshake.bb = 0 : ui32, handshake.name = "addi4"} : <i32>
    %9 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %10 = br %9 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i7>
    %12 = br %1#0 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i32>
    %13 = br %8 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <i32>
    %14 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br6"} : <>
    %15 = mux %19#0 [%11, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i7>
    %17 = mux %19#1 [%12, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %19#2 [%13, %trueResult_22] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%14, %trueResult_24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %addressResult, %dataResult = load[%16#0] %outputs {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %23:3 = fork [3] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %24 = shli %23#0, %22#1 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %25 = cmpi sgt, %23#1, %22#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %26:6 = fork [6] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %trueResult, %falseResult = cond_br %26#5, %17 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %26#4, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %26#0, %16#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i7>
    %trueResult_4, %falseResult_5 = cond_br %26#3, %23#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink0"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %26#2, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %26#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %27 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %28:3 = fork [3] %27 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %29 = merge %trueResult_0 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %30 = merge %trueResult_2 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i7>
    %31 = merge %trueResult_4 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %32 = merge %trueResult_6 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i32>
    %result_10, %index_11 = control_merge [%trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink1"} : <i1>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %34 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 5 : i32} : <>, <i32>
    %37 = cmpi sgt, %28#2, %36 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %38 = shli %31, %34 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i32>
    %39 = addi %32, %28#1 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %40 = select %37[%38, %39] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %41 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %42 = br %28#0 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i32>
    %43 = br %29 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <i32>
    %44 = br %30 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <i7>
    %45 = br %result_10 {handshake.bb = 2 : ui32, handshake.name = "br11"} : <>
    %46 = merge %falseResult {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %47 = merge %falseResult_1 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %49 = merge %falseResult_3 {handshake.bb = 3 : ui32, handshake.name = "merge7"} : <i7>
    %50 = merge %falseResult_7 {handshake.bb = 3 : ui32, handshake.name = "merge8"} : <i32>
    %result_12, %index_13 = control_merge [%falseResult_9]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_13 {handshake.name = "sink2"} : <i1>
    %51 = addi %48#1, %50 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %52 = br %51 {handshake.bb = 3 : ui32, handshake.name = "br12"} : <i32>
    %53 = br %46 {handshake.bb = 3 : ui32, handshake.name = "br13"} : <i32>
    %54 = br %48#0 {handshake.bb = 3 : ui32, handshake.name = "br14"} : <i32>
    %55 = br %49 {handshake.bb = 3 : ui32, handshake.name = "br15"} : <i7>
    %56 = br %result_12 {handshake.bb = 3 : ui32, handshake.name = "br16"} : <>
    %57 = mux %64#1 [%41, %52] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = mux %64#2 [%42, %53] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = mux %64#3 [%43, %54] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = mux %64#0 [%44, %55] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i7>, <i7>] to <i7>
    %61:2 = fork [2] %60 {handshake.bb = 4 : ui32, handshake.name = "fork9"} : <i7>
    %62 = extui %61#1 {handshake.bb = 4 : ui32, handshake.name = "extui3"} : <i7> to <i8>
    %63 = constant %70 {handshake.bb = 4 : ui32, handshake.name = "constant6", value = 1 : i8} : <>, <i8>
    %result_14, %index_15 = control_merge [%45, %56]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %64:4 = fork [4] %index_15 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i1>
    %65:2 = fork [2] %result_14 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <>
    %66 = constant %65#0 {handshake.bb = 4 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %67 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %68 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = 3 : i32} : <>, <i32>
    %70 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %71 = addi %57, %69 {dynamatic.predict = {location = "end", marker = 0 : i32, type = "", values = ""}, dynamatic.predict.result_idx = 0 : i32, handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i32>
    %addressResult_16, %dataResult_17 = store[%61#0] %71 {handshake.bb = 4 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i7>, <i32>, <i7>, <i32>
    %72 = addi %62, %63 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i8>
    %73:2 = fork [2] %72 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i8>
    %74 = trunci %73#0 {handshake.bb = 4 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %75 = constant %67 {handshake.bb = 4 : ui32, handshake.name = "constant13", value = 100 : i8} : <>, <i8>
    %76 = cmpi ult, %73#1, %75 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i8>
    %77:4 = fork [4] %76 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %77#0, %74 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i7>
    sink %falseResult_19 {handshake.name = "sink3"} : <i7>
    %trueResult_20, %falseResult_21 = cond_br %77#1, %58 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink4"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %77#2, %59 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink5"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %77#3, %65#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %result_26, %index_27 = control_merge [%falseResult_25]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_27 {handshake.name = "sink6"} : <i1>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

