module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%88, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %360#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%89, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %360#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%90, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %360#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer97"} : <i32>
    %4 = mux %14#0 [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = buffer %14#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %8 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer98"} : <i32>
    %9 = mux %7 [%arg0, %8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %14#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %11 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer99"} : <i32>
    %12 = mux %10 [%arg1, %11] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer100"} : <>
    %result, %index = control_merge [%0#2, %13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %15:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %16 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %17 = extui %16 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %18 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %19 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %20 = mux %86#0 [%17, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %22:8 = fork [8] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %23 = extui %22#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %24 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %25 = buffer %22#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %26 = buffer %25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %27 = extui %26 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %28 = buffer %22#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %29 = buffer %28, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %30 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %31 = buffer %22#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %32 = buffer %31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %33 = extui %32 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %34 = extui %22#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %35 = extui %22#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %36 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %37 = extui %22#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %38 = constant %93 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %39 = buffer %86#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %40 = mux %39 [%18, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %43:7 = fork [7] %42 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %44 = buffer %86#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %45 = mux %44 [%19, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %48:7 = fork [7] %47 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %49 = mux %86#9 [%6#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = mux %86#1 [%6#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %54 = extui %53#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %55:8 = fork [8] %54 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %56 = mux %86#2 [%6#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %60 = extui %59#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %61:8 = fork [8] %60 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %62 = mux %86#3 [%6#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %66 = extui %65#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %67:8 = fork [8] %66 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %68 = mux %86#4 [%6#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %71:2 = fork [2] %70 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %72 = extui %71#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %73:8 = fork [8] %72 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %74 = mux %86#5 [%6#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %77 = buffer %76#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %78 = extui %77 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %79:8 = fork [8] %78 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %80 = mux %86#6 [%6#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %84 = extui %83#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %85:8 = fork [8] %84 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%15#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %86:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %87:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %88 = constant %87#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %89 = constant %87#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %90 = constant %87#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %91 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %92 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %93 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %94 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %95 = constant %94 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %96:6 = fork [6] %95 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %98 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %99:12 = fork [12] %98 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %100 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %101 = constant %100 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %102:12 = fork [12] %101 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %103 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %104 = constant %103 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %105:12 = fork [12] %104 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %106 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %107 = constant %106 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %108:12 = fork [12] %107 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %109 = shli %55#0, %108#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %111 = shli %55#1, %105#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %113 = addi %110, %112 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %114 = shli %55#2, %102#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %115 = trunci %114 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %116 = shli %55#3, %99#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %118 = addi %115, %117 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %119 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %120 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %121 = addi %119, %120 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %122 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i10>
    %123 = buffer %122, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i10>
    %124 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %125 = addi %124, %123 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%125] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %126 = subi %dataResult, %43#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %127 = muli %126, %48#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %128 = shrsi %127, %96#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %129 = shli %61#0, %108#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %131 = shli %61#1, %105#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %132 = trunci %131 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %133 = addi %130, %132 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %134 = shli %61#2, %102#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %135 = trunci %134 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %136 = shli %61#3, %99#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %137 = trunci %136 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %138 = addi %135, %137 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %139 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %140 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i10>
    %141 = addi %139, %140 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %142 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i10>
    %143 = buffer %142, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i10>
    %144 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i10>
    %145 = buffer %144, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %146 = addi %145, %143 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_6, %dataResult_7 = store[%146] %128 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %147 = shli %67#0, %108#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %149 = shli %67#1, %105#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %150 = trunci %149 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %151 = addi %148, %150 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %152 = shli %67#2, %102#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %153 = trunci %152 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %154 = shli %67#3, %99#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %155 = trunci %154 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %156 = addi %153, %155 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %157 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %158 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %159 = addi %157, %158 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %161 = addi %160, %27 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%161] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %162 = subi %dataResult_9, %43#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %163 = muli %162, %48#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %164 = shrsi %163, %96#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %165 = shli %73#0, %108#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %166 = trunci %165 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %167 = shli %73#1, %105#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %168 = trunci %167 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %169 = addi %166, %168 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %170 = shli %73#2, %102#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %171 = trunci %170 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %172 = shli %73#3, %99#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %173 = trunci %172 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %174 = addi %171, %173 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %175 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i10>
    %176 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i10>
    %177 = addi %175, %176 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i10>
    %179 = addi %178, %30 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %180 = buffer %179, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i10>
    %addressResult_10, %dataResult_11 = store[%180] %164 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %181 = shli %79#0, %108#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %182 = trunci %181 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %183 = shli %79#1, %105#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %184 = trunci %183 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %185 = addi %182, %184 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %186 = shli %79#2, %102#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %187 = trunci %186 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %188 = shli %79#3, %99#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %189 = trunci %188 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %190 = addi %187, %189 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %191 = buffer %185, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i10>
    %192 = buffer %190, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i10>
    %193 = addi %191, %192 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i10>
    %195 = addi %194, %33 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %196 = buffer %195, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %addressResult_12, %dataResult_13 = load[%196] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %197 = subi %dataResult_13, %43#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %198 = muli %197, %48#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %199 = shrsi %198, %96#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %200 = shli %85#0, %108#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %201 = trunci %200 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %202 = shli %85#1, %105#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %203 = trunci %202 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %204 = addi %201, %203 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %205 = shli %85#2, %102#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %206 = trunci %205 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %207 = shli %85#3, %99#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %208 = trunci %207 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %209 = addi %206, %208 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %210 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i10>
    %211 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i10>
    %212 = addi %210, %211 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %213 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i10>
    %214 = buffer %213, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i10>
    %215 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i10>
    %216 = buffer %215, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i10>
    %217 = addi %216, %214 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%217] %199 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %218 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i6>
    %219 = addi %218, %38 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i6>
    %221:6 = fork [6] %220 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %222 = extui %221#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %223 = extui %221#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %224 = extui %221#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %225 = extui %221#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %226 = extui %221#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %227 = extui %221#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %228 = shli %55#4, %108#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %229 = trunci %228 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %230 = shli %55#5, %105#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %231 = trunci %230 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %232 = addi %229, %231 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %233 = shli %55#6, %102#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %234 = trunci %233 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %235 = shli %55#7, %99#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %236 = trunci %235 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %237 = addi %234, %236 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %238 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i10>
    %239 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i10>
    %240 = addi %238, %239 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i10>
    %242 = addi %241, %222 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%242] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %243 = subi %dataResult_17, %43#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %244 = muli %243, %48#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %245 = shrsi %244, %96#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %246 = shli %61#4, %108#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %247 = trunci %246 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %248 = shli %61#5, %105#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %249 = trunci %248 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %250 = addi %247, %249 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %251 = shli %61#6, %102#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %252 = trunci %251 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %253 = shli %61#7, %99#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %254 = trunci %253 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %255 = addi %252, %254 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %256 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i10>
    %257 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i10>
    %258 = addi %256, %257 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %259 = buffer %223, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i10>
    %260 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i10>
    %261 = addi %260, %259 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %262 = buffer %261, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i10>
    %addressResult_18, %dataResult_19 = store[%262] %245 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %263 = shli %67#4, %108#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %264 = trunci %263 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %265 = shli %67#5, %105#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %266 = trunci %265 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %267 = addi %264, %266 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %268 = shli %67#6, %102#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %269 = trunci %268 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %270 = shli %67#7, %99#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %271 = trunci %270 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %272 = addi %269, %271 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %273 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i10>
    %274 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i10>
    %275 = addi %273, %274 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i10>
    %277 = addi %276, %224 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%277] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %278 = subi %dataResult_21, %43#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %279 = muli %278, %48#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %280 = shrsi %279, %96#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %281 = shli %73#4, %108#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %282 = trunci %281 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %283 = shli %73#5, %105#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %284 = trunci %283 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %285 = addi %282, %284 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %286 = shli %73#6, %102#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %287 = trunci %286 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %288 = shli %73#7, %99#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %289 = trunci %288 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %290 = addi %287, %289 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %291 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i10>
    %292 = buffer %290, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i10>
    %293 = addi %291, %292 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i10>
    %295 = addi %294, %225 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %296 = buffer %295, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i10>
    %addressResult_22, %dataResult_23 = store[%296] %280 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %297 = shli %79#4, %108#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %298 = trunci %297 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %299 = shli %79#5, %105#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %300 = trunci %299 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %301 = addi %298, %300 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %302 = shli %79#6, %102#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %303 = trunci %302 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %304 = shli %79#7, %99#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %305 = trunci %304 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %306 = addi %303, %305 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %307 = buffer %301, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i10>
    %308 = buffer %306, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i10>
    %309 = addi %307, %308 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i10>
    %311 = addi %310, %226 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%311] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %312 = subi %dataResult_25, %43#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %313 = muli %312, %48#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %314 = shrsi %313, %96#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %315 = shli %85#4, %108#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %316 = trunci %315 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %317 = shli %85#5, %105#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %318 = trunci %317 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %319 = addi %316, %318 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %320 = shli %85#6, %102#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %321 = trunci %320 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %322 = shli %85#7, %99#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %323 = trunci %322 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %324 = addi %321, %323 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %325 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i10>
    %326 = buffer %324, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i10>
    %327 = addi %325, %326 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i10>
    %329 = addi %328, %227 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %330 = buffer %329, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i10>
    %addressResult_26, %dataResult_27 = store[%330] %314 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %331 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i6>
    %332 = addi %331, %36 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %333 = buffer %332, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i6>
    %334:2 = fork [2] %333 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %335 = buffer %334#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i6>
    %336 = trunci %335 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %337 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %338 = cmpi ult, %334#1, %337 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i1>
    %340:11 = fork [11] %339 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %340#0, %336 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %341 = buffer %340#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %341, %43#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %342 = buffer %340#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %342, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %343 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %344 = buffer %343, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %340#3, %344 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %340#10, %53#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %340#9, %59#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %340#8, %65#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %340#7, %71#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %345 = buffer %76#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %340#6, %345 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %340#5, %83#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %346 = buffer %87#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <>
    %trueResult_46, %falseResult_47 = cond_br %340#4, %346 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %347 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <>
    %348 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %349 = constant %348 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %350 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %351 = constant %350 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %352 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i32>
    %353 = addi %352, %351 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %355:2 = fork [2] %354 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %356 = cmpi ne, %355#1, %349 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %357:4 = fork [4] %356 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %357#3, %355#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %358 = buffer %357#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %358, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %359 = buffer %357#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %359, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %357#0, %347 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %360:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

