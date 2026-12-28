module {
  handshake.func @jacobi_1d_imper(%arg0: memref<100xi32>, %arg1: memref<100xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["A", "B", "A_start", "B_start", "start"], resNames = ["A_end", "B_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg1 : memref<100xi32>] %arg3 (%19, %addressResult_8, %dataResult_9, %addressResult_18) %67#1 {connectedBlocks = [2 : i32, 3 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>, !handshake.channel<i7>) -> !handshake.channel<i32>
    %outputs_0:3, %memEnd_1 = mem_controller[%arg0 : memref<100xi32>] %arg2 (%addressResult, %addressResult_4, %addressResult_6, %47, %addressResult_20, %dataResult_21) %67#0 {connectedBlocks = [2 : i32, 3 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant13", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i1> to <i2>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %5 = mux %index [%3, %trueResult_30] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i2>, <i2>] to <i2>
    %result, %index = control_merge [%4, %trueResult_32]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %8 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i1>
    %9 = extui %8 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i7>
    %10 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i2>
    %11 = br %6#1 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <>
    %12 = mux %17#1 [%9, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i7>, <i7>] to <i7>
    %13:5 = fork [5] %12 {handshake.bb = 2 : ui32, handshake.name = "fork2"} : <i7>
    %14 = extui %13#4 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i7> to <i8>
    %15 = constant %18#1 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 1 : i8} : <>, <i8>
    %16 = mux %17#0 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i2>, <i2>] to <i2>
    %result_2, %index_3 = control_merge [%11, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i1>
    %18:6 = fork [6] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <>
    %19 = constant %18#3 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %21 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %22 = constant %18#5 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %23 = constant %21 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i7} : <>, <i7>
    %24 = addi %13#0, %23 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%24] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %addressResult_4, %dataResult_5 = load[%13#3] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i7>, <i32>, <i7>, <i32>
    %25 = addi %dataResult, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %26 = constant %18#0 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 1 : i7} : <>, <i7>
    %27 = addi %13#1, %26 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %addressResult_6, %dataResult_7 = load[%27] %outputs_0#2 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i32>, <i7>, <i32>
    %28 = addi %25, %dataResult_7 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %30 = shli %29#1, %22 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %31 = addi %29#0, %30 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i32>
    %addressResult_8, %dataResult_9 = store[%13#2] %31 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i7>, <i32>, <i7>, <i32>
    %32 = addi %14, %15 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i8>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i8>
    %34 = trunci %33#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %35 = constant %20 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 99 : i8} : <>, <i8>
    %36 = cmpi ult, %33#1, %35 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i8>
    %37:4 = fork [4] %36 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult, %falseResult = cond_br %37#0, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_10, %falseResult_11 = cond_br %37#1, %16 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i2>
    %trueResult_12, %falseResult_13 = cond_br %37#2, %18#4 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %38 = constant %18#2 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %37#3, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    sink %trueResult_14 {handshake.name = "sink1"} : <i1>
    %39 = extui %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i1> to <i7>
    %40 = mux %45#1 [%39, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i7>, <i7>] to <i7>
    %41:3 = fork [3] %40 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i7>
    %42 = extui %41#2 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i7> to <i8>
    %43 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i8} : <>, <i8>
    %44 = mux %45#0 [%falseResult_11, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i2>, <i2>] to <i2>
    %result_16, %index_17 = control_merge [%falseResult_13, %trueResult_26]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %45:2 = fork [2] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i1>
    %46:2 = fork [2] %result_16 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %47 = constant %46#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %addressResult_18, %dataResult_19 = load[%41#1] %outputs {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i7>, <i32>, <i7>, <i32>
    %addressResult_20, %dataResult_21 = store[%41#0] %dataResult_19 {handshake.bb = 3 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load1", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i7>, <i32>, <i7>, <i32>
    %50 = addi %42, %43 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i8>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i8>
    %52 = trunci %51#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i8> to <i7>
    %53 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 99 : i8} : <>, <i8>
    %54 = cmpi ult, %51#1, %53 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i8>
    %55:3 = fork [3] %54 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %55#0, %52 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i7>
    sink %falseResult_23 {handshake.name = "sink2"} : <i7>
    %trueResult_24, %falseResult_25 = cond_br %55#1, %44 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %55#2, %46#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %56 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge0"} : <i2>
    %57 = extui %56 {handshake.bb = 4 : ui32, handshake.name = "extui10"} : <i2> to <i3>
    %58 = constant %60 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 1 : i3} : <>, <i3>
    %result_28, %index_29 = control_merge [%falseResult_27]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_29 {handshake.name = "sink3"} : <i1>
    %59 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %60 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %61 = addi %57, %58 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i3>
    %62:2 = fork [2] %61 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i3>
    %63 = trunci %62#0 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i3> to <i2>
    %64 = constant %59 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 3 : i3} : <>, <i3>
    %65 = cmpi ult, %62#1, %64 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i3>
    %66:2 = fork [2] %65 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %66#0, %63 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    sink %falseResult_31 {handshake.name = "sink4"} : <i2>
    %trueResult_32, %falseResult_33 = cond_br %66#1, %result_28 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %result_34, %index_35 = control_merge [%falseResult_33]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_35 {handshake.name = "sink5"} : <i1>
    %67:2 = fork [2] %result_34 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %memEnd_1, %memEnd, %0#1 : <>, <>, <>
  }
}

