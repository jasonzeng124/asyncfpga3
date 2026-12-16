module {
  handshake.func @test_smallbound(%arg0: memref<4xi32>, %arg1: memref<2xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "y", "x_start", "y_start", "start"], resNames = ["x_end", "y_end", "end"]} {
    %0:3 = fork [3] %arg4 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg1 : memref<2xi32>] %arg3 (%addressResult) %53#1 {connectedBlocks = [2 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i1>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<4xi32>] %arg2 (%26, %addressResult_4, %addressResult_6, %dataResult_7) %53#0 {connectedBlocks = [2 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i2>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %4 = mux %index [%2, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i1>, <i1>] to <i1>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i1>
    %result, %index = control_merge [%3, %trueResult_20]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %8 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i1>
    %9 = br %5#2 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i1>
    %10 = br %5#0 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i1>
    %11 = br %5#1 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i1>
    %12 = br %6#1 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <>
    %13 = mux %24#3 [%8, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i1>, <i1>] to <i1>
    %14:2 = fork [2] %13 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i1>
    %15 = extui %14#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i2>
    %16 = extui %14#1 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i2>
    %17 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 1 : i2} : <>, <i2>
    %18 = mux %24#2 [%9, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %19 = mux %24#0 [%10, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %20:2 = fork [2] %19 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %21 = mux %24#1 [%11, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i1>, <i1>] to <i1>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %23 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i64>
    %result_2, %index_3 = control_merge [%12, %trueResult_14]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %24:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %25:3 = fork [3] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %26 = constant %25#1 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i64} : <>, <i64>
    %addressResult, %dataResult = load[%20#0] %outputs {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i1>, <i32>, <i1>, <i32>
    %31 = constant %25#0 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 0 : i2} : <>, <i2>
    %addressResult_4, %dataResult_5 = load[%31] %outputs_0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i2>, <i32>, <i2>, <i32>
    %32 = addi %dataResult, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %33 = shli %23, %30 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %34 = trunci %33 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i2>
    %35 = addi %34, %15 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i2>
    %addressResult_6, %dataResult_7 = store[%35] %32 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load1", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i2>, <i32>, <i2>, <i32>
    %36 = addi %16, %17 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i2>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %38 = trunci %37#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i2> to <i1>
    %39 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -2 : i2} : <>, <i2>
    %40 = cmpi ult, %37#1, %39 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i2>
    %41:5 = fork [5] %40 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult, %falseResult = cond_br %41#0, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %41#3, %18 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %41#1, %20#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    sink %falseResult_11 {handshake.name = "sink1"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %41#2, %22#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %falseResult_13 {handshake.name = "sink2"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %41#4, %25#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %42 = merge %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i1>
    %43 = extui %42 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i1> to <i2>
    %44 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i2} : <>, <i2>
    %result_16, %index_17 = control_merge [%falseResult_15]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_17 {handshake.name = "sink3"} : <i1>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %47 = addi %43, %44 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i2>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i2>
    %49 = trunci %48#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i2> to <i1>
    %50 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = -2 : i2} : <>, <i2>
    %51 = cmpi ult, %48#1, %50 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i2>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %52#0, %49 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %falseResult_19 {handshake.name = "sink4"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %52#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %result_22, %index_23 = control_merge [%falseResult_21]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink5"} : <i1>
    %53:2 = fork [2] %result_22 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_1, %memEnd, %0#1 : <>, <>, <>
  }
}

