module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%87, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %328#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%88, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %328#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%89, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %328#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = mux %8#0 [%2, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5:7 = fork [7] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = mux %8#1 [%arg0, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %8#2 [%arg1, %trueResult_52] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_54]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %12 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i5>
    %15 = mux %84#0 [%11, %14] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %18:8 = fork [8] %17 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %19 = extui %18#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %20 = extui %18#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %21 = extui %18#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %22 = buffer %18#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %23 = extui %22 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %24 = buffer %18#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %25 = extui %24 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %26 = extui %18#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %27 = extui %18#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %28 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %29 = extui %18#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %30 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %31 = buffer %84#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %32 = mux %31 [%12, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %35:7 = fork [7] %34 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %36 = buffer %84#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %37 = mux %36 [%13, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %40:7 = fork [7] %39 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %41 = mux %84#9 [%5#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i32>
    %43 = mux %84#1 [%5#0, %42] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %47 = extui %46#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %48:8 = fork [8] %47 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %49 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i32>
    %50 = mux %84#2 [%5#1, %49] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %54 = extui %53#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %55:8 = fork [8] %54 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %56 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i32>
    %57 = mux %84#3 [%5#2, %56] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %61 = extui %60#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %62:8 = fork [8] %61 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %63 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i32>
    %64 = mux %84#4 [%5#3, %63] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %68 = extui %67#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %69:8 = fork [8] %68 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %70 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i32>
    %71 = mux %84#5 [%5#4, %70] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %75 = extui %74#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %76:8 = fork [8] %75 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %77 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i32>
    %78 = mux %84#6 [%5#5, %77] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %81:2 = fork [2] %80 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %82 = extui %81#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %83:8 = fork [8] %82 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%9#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %84:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %85 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %86:4 = fork [4] %85 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %87 = constant %86#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %88 = constant %86#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %89 = constant %86#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %90 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %91 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %92 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %93 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %94 = constant %93 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %95:6 = fork [6] %94 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %96 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %97 = constant %96 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %98:12 = fork [12] %97 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %99 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %100 = constant %99 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %101:12 = fork [12] %100 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %102 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %103 = constant %102 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %104:12 = fork [12] %103 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %105 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %106 = constant %105 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %107:12 = fork [12] %106 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %108 = shli %48#0, %107#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %110 = shli %48#1, %104#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %113 = shli %48#2, %101#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %115 = shli %48#3, %98#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %118 = addi %112, %117 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %119 = buffer %19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i10>
    %120 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %121 = addi %120, %119 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%121] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %122 = subi %dataResult, %35#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %123 = muli %122, %40#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %124 = shrsi %123, %95#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %125 = shli %55#0, %107#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %127 = shli %55#1, %104#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %129 = addi %126, %128 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %130 = shli %55#2, %101#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %131 = trunci %130 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %132 = shli %55#3, %98#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %134 = addi %131, %133 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %135 = addi %129, %134 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %136 = buffer %20, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i10>
    %137 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i10>
    %138 = buffer %137, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %139 = addi %138, %136 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %140 = buffer %139, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %addressResult_6, %dataResult_7 = store[%140] %124 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %141 = shli %62#0, %107#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %142 = trunci %141 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %143 = shli %62#1, %104#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %144 = trunci %143 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %145 = addi %142, %144 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %146 = shli %62#2, %101#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %148 = shli %62#3, %98#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %150 = addi %147, %149 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %151 = addi %145, %150 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %152 = buffer %21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i10>
    %153 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %154 = addi %153, %152 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%154] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %155 = subi %dataResult_9, %35#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %156 = muli %155, %40#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %157 = shrsi %156, %95#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %158 = shli %69#0, %107#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %159 = trunci %158 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %160 = shli %69#1, %104#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %161 = trunci %160 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %162 = addi %159, %161 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %163 = shli %69#2, %101#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %164 = trunci %163 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %165 = shli %69#3, %98#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %166 = trunci %165 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %167 = addi %164, %166 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %168 = addi %162, %167 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %170 = buffer %169, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %171 = addi %170, %23 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %172 = buffer %171, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %addressResult_10, %dataResult_11 = store[%172] %157 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %173 = shli %76#0, %107#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %174 = trunci %173 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %175 = shli %76#1, %104#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %176 = trunci %175 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %177 = addi %174, %176 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %178 = shli %76#2, %101#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %179 = trunci %178 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %180 = shli %76#3, %98#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %181 = trunci %180 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %182 = addi %179, %181 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %183 = addi %177, %182 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i10>
    %185 = addi %184, %25 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%185] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %186 = subi %dataResult_13, %35#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %187 = muli %186, %40#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %188 = shrsi %187, %95#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %189 = shli %83#0, %107#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %190 = trunci %189 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %191 = shli %83#1, %104#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %192 = trunci %191 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %193 = addi %190, %192 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %194 = shli %83#2, %101#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %195 = trunci %194 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %196 = shli %83#3, %98#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %197 = trunci %196 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %198 = addi %195, %197 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %199 = addi %193, %198 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %200 = buffer %26, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i10>
    %201 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i10>
    %202 = buffer %201, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %203 = addi %202, %200 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%203] %188 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %204 = addi %29, %30 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %205 = buffer %204, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i6>
    %206:6 = fork [6] %205 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %207 = extui %206#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %208 = extui %206#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %209 = extui %206#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %210 = extui %206#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %211 = extui %206#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %212 = extui %206#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %213 = shli %48#4, %107#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %214 = trunci %213 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %215 = shli %48#5, %104#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %216 = trunci %215 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %217 = addi %214, %216 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %218 = shli %48#6, %101#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %219 = trunci %218 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %220 = shli %48#7, %98#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %221 = trunci %220 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %222 = addi %219, %221 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %223 = addi %217, %222 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i10>
    %225 = addi %224, %207 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%225] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %226 = subi %dataResult_17, %35#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %227 = muli %226, %40#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %228 = shrsi %227, %95#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %229 = shli %55#4, %107#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %230 = trunci %229 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %231 = shli %55#5, %104#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %232 = trunci %231 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %233 = addi %230, %232 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %234 = shli %55#6, %101#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %235 = trunci %234 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %236 = shli %55#7, %98#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %237 = trunci %236 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %238 = addi %235, %237 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %239 = addi %233, %238 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %240 = buffer %208, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %241 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i10>
    %242 = buffer %241, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %243 = addi %242, %240 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %244 = buffer %243, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %addressResult_18, %dataResult_19 = store[%244] %228 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %245 = shli %62#4, %107#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %246 = trunci %245 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %247 = shli %62#5, %104#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %248 = trunci %247 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %249 = addi %246, %248 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %250 = shli %62#6, %101#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %251 = trunci %250 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %252 = shli %62#7, %98#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %253 = trunci %252 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %254 = addi %251, %253 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %255 = addi %249, %254 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %257 = addi %256, %209 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%257] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %258 = subi %dataResult_21, %35#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %259 = muli %258, %40#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %260 = shrsi %259, %95#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %261 = shli %69#4, %107#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %262 = trunci %261 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %263 = shli %69#5, %104#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %264 = trunci %263 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %265 = addi %262, %264 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %266 = shli %69#6, %101#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %267 = trunci %266 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %268 = shli %69#7, %98#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %269 = trunci %268 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %270 = addi %267, %269 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %271 = addi %265, %270 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %272 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %273 = addi %272, %210 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %274 = buffer %273, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i10>
    %addressResult_22, %dataResult_23 = store[%274] %260 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %275 = shli %76#4, %107#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %276 = trunci %275 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %277 = shli %76#5, %104#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %278 = trunci %277 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %279 = addi %276, %278 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %280 = shli %76#6, %101#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %281 = trunci %280 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %282 = shli %76#7, %98#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %283 = trunci %282 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %284 = addi %281, %283 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %285 = addi %279, %284 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i10>
    %287 = addi %286, %211 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%287] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %288 = subi %dataResult_25, %35#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %289 = muli %288, %40#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %290 = shrsi %289, %95#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %291 = shli %83#4, %107#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %292 = trunci %291 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %293 = shli %83#5, %104#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %294 = trunci %293 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %295 = addi %292, %294 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %296 = shli %83#6, %101#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %297 = trunci %296 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %298 = shli %83#7, %98#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %299 = trunci %298 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %300 = addi %297, %299 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %301 = addi %295, %300 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %302 = buffer %212, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %303 = buffer %301, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i10>
    %304 = addi %303, %302 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %305 = buffer %304, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i10>
    %addressResult_26, %dataResult_27 = store[%305] %290 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %306 = addi %27, %28 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %307:2 = fork [2] %306 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %308 = trunci %307#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %309 = constant %90 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %310 = cmpi ult, %307#1, %309 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %311:11 = fork [11] %310 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %311#0, %308 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %312 = buffer %311#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %312, %35#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %313 = buffer %311#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %313, %40#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %314 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %315 = buffer %314, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %316 = buffer %311#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %316, %315 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %311#10, %46#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %311#9, %53#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %311#8, %60#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %311#7, %67#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %311#6, %74#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %311#5, %81#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %317 = buffer %311#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %317, %86#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %318 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %319 = constant %318 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %320 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %321 = constant %320 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %322 = addi %falseResult_33, %321 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %323:2 = fork [2] %322 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %324 = buffer %323#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i32>
    %325 = cmpi ne, %324, %319 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %326:4 = fork [4] %325 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %327 = buffer %323#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %326#3, %327 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %326#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %326#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %326#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %328:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

