module {
  handshake.func @binary_search(%arg0: !handshake.channel<i32>, %arg1: memref<101xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["search", "a", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 4 : ui32], "1" = [2 : ui32, 1 : ui32]}>, resNames = ["out0", "a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<101xi32>] %arg2 (%addressResult, %addressResult_16) %result_36 {connectedBlocks = [1 : i32, 4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i7>
    %3 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i7>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i7>
    %5 = mux %17#0 [%2, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i7>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %8 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %10 = mux %17#1 [%arg0, %9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %14 = buffer %trueResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <>
    %result, %index = control_merge [%0#2, %15]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %addressResult, %dataResult = load[%7#0] %outputs#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %18 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i32>
    %20 = cmpi eq, %19, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i1>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i1>
    %23:3 = fork [3] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %24 = buffer %7#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i7>
    %trueResult, %falseResult = cond_br %23#0, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i7>
    %25 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i7> to <i8>
    %26 = buffer %13#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %23#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %27 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <>
    %trueResult_2, %falseResult_3 = cond_br %23#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %28 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i32>
    %30 = buffer %falseResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i7>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i7>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i7> to <i8>
    %33 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i8} : <>, <i8>
    %34 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %40 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i8>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i8>
    %42 = addi %41, %33 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i8>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i8>
    %44 = trunci %43#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %45 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 101 : i8} : <>, <i8>
    %46 = buffer %43#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i8>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i8>
    %48 = cmpi ult, %47, %45 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i1>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i1>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %52 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i7>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i7>
    %trueResult_4, %falseResult_5 = cond_br %51#0, %53 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i7>
    sink %falseResult_5 {handshake.name = "sink1"} : <i7>
    %54 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %51#1, %55 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %51#2, %37#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %56 = constant %37#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %51#3, %56 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i1>
    sink %trueResult_10 {handshake.name = "sink2"} : <i1>
    %57 = extsi %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i1> to <i8>
    %58 = mux %61#0 [%25, %57] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i8>, <i8>] to <i8>
    %59 = mux %61#1 [%trueResult_0, %falseResult_7] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_12, %index_13 = control_merge [%trueResult_2, %falseResult_9]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60 = buffer %index_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i1>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %62:2 = fork [2] %result_12 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %63 = constant %62#0 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %64 = extui %63 {handshake.bb = 4 : ui32, handshake.name = "extui5"} : <i1> to <i7>
    %65 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i7>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i7>
    %67 = mux %83#1 [%64, %66] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i7>, <i7>] to <i7>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer0"} : <i7>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer1"} : <i7>
    %70:2 = fork [2] %69 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i7>
    %71 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i32>
    %73 = mux %83#2 [%59, %72] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %77 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i8>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i8>
    %79 = mux %83#0 [%58, %78] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i8>, <i8>] to <i8>
    %80 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <>
    %result_14, %index_15 = control_merge [%62#1, %81]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %82 = buffer %index_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i1>
    %83:3 = fork [3] %82 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %addressResult_16, %dataResult_17 = load[%70#0] %outputs#1 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i7>, <i32>, <i7>, <i32>
    %84 = buffer %dataResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i32>
    %85 = cmpi eq, %84, %76#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i1>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i1>
    %88:4 = fork [4] %87 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i1>
    %89 = buffer %70#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer2"} : <i7>
    %trueResult_18, %falseResult_19 = cond_br %88#1, %89 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    %90 = extui %trueResult_18 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i7> to <i8>
    %91 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i8>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <i8>
    %trueResult_20, %falseResult_21 = cond_br %88#0, %92 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    %93 = buffer %result_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_22, %falseResult_23 = cond_br %88#3, %93 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %94 = buffer %76#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %88#2, %94 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink3"} : <i32>
    %95 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i32>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i32>
    %97 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <i8>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i8>
    %99 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i7>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <i7>
    %101 = extui %100 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i7> to <i8>
    %102 = constant %108 {handshake.bb = 5 : ui32, handshake.name = "constant14", value = 2 : i8} : <>, <i8>
    %103 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer26"} : <>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer27"} : <>
    %106:2 = fork [2] %105 {handshake.bb = 5 : ui32, handshake.name = "fork14"} : <>
    %107 = source {handshake.bb = 5 : ui32, handshake.name = "source2"} : <>
    %108 = source {handshake.bb = 5 : ui32, handshake.name = "source3"} : <>
    %109 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer24"} : <i8>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer25"} : <i8>
    %111 = addi %110, %102 {handshake.bb = 5 : ui32, handshake.name = "addi1"} : <i8>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer28"} : <i8>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer29"} : <i8>
    %114:2 = fork [2] %113 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <i8>
    %115 = buffer %114#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer30"} : <i8>
    %116 = trunci %115 {handshake.bb = 5 : ui32, handshake.name = "trunci1"} : <i8> to <i7>
    %117 = constant %107 {handshake.bb = 5 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %118 = cmpi ult, %114#1, %117 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i8>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer31"} : <i1>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer32"} : <i1>
    %121:5 = fork [5] %120 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %121#0, %116 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i7>
    sink %falseResult_27 {handshake.name = "sink5"} : <i7>
    %122 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i32>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %121#2, %123 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink6"} : <i32>
    %124 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer22"} : <i8>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer23"} : <i8>
    %trueResult_30, %falseResult_31 = cond_br %121#1, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    %trueResult_32, %falseResult_33 = cond_br %121#3, %106#1 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %126 = constant %106#0 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %trueResult_34, %falseResult_35 = cond_br %121#4, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_34 {handshake.name = "sink7"} : <i1>
    %127 = extsi %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "extsi1"} : <i1> to <i8>
    %128 = mux %134#1 [%90, %127] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i8>, <i8>] to <i8>
    %129 = mux %134#0 [%trueResult_20, %falseResult_31] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i8>, <i8>] to <i8>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer78"} : <i8>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer79"} : <i8>
    %132:2 = fork [2] %131 {handshake.bb = 6 : ui32, handshake.name = "fork17"} : <i8>
    %result_36, %index_37 = control_merge [%trueResult_22, %falseResult_33]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %133 = buffer %index_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer80"} : <i1>
    %134:2 = fork [2] %133 {handshake.bb = 6 : ui32, handshake.name = "fork18"} : <i1>
    %135 = source {handshake.bb = 6 : ui32, handshake.name = "source4"} : <>
    %136 = constant %135 {handshake.bb = 6 : ui32, handshake.name = "constant17", value = -1 : i8} : <>, <i8>
    %137 = cmpi eq, %132#1, %136 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i8>
    %138 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer76"} : <i8>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer77"} : <i8>
    %140 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer81"} : <i1>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer82"} : <i1>
    %142 = select %141[%139, %132#0] {handshake.bb = 6 : ui32, handshake.name = "select1"} : <i1>, <i8>
    %143 = extsi %142 {handshake.bb = 6 : ui32, handshake.name = "extsi2"} : <i8> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %143, %memEnd, %0#1 : <i32>, <>, <>
  }
}

