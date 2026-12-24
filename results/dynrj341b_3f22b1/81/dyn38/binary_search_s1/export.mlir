module {
  handshake.func @binary_search(%arg0: !handshake.channel<i32>, %arg1: memref<101xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["search", "a", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [5 : ui32, 4 : ui32], "1" = [2 : ui32, 1 : ui32]}>, resNames = ["out0", "a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<101xi32>] %arg2 (%addressResult, %addressResult_16) %result_36 {connectedBlocks = [1 : i32, 4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i7>
    %3 = mux %11#0 [%2, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i7>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i7>
    %6:2 = fork [2] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %7 = mux %11#1 [%arg0, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_8]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %addressResult, %dataResult = load[%6#0] %outputs#0 {handshake.bb = 1 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %12 = cmpi eq, %dataResult, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %14 = buffer %6#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i7>
    %trueResult, %falseResult = cond_br %13#0, %14 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i7>
    %15 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i7> to <i8>
    %trueResult_0, %falseResult_1 = cond_br %13#2, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %16 = buffer %result, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <>
    %trueResult_2, %falseResult_3 = cond_br %13#1, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %17 = buffer %falseResult_1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %18 = extui %falseResult {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i7> to <i8>
    %19 = constant %24 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i8} : <>, <i8>
    %20 = buffer %falseResult_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %23 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %24 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %25 = addi %18, %19 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i8>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i8>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i8>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i8>
    %29 = trunci %28#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %30 = constant %23 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 101 : i8} : <>, <i8>
    %31 = cmpi ult, %28#1, %30 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %32:4 = fork [4] %31 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %32#0, %29 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i7>
    sink %falseResult_5 {handshake.name = "sink1"} : <i7>
    %trueResult_6, %falseResult_7 = cond_br %32#1, %17 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %32#2, %22#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %33 = constant %22#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %32#3, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i1>
    sink %trueResult_10 {handshake.name = "sink2"} : <i1>
    %34 = extsi %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i1> to <i8>
    %35 = mux %37#0 [%15, %34] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i8>, <i8>] to <i8>
    %36 = mux %37#1 [%trueResult_0, %falseResult_7] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_12, %index_13 = control_merge [%trueResult_2, %falseResult_9]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %37:2 = fork [2] %index_13 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i1>
    %38:2 = fork [2] %result_12 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %39 = constant %38#0 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %40 = extui %39 {handshake.bb = 4 : ui32, handshake.name = "extui5"} : <i1> to <i7>
    %41 = mux %48#1 [%40, %trueResult_26] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i7>, <i7>] to <i7>
    %42:2 = fork [2] %41 {handshake.bb = 4 : ui32, handshake.name = "fork10"} : <i7>
    %43 = mux %48#2 [%36, %trueResult_28] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer3"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer4"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i32>
    %47 = mux %48#0 [%35, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i8>, <i8>] to <i8>
    %result_14, %index_15 = control_merge [%38#1, %trueResult_32]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %48:3 = fork [3] %index_15 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i1>
    %49 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer0"} : <i7>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer1"} : <i7>
    %addressResult_16, %dataResult_17 = load[%50] %outputs#1 {handshake.bb = 4 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i7>, <i32>, <i7>, <i32>
    %51 = cmpi eq, %dataResult_17, %46#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i32>
    %52:4 = fork [4] %51 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i1>
    %53 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer2"} : <i7>
    %trueResult_18, %falseResult_19 = cond_br %52#1, %53 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    %54 = extui %trueResult_18 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i7> to <i8>
    %55 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer5"} : <i8>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer6"} : <i8>
    %trueResult_20, %falseResult_21 = cond_br %52#0, %56 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i8>
    %57 = buffer %result_14, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_22, %falseResult_23 = cond_br %52#3, %57 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_24, %falseResult_25 = cond_br %52#2, %46#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_24 {handshake.name = "sink3"} : <i32>
    %58 = buffer %falseResult_21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer8"} : <i8>
    %59 = extui %falseResult_19 {handshake.bb = 5 : ui32, handshake.name = "extui7"} : <i7> to <i8>
    %60 = constant %65 {handshake.bb = 5 : ui32, handshake.name = "constant14", value = 2 : i8} : <>, <i8>
    %61 = buffer %falseResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer9"} : <>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer10"} : <>
    %63:2 = fork [2] %62 {handshake.bb = 5 : ui32, handshake.name = "fork14"} : <>
    %64 = source {handshake.bb = 5 : ui32, handshake.name = "source2"} : <>
    %65 = source {handshake.bb = 5 : ui32, handshake.name = "source3"} : <>
    %66 = addi %59, %60 {handshake.bb = 5 : ui32, handshake.name = "addi1"} : <i8>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i8>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i8>
    %69:2 = fork [2] %68 {handshake.bb = 5 : ui32, handshake.name = "fork15"} : <i8>
    %70 = trunci %69#0 {handshake.bb = 5 : ui32, handshake.name = "trunci1"} : <i8> to <i7>
    %71 = constant %64 {handshake.bb = 5 : ui32, handshake.name = "constant15", value = 101 : i8} : <>, <i8>
    %72 = cmpi ult, %69#1, %71 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i8>
    %73:5 = fork [5] %72 {handshake.bb = 5 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %73#0, %70 {handshake.bb = 5 : ui32, handshake.name = "cond_br15"} : <i1>, <i7>
    sink %falseResult_27 {handshake.name = "sink5"} : <i7>
    %74 = buffer %falseResult_25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %73#2, %74 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink6"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %73#1, %58 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <i8>
    %trueResult_32, %falseResult_33 = cond_br %73#3, %63#1 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %75 = constant %63#0 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %trueResult_34, %falseResult_35 = cond_br %73#4, %75 {handshake.bb = 5 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    sink %trueResult_34 {handshake.name = "sink7"} : <i1>
    %76 = extsi %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "extsi1"} : <i1> to <i8>
    %77 = mux %80#1 [%54, %76] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i8>, <i8>] to <i8>
    %78 = mux %80#0 [%trueResult_20, %falseResult_31] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i1>, [<i8>, <i8>] to <i8>
    %79:2 = fork [2] %78 {handshake.bb = 6 : ui32, handshake.name = "fork17"} : <i8>
    %result_36, %index_37 = control_merge [%trueResult_22, %falseResult_33]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %80:2 = fork [2] %index_37 {handshake.bb = 6 : ui32, handshake.name = "fork18"} : <i1>
    %81 = source {handshake.bb = 6 : ui32, handshake.name = "source4"} : <>
    %82 = constant %81 {handshake.bb = 6 : ui32, handshake.name = "constant17", value = -1 : i8} : <>, <i8>
    %83 = cmpi eq, %79#1, %82 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i8>
    %84 = select %83[%77, %79#0] {handshake.bb = 6 : ui32, handshake.name = "select1"} : <i1>, <i8>
    %85 = extsi %84 {handshake.bb = 6 : ui32, handshake.name = "extsi2"} : <i8> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %85, %memEnd, %0#1 : <i32>, <>, <>
  }
}

