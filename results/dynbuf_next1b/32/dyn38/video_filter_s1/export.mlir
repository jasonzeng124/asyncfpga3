module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%85, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %335#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%86, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %335#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%87, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %335#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = mux %13#0 [%2, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i32>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = buffer %13#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i1>
    %8 = mux %7 [%arg0, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %13#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i1>
    %10 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <i32>
    %12 = mux %9 [%arg1, %11] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_54]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %14 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %17 = constant %16#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %18 = extui %17 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %19 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %21 = mux %83#0 [%18, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %22:8 = fork [8] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %23 = buffer %22#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %24 = extui %23 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %25 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %26 = extui %22#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %27 = buffer %22#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %28 = extui %27 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %29 = extui %22#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %30 = extui %22#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %31 = buffer %22#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %33 = constant %89 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %34 = extui %22#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %35 = constant %90 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %36 = buffer %83#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %37 = buffer %36, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %39 = mux %38 [%20, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %40:7 = fork [7] %39 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %41 = buffer %83#8, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %42 = mux %41 [%12, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %45:7 = fork [7] %44 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %46 = mux %83#9 [%6#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %83#1 [%6#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %51 = extui %50#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %52:8 = fork [8] %51 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %53 = mux %83#2 [%6#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %57 = extui %56#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %58:8 = fork [8] %57 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %59 = mux %83#3 [%6#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %63 = extui %62#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %64:8 = fork [8] %63 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %65 = mux %83#4 [%6#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %69 = extui %68#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %70:8 = fork [8] %69 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %71 = mux %83#5 [%6#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %75 = extui %74#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %76:8 = fork [8] %75 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %77 = mux %83#6 [%6#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %81 = extui %80#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %82:8 = fork [8] %81 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%16#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %83:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %84:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %85 = constant %84#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %86 = constant %84#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %87 = constant %84#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %88 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %89 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %90 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %91 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %92 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %93:6 = fork [6] %92 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %94 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %95 = constant %94 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %96:12 = fork [12] %95 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %98 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %99:12 = fork [12] %98 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %100 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %101 = constant %100 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %102:12 = fork [12] %101 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %103 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %104 = constant %103 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %105:12 = fork [12] %104 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %106 = shli %52#0, %105#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %107 = trunci %106 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %108 = shli %52#1, %102#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %110 = addi %107, %109 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %111 = shli %52#2, %99#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %113 = shli %52#3, %96#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %115 = addi %112, %114 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %116 = addi %110, %115 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %117 = addi %116, %24 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%117] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %118 = subi %dataResult, %40#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %119 = buffer %118, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %120 = muli %119, %45#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %121 = shrsi %120, %93#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %122 = shli %58#0, %105#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %124 = shli %58#1, %102#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %127 = shli %58#2, %99#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %129 = shli %58#3, %96#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %131 = addi %128, %130 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %132 = addi %126, %131 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %133 = buffer %25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i10>
    %134 = addi %132, %133 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %136 = buffer %135, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %addressResult_6, %dataResult_7 = store[%137] %121 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %138 = shli %64#0, %105#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %140 = shli %64#1, %102#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %142 = addi %139, %141 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %143 = shli %64#2, %99#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %144 = trunci %143 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %145 = shli %64#3, %96#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %147 = addi %144, %146 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %148 = addi %142, %147 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %149 = buffer %26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i10>
    %150 = addi %148, %149 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%150] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %151 = subi %dataResult_9, %40#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %154 = muli %153, %45#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %155 = shrsi %154, %93#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %156 = shli %70#0, %105#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %157 = trunci %156 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %158 = shli %70#1, %102#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %159 = trunci %158 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %160 = addi %157, %159 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %161 = shli %70#2, %99#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %163 = shli %70#3, %96#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %164 = trunci %163 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %165 = addi %162, %164 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %166 = addi %160, %165 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %167 = addi %166, %28 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %168 = buffer %167, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %addressResult_10, %dataResult_11 = store[%168] %155 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %169 = shli %76#0, %105#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %170 = trunci %169 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %171 = shli %76#1, %102#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %173 = addi %170, %172 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %174 = shli %76#2, %99#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %175 = trunci %174 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %176 = shli %76#3, %96#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %178 = addi %175, %177 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %179 = addi %173, %178 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %180 = buffer %29, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i10>
    %181 = addi %179, %180 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %addressResult_12, %dataResult_13 = load[%183] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %184 = buffer %40#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %185 = subi %dataResult_13, %184 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %186 = muli %185, %45#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %187 = shrsi %186, %93#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %188 = shli %82#0, %105#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %189 = trunci %188 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %190 = shli %82#1, %102#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %191 = trunci %190 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %192 = addi %189, %191 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %193 = shli %82#2, %99#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %194 = trunci %193 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %195 = shli %82#3, %96#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %196 = trunci %195 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %197 = addi %194, %196 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %198 = addi %192, %197 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %199 = buffer %30, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i10>
    %200 = addi %198, %199 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %201 = buffer %200, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %addressResult_14, %dataResult_15 = store[%201] %187 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %202 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i6>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i6>
    %204 = addi %203, %35 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %205:6 = fork [6] %204 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %206 = extui %205#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %207 = extui %205#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %208 = extui %205#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %209 = extui %205#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %210 = extui %205#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %211 = extui %205#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %212 = shli %52#4, %105#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %213 = trunci %212 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %214 = shli %52#5, %102#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %215 = trunci %214 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %216 = addi %213, %215 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %217 = shli %52#6, %99#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %218 = trunci %217 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %219 = shli %52#7, %96#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %220 = trunci %219 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %221 = addi %218, %220 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %222 = addi %216, %221 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %223 = addi %222, %206 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%223] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %224 = subi %dataResult_17, %40#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %227 = muli %226, %45#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %228 = shrsi %227, %93#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %229 = shli %58#4, %105#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %230 = trunci %229 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %231 = shli %58#5, %102#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %232 = trunci %231 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %233 = addi %230, %232 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %234 = shli %58#6, %99#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %235 = trunci %234 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %236 = shli %58#7, %96#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %237 = trunci %236 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %238 = addi %235, %237 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %239 = addi %233, %238 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %240 = addi %239, %207 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %241 = buffer %240, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %addressResult_18, %dataResult_19 = store[%241] %228 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %242 = shli %64#4, %105#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %243 = trunci %242 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %244 = shli %64#5, %102#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %245 = trunci %244 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %246 = addi %243, %245 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %247 = shli %64#6, %99#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %248 = trunci %247 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %249 = shli %64#7, %96#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %250 = trunci %249 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %251 = addi %248, %250 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %252 = addi %246, %251 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %253 = addi %252, %208 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %addressResult_20, %dataResult_21 = load[%255] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %256 = buffer %40#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %257 = subi %dataResult_21, %256 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %258 = muli %257, %45#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %259 = shrsi %258, %93#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %260 = shli %70#4, %105#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %261 = trunci %260 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %262 = shli %70#5, %102#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %263 = trunci %262 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %264 = addi %261, %263 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %265 = shli %70#6, %99#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %266 = trunci %265 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %267 = shli %70#7, %96#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %268 = trunci %267 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %269 = addi %266, %268 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %270 = addi %264, %269 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %271 = addi %270, %209 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %272 = buffer %271, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %addressResult_22, %dataResult_23 = store[%272] %259 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %273 = shli %76#4, %105#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %274 = trunci %273 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %275 = shli %76#5, %102#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %276 = trunci %275 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %277 = addi %274, %276 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %278 = shli %76#6, %99#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %279 = trunci %278 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %280 = shli %76#7, %96#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %281 = trunci %280 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %282 = addi %279, %281 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %283 = addi %277, %282 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %284 = addi %283, %210 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%284] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %285 = buffer %40#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %286 = buffer %dataResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %288 = subi %287, %285 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %289 = muli %288, %45#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %290 = shrsi %289, %93#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %291 = shli %82#4, %105#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %292 = trunci %291 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %293 = shli %82#5, %102#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %294 = trunci %293 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %295 = addi %292, %294 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %296 = shli %82#6, %99#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %297 = trunci %296 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %298 = shli %82#7, %96#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %299 = trunci %298 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %300 = addi %297, %299 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %301 = addi %295, %300 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %302 = addi %301, %211 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %303 = buffer %302, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i10>
    %addressResult_26, %dataResult_27 = store[%303] %290 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %304 = addi %32, %33 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %305:2 = fork [2] %304 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %306 = trunci %305#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %307 = constant %88 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %308 = cmpi ult, %305#1, %307 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %309 = buffer %308, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %311:11 = fork [11] %310 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %312 = buffer %306, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i5>
    %trueResult, %falseResult = cond_br %311#0, %312 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %313 = buffer %40#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %315 = buffer %311#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %315, %314 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %316 = buffer %311#2, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %316, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %317 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %311#3, %318 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %311#10, %50#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %311#9, %56#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %311#8, %62#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %311#7, %68#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %311#6, %74#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %311#5, %80#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %319 = buffer %84#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <>
    %321 = buffer %311#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %321, %320 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %322 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %323 = constant %322 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %324 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %325 = constant %324 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %326 = addi %falseResult_33, %325 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %327 = buffer %326, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i32>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i32>
    %329:2 = fork [2] %328 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %330 = cmpi ne, %329#1, %323 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %331:4 = fork [4] %330 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %331#3, %329#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %332 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %333 = buffer %332, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %334 = buffer %331#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %334, %333 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %331#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %331#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %335:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

