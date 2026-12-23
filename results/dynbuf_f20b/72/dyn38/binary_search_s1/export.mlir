module {
  handshake.func @binary_search(%arg0: !handshake.channel<i32>, %arg1: memref<101xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["search", "a", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 4 : ui32], "1" = [2 : ui32, 1 : ui32]}>, resNames = ["out0", "a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<101xi32>] %arg2 (%addressResult, %addressResult_16) %result_36 {connectedBlocks = [1 : i32, 4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i7>
    %3 = mux %10#0 [%2, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i7>
    %5:2 = fork [2] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %6 = mux %10#1 [%arg0, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_8]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %addressResult, %dataResult = load[%5#0] %outputs#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %11 = cmpi eq, %dataResult, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %13 = buffer %5#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i7>
    %trueResult, %falseResult = cond_br %12#0, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i7>
    %14 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i7> to <i8>
    %trueResult_0, %falseResult_1 = cond_br %12#2, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %15 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_2, %falseResult_3 = cond_br %12#1, %15 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %16 = extui %falseResult {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i7> to <i8>
    %17 = constant %20 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i8} : <>, <i8>
    %18:2 = fork [2] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %19 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %20 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %21 = addi %16, %17 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i8>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i8>
    %23 = trunci %22#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %24 = constant %19 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 101 : i8} : <>, <i8>
    %25 = cmpi ult, %22#1, %24 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %26:4 = fork [4] %25 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %26#0, %23 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i7>
    sink %falseResult_5 {handshake.name = "sink1"} : <i7>
    %trueResult_6, %falseResult_7 = cond_br %26#1, %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %26#2, %18#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %27 = constant %18#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %26#3, %27 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i1>
    sink %trueResult_10 {handshake.name = "sink2"} : <i1>
    %28 = extsi %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i1> to <i8>
    %29 = mux %31#0 [%14, %28] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i8>, <i8>] to <i8>
    %30 = mux %31#1 [%trueResult_0, %falseResult_7] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_12, %index_13 = control_merge [%trueResult_2, %falseResult_9]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %31:2 = fork [2] %index_13 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %32:2 = fork [2] %result_12 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %33 = constant %32#0 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %34 = extui %33 {handshake.bb = 4 : ui32, handshake.name = "extui5"} : <i1> to <i7>
    %35 = mux %43#1 [%34, %trueResult_26] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i7>, <i7>] to <i7>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i7>
    %37:2 = fork [2] %36 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i7>
    %38 = mux %43#2 [%30, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %42 = mux %43#0 [%29, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i8>, <i8>] to <i8>
    %result_14, %index_15 = control_merge [%32#1, %trueResult_32]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %43:3 = fork [3] %index_15 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %addressResult_16, %dataResult_17 = load[%37#0] %outputs#1 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i7>, <i32>, <i7>, <i32>
    %44 = cmpi eq, %dataResult_17, %41#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i1>
    %46 = buffer %37#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i7>
    %trueResult_18, %falseResult_19 = cond_br %45#1, %46 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    %47 = extui %trueResult_18 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i7> to <i8>
    %48 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i8>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i8>
    %trueResult_20, %falseResult_21 = cond_br %45#0, %49 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    %50 = buffer %result_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <>
    %trueResult_22, %falseResult_23 = cond_br %45#3, %50 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %45#2, %41#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink3"} : <i32>
    %51 = extui %falseResult_19 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i7> to <i8>
    %52 = constant %55 {handshake.bb = 5 : ui32, handshake.name = "constant14", value = 2 : i8} : <>, <i8>
    %53:2 = fork [2] %falseResult_23 {handshake.bb = 5 : ui32, handshake.name = "fork14"} : <>
    %54 = source {handshake.bb = 5 : ui32, handshake.name = "source2"} : <>
    %55 = source {handshake.bb = 5 : ui32, handshake.name = "source3"} : <>
    %56 = addi %51, %52 {handshake.bb = 5 : ui32, handshake.name = "addi1"} : <i8>
    %57:2 = fork [2] %56 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <i8>
    %58 = trunci %57#0 {handshake.bb = 5 : ui32, handshake.name = "trunci1"} : <i8> to <i7>
    %59 = constant %54 {handshake.bb = 5 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %60 = cmpi ult, %57#1, %59 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i8>
    %61:5 = fork [5] %60 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %61#0, %58 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i7>
    sink %falseResult_27 {handshake.name = "sink5"} : <i7>
    %trueResult_28, %falseResult_29 = cond_br %61#2, %falseResult_25 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink6"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %61#1, %falseResult_21 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    %trueResult_32, %falseResult_33 = cond_br %61#3, %53#1 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %62 = constant %53#0 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %trueResult_34, %falseResult_35 = cond_br %61#4, %62 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_34 {handshake.name = "sink7"} : <i1>
    %63 = extsi %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "extsi1"} : <i1> to <i8>
    %64 = mux %67#1 [%47, %63] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i8>, <i8>] to <i8>
    %65 = mux %67#0 [%trueResult_20, %falseResult_31] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i8>, <i8>] to <i8>
    %66:2 = fork [2] %65 {handshake.bb = 6 : ui32, handshake.name = "fork17"} : <i8>
    %result_36, %index_37 = control_merge [%trueResult_22, %falseResult_33]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %67:2 = fork [2] %index_37 {handshake.bb = 6 : ui32, handshake.name = "fork18"} : <i1>
    %68 = source {handshake.bb = 6 : ui32, handshake.name = "source4"} : <>
    %69 = constant %68 {handshake.bb = 6 : ui32, handshake.name = "constant17", value = -1 : i8} : <>, <i8>
    %70 = cmpi eq, %66#1, %69 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i8>
    %71 = select %70[%64, %66#0] {handshake.bb = 6 : ui32, handshake.name = "select1"} : <i1>, <i8>
    %72 = extsi %71 {handshake.bb = 6 : ui32, handshake.name = "extsi2"} : <i8> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %72, %memEnd, %0#1 : <i32>, <>, <>
  }
}

