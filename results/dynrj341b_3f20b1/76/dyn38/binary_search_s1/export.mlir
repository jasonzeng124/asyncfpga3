module {
  handshake.func @binary_search(%arg0: !handshake.channel<i32>, %arg1: memref<101xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["search", "a", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 4 : ui32], "1" = [2 : ui32, 1 : ui32]}>, resNames = ["out0", "a_end", "end"]} {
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
    %17 = constant %21 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i8} : <>, <i8>
    %18 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %20 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %21 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %22 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i8>
    %23 = addi %22, %17 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i8>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i8>
    %25:2 = fork [2] %24 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i8>
    %26 = trunci %25#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %27 = constant %20 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 101 : i8} : <>, <i8>
    %28 = cmpi ult, %25#1, %27 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %29:4 = fork [4] %28 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %29#0, %26 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i7>
    sink %falseResult_5 {handshake.name = "sink1"} : <i7>
    %30 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %29#1, %30 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %29#2, %19#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %31 = constant %19#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %29#3, %31 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i1>
    sink %trueResult_10 {handshake.name = "sink2"} : <i1>
    %32 = extsi %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i1> to <i8>
    %33 = mux %35#0 [%14, %32] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i8>, <i8>] to <i8>
    %34 = mux %35#1 [%trueResult_0, %falseResult_7] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_12, %index_13 = control_merge [%trueResult_2, %falseResult_9]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %35:2 = fork [2] %index_13 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %36:2 = fork [2] %result_12 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %37 = constant %36#0 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %38 = extui %37 {handshake.bb = 4 : ui32, handshake.name = "extui5"} : <i1> to <i7>
    %39 = mux %47#1 [%38, %trueResult_26] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i7>, <i7>] to <i7>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer9"} : <i7>
    %41:2 = fork [2] %40 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i7>
    %42 = mux %47#2 [%34, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer11"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer12"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %46 = mux %47#0 [%33, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i8>, <i8>] to <i8>
    %result_14, %index_15 = control_merge [%36#1, %trueResult_32]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %47:3 = fork [3] %index_15 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %addressResult_16, %dataResult_17 = load[%41#0] %outputs#1 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i7>, <i32>, <i7>, <i32>
    %48 = cmpi eq, %dataResult_17, %45#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i32>
    %49:4 = fork [4] %48 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i1>
    %50 = buffer %41#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer10"} : <i7>
    %trueResult_18, %falseResult_19 = cond_br %49#1, %50 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    %51 = extui %trueResult_18 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i7> to <i8>
    %52 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer13"} : <i8>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer14"} : <i8>
    %trueResult_20, %falseResult_21 = cond_br %49#0, %53 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    %54 = buffer %result_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer15"} : <>
    %trueResult_22, %falseResult_23 = cond_br %49#3, %54 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %49#2, %45#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink3"} : <i32>
    %55 = buffer %falseResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <i32>
    %56 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i8>
    %57 = extui %falseResult_19 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i7> to <i8>
    %58 = constant %62 {handshake.bb = 5 : ui32, handshake.name = "constant14", value = 2 : i8} : <>, <i8>
    %59 = buffer %falseResult_23, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <>
    %60:2 = fork [2] %59 {handshake.bb = 5 : ui32, handshake.name = "fork14"} : <>
    %61 = source {handshake.bb = 5 : ui32, handshake.name = "source2"} : <>
    %62 = source {handshake.bb = 5 : ui32, handshake.name = "source3"} : <>
    %63 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i8>
    %64 = addi %63, %58 {handshake.bb = 5 : ui32, handshake.name = "addi1"} : <i8>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer20"} : <i8>
    %66:2 = fork [2] %65 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <i8>
    %67 = trunci %66#0 {handshake.bb = 5 : ui32, handshake.name = "trunci1"} : <i8> to <i7>
    %68 = constant %61 {handshake.bb = 5 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %69 = cmpi ult, %66#1, %68 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i8>
    %70:5 = fork [5] %69 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %70#0, %67 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i7>
    sink %falseResult_27 {handshake.name = "sink5"} : <i7>
    %trueResult_28, %falseResult_29 = cond_br %70#2, %55 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink6"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %70#1, %56 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    %trueResult_32, %falseResult_33 = cond_br %70#3, %60#1 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %71 = constant %60#0 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %trueResult_34, %falseResult_35 = cond_br %70#4, %71 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_34 {handshake.name = "sink7"} : <i1>
    %72 = extsi %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "extsi1"} : <i1> to <i8>
    %73 = mux %77#1 [%51, %72] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i8>, <i8>] to <i8>
    %74 = mux %77#0 [%trueResult_20, %falseResult_31] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i8>, <i8>] to <i8>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer22"} : <i8>
    %76:2 = fork [2] %75 {handshake.bb = 6 : ui32, handshake.name = "fork17"} : <i8>
    %result_36, %index_37 = control_merge [%trueResult_22, %falseResult_33]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %77:2 = fork [2] %index_37 {handshake.bb = 6 : ui32, handshake.name = "fork18"} : <i1>
    %78 = source {handshake.bb = 6 : ui32, handshake.name = "source4"} : <>
    %79 = constant %78 {handshake.bb = 6 : ui32, handshake.name = "constant17", value = -1 : i8} : <>, <i8>
    %80 = cmpi eq, %76#1, %79 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i8>
    %81 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer21"} : <i8>
    %82 = select %80[%81, %76#0] {handshake.bb = 6 : ui32, handshake.name = "select1"} : <i1>, <i8>
    %83 = extsi %82 {handshake.bb = 6 : ui32, handshake.name = "extsi2"} : <i8> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %83, %memEnd, %0#1 : <i32>, <>, <>
  }
}

