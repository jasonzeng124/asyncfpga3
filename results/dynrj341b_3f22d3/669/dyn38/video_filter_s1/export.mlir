module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%88, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %381#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%89, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %381#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%90, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %381#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = mux %10#0 [%2, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer109"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer110"} : <i32>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = mux %10#1 [%arg0, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %10#2 [%arg1, %trueResult_52] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer121"} : <>
    %result, %index = control_merge [%0#2, %9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %11 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer115"} : <>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer116"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %14 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %16 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer111"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i32>
    %18 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer114"} : <i32>
    %20 = mux %86#0 [%15, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %23:8 = fork [8] %22 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %24 = extui %23#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %25 = extui %23#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %26 = buffer %23#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %27 = extui %26 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %28 = extui %23#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %29 = extui %23#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %30 = extui %23#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %31 = extui %23#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %32 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %33 = extui %23#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %34 = constant %93 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %35 = buffer %86#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %36 = mux %35 [%17, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %39:7 = fork [7] %38 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %40 = buffer %86#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %41 = mux %40 [%19, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %44:7 = fork [7] %43 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %45 = mux %86#9 [%6#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %86#1 [%6#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %50 = extui %49#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %51:8 = fork [8] %50 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %52 = mux %86#2 [%6#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %56 = extui %55#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i64>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i64>
    %59:8 = fork [8] %58 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %60 = mux %86#3 [%6#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %64 = extui %63#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %65 = buffer %64, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i64>
    %66:8 = fork [8] %65 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %67 = mux %86#4 [%6#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %71 = extui %70#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %72:8 = fork [8] %71 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %73 = mux %86#5 [%6#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %77 = extui %76#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i64>
    %79:8 = fork [8] %78 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %80 = mux %86#6 [%6#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %84 = extui %83#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %85:8 = fork [8] %84 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%13#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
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
    %109 = shli %51#0, %108#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %111 = shli %51#1, %105#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %113 = addi %110, %112 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %114 = shli %51#2, %102#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %115 = trunci %114 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %116 = shli %51#3, %99#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %118 = addi %115, %117 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %119 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %120 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %121 = addi %119, %120 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %122 = addi %121, %24 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%122] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %123 = buffer %39#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %124 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %126 = subi %125, %123 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %127 = muli %126, %44#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %128 = shrsi %127, %96#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %129 = shli %59#0, %108#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %131 = shli %59#1, %105#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %132 = trunci %131 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %133 = addi %130, %132 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %134 = shli %59#2, %102#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %135 = trunci %134 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %136 = shli %59#3, %99#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %137 = trunci %136 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %138 = addi %135, %137 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %139 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %141 = buffer %138, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %142 = addi %140, %141 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %143 = addi %142, %25 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i10>
    %addressResult_6, %dataResult_7 = store[%145] %128 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %146 = shli %66#0, %108#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %148 = shli %66#1, %105#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %150 = addi %147, %149 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %151 = shli %66#2, %102#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %153 = shli %66#3, %99#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %155 = addi %152, %154 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %156 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i10>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %158 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %159 = addi %157, %158 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %160 = addi %159, %27 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %addressResult_8, %dataResult_9 = load[%162] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %163 = subi %dataResult_9, %39#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %166 = muli %165, %44#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %167 = shrsi %166, %96#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %168 = shli %72#0, %108#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %169 = trunci %168 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %170 = shli %72#1, %105#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %171 = trunci %170 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %172 = addi %169, %171 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %173 = shli %72#2, %102#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %174 = trunci %173 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %175 = shli %72#3, %99#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %176 = trunci %175 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %177 = addi %174, %176 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %178 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i10>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i10>
    %180 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i10>
    %181 = addi %179, %180 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %182 = addi %181, %28 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %183 = buffer %182, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i10>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i10>
    %addressResult_10, %dataResult_11 = store[%184] %167 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %185 = shli %79#0, %108#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %186 = trunci %185 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %187 = shli %79#1, %105#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %188 = trunci %187 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %189 = addi %186, %188 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %190 = shli %79#2, %102#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %191 = trunci %190 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %192 = shli %79#3, %99#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %194 = addi %191, %193 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %195 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i10>
    %197 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i10>
    %198 = addi %196, %197 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i10>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i10>
    %201 = addi %200, %29 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i10>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i10>
    %addressResult_12, %dataResult_13 = load[%203] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %204 = subi %dataResult_13, %39#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %205 = buffer %204, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i32>
    %206 = muli %205, %44#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %207 = shrsi %206, %96#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %208 = shli %85#0, %108#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %209 = trunci %208 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %210 = shli %85#1, %105#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %211 = trunci %210 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %212 = addi %209, %211 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %213 = shli %85#2, %102#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %214 = trunci %213 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %215 = shli %85#3, %99#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %216 = trunci %215 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %217 = addi %214, %216 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %218 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i10>
    %219 = buffer %218, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i10>
    %220 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i10>
    %221 = addi %219, %220 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %222 = addi %221, %30 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i10>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i10>
    %addressResult_14, %dataResult_15 = store[%224] %207 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %225 = addi %33, %34 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i6>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i6>
    %228:6 = fork [6] %227 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %229 = extui %228#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %230 = extui %228#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %231 = extui %228#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %232 = extui %228#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %233 = extui %228#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %234 = extui %228#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %235 = shli %51#4, %108#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %236 = trunci %235 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %237 = shli %51#5, %105#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %238 = trunci %237 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %239 = addi %236, %238 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %240 = shli %51#6, %102#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %241 = trunci %240 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %242 = shli %51#7, %99#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %243 = trunci %242 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %244 = addi %241, %243 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %245 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i10>
    %246 = buffer %244, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i10>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i10>
    %248 = addi %245, %247 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i10>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i10>
    %251 = addi %250, %229 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%251] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %252 = subi %dataResult_17, %39#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i32>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i32>
    %255 = muli %254, %44#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %256 = shrsi %255, %96#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %257 = shli %59#4, %108#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %258 = trunci %257 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %259 = shli %59#5, %105#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %260 = trunci %259 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %261 = addi %258, %260 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %262 = shli %59#6, %102#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %263 = trunci %262 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %264 = shli %59#7, %99#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %265 = trunci %264 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %266 = addi %263, %265 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %267 = buffer %261, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i10>
    %268 = buffer %266, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i10>
    %269 = addi %267, %268 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %270 = addi %269, %230 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %271 = buffer %270, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i10>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i10>
    %addressResult_18, %dataResult_19 = store[%272] %256 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %273 = shli %66#4, %108#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %274 = trunci %273 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %275 = shli %66#5, %105#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %276 = trunci %275 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %277 = addi %274, %276 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %278 = shli %66#6, %102#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %279 = trunci %278 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %280 = shli %66#7, %99#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %281 = trunci %280 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %282 = addi %279, %281 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %283 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i10>
    %284 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i10>
    %285 = addi %283, %284 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %286 = addi %285, %231 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i10>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i10>
    %addressResult_20, %dataResult_21 = load[%288] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %289 = buffer %39#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %290 = subi %dataResult_21, %289 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %291 = muli %290, %44#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %292 = shrsi %291, %96#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %293 = shli %72#4, %108#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %294 = trunci %293 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %295 = shli %72#5, %105#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %296 = trunci %295 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %297 = addi %294, %296 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %298 = shli %72#6, %102#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %299 = trunci %298 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %300 = shli %72#7, %99#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %301 = trunci %300 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %302 = addi %299, %301 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %303 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i10>
    %304 = buffer %302, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i10>
    %305 = addi %303, %304 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %306 = addi %305, %232 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %307 = buffer %306, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i10>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i10>
    %addressResult_22, %dataResult_23 = store[%308] %292 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %309 = shli %79#4, %108#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %310 = trunci %309 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %311 = shli %79#5, %105#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %312 = trunci %311 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %313 = addi %310, %312 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %314 = shli %79#6, %102#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %315 = trunci %314 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %316 = shli %79#7, %99#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %317 = trunci %316 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %318 = addi %315, %317 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %319 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <i10>
    %320 = buffer %318, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i10>
    %321 = addi %319, %320 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %322 = buffer %321, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i10>
    %323 = addi %322, %233 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%323] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %324 = buffer %39#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %325 = buffer %dataResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i32>
    %326 = buffer %325, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i32>
    %327 = subi %326, %324 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %328 = muli %327, %44#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %329 = shrsi %328, %96#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %330 = shli %85#4, %108#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %331 = trunci %330 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %332 = shli %85#5, %105#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %333 = trunci %332 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %334 = addi %331, %333 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %335 = shli %85#6, %102#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %336 = trunci %335 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %337 = shli %85#7, %99#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %338 = trunci %337 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %339 = addi %336, %338 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %340 = buffer %334, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i10>
    %341 = buffer %340, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer99"} : <i10>
    %342 = buffer %339, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer100"} : <i10>
    %343 = addi %341, %342 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %344 = addi %343, %234 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %345 = buffer %344, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer101"} : <i10>
    %346 = buffer %345, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer102"} : <i10>
    %347 = buffer %346, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer103"} : <i10>
    %addressResult_26, %dataResult_27 = store[%347] %329 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %348 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %349:2 = fork [2] %348 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %350 = trunci %349#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %351 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %352 = cmpi ult, %349#1, %351 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %353 = buffer %352, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer105"} : <i1>
    %354 = buffer %353, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer106"} : <i1>
    %355:11 = fork [11] %354 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %356 = buffer %350, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer104"} : <i5>
    %trueResult, %falseResult = cond_br %355#0, %356 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %357 = buffer %355#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer107"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %357, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %358 = buffer %355#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer108"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %358, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %359 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %360 = buffer %359, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %355#3, %360 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %361 = buffer %49#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %355#10, %361 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %362 = buffer %55#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %355#9, %362 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %363 = buffer %63#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %355#8, %363 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %364 = buffer %70#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %355#7, %364 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %365 = buffer %76#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %355#6, %365 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %366 = buffer %83#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %355#5, %366 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %367 = buffer %87#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <>
    %368 = buffer %367, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <>
    %trueResult_46, %falseResult_47 = cond_br %355#4, %368 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %369 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %370 = constant %369 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %371 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %372 = constant %371 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %373 = addi %falseResult_33, %372 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %374:2 = fork [2] %373 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %375 = buffer %374#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer119"} : <i32>
    %376 = buffer %375, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i32>
    %377 = cmpi ne, %376, %370 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %378:4 = fork [4] %377 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %379 = buffer %374#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer117"} : <i32>
    %380 = buffer %379, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer118"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %378#3, %380 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %378#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %378#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %378#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %381:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

