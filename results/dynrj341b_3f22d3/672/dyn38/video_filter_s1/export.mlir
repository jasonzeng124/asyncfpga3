module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%86, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %355#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%87, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %355#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%88, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %355#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i32>
    %4 = mux %14#0 [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5:7 = fork [7] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = buffer %14#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer83"} : <i1>
    %7 = mux %6 [%arg0, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %14#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer84"} : <i1>
    %9 = buffer %8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer85"} : <i1>
    %10 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i32>
    %12 = mux %9 [%arg1, %11] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer95"} : <>
    %result, %index = control_merge [%0#2, %13]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %15:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %16 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %17 = extui %16 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %18 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <i32>
    %19 = buffer %15#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer86"} : <>
    %20 = mux %83#0 [%17, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %23:8 = fork [8] %22 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %24 = extui %23#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %25 = buffer %23#1, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %27 = extui %23#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %28 = extui %23#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %29 = extui %23#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %30 = extui %23#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %31 = extui %23#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %32 = constant %90 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %33 = extui %23#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %34 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %35 = buffer %83#7, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i1>
    %36 = mux %35 [%18, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %39:7 = fork [7] %38 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %40 = buffer %83#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i1>
    %41 = buffer %40, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %42 = mux %41 [%12, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %43:7 = fork [7] %42 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %44 = mux %83#9 [%5#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i32>
    %46 = mux %83#1 [%5#0, %45] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %49 = extui %48#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i64>
    %51:8 = fork [8] %50 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %52 = mux %83#2 [%5#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %56 = extui %55#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %57:8 = fork [8] %56 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %58 = mux %83#3 [%5#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %60 = extui %59#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i64>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i64>
    %63:8 = fork [8] %62 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %64 = mux %83#4 [%5#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %68 = extui %67#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %69:8 = fork [8] %68 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %70 = mux %83#5 [%5#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %73:2 = fork [2] %72 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %74 = extui %73#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %75:8 = fork [8] %74 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %76 = mux %83#6 [%5#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %79:2 = fork [2] %78 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %80 = extui %79#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %81:8 = fork [8] %80 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %82 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <>
    %result_4, %index_5 = control_merge [%19, %82]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %83:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %84 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <>
    %85:4 = fork [4] %84 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %86 = constant %85#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %87 = constant %85#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %88 = constant %85#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %89 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %90 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %91 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %92 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %93 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %94:6 = fork [6] %93 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %95 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %96 = constant %95 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %97:12 = fork [12] %96 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %98 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %99 = constant %98 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %100:12 = fork [12] %99 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %101 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %102 = constant %101 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %103:12 = fork [12] %102 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %104 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %105 = constant %104 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %106:12 = fork [12] %105 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %107 = shli %51#0, %106#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %108 = trunci %107 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %109 = shli %51#1, %103#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %111 = addi %108, %110 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %112 = shli %51#2, %100#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %113 = trunci %112 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %114 = shli %51#3, %97#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %115 = trunci %114 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %116 = addi %113, %115 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %117 = addi %111, %116 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %118 = addi %117, %24 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%118] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %119 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %121 = subi %120, %39#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %122 = muli %121, %43#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %123 = shrsi %122, %94#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %124 = shli %57#0, %106#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %126 = shli %57#1, %103#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %127 = trunci %126 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %128 = addi %125, %127 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %129 = shli %57#2, %100#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %131 = shli %57#3, %97#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %132 = trunci %131 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %133 = addi %130, %132 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %134 = addi %128, %133 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %135 = buffer %134, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %136 = addi %135, %26 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %137 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %addressResult_6, %dataResult_7 = store[%136] %138 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %139 = shli %63#0, %106#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %140 = trunci %139 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %141 = shli %63#1, %103#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %142 = trunci %141 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %143 = addi %140, %142 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %144 = shli %63#2, %100#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %145 = trunci %144 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %146 = shli %63#3, %97#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %148 = addi %145, %147 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %149 = addi %143, %148 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %150 = addi %149, %27 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %addressResult_8, %dataResult_9 = load[%152] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %153 = subi %dataResult_9, %39#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %154 = muli %153, %43#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %155 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %156 = shrsi %155, %94#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %157 = shli %69#0, %106#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %158 = trunci %157 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %159 = shli %69#1, %103#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %161 = addi %158, %160 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %162 = shli %69#2, %100#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %163 = trunci %162 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %164 = shli %69#3, %97#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %166 = addi %163, %165 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %167 = addi %161, %166 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %168 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i10>
    %169 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i10>
    %170 = addi %169, %168 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %172 = buffer %171, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %addressResult_10, %dataResult_11 = store[%173] %156 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %174 = shli %75#0, %106#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %175 = trunci %174 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %176 = shli %75#1, %103#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %178 = addi %175, %177 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %179 = shli %75#2, %100#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %180 = trunci %179 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %181 = shli %75#3, %97#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %182 = trunci %181 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %183 = addi %180, %182 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %184 = addi %178, %183 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %185 = addi %184, %29 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%185] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %186 = buffer %dataResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %188 = subi %187, %39#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %189 = buffer %43#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %190 = muli %188, %189 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %192 = shrsi %191, %94#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %193 = shli %81#0, %106#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %194 = trunci %193 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %195 = shli %81#1, %103#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %196 = trunci %195 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %197 = addi %194, %196 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %198 = shli %81#2, %100#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %199 = trunci %198 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %200 = shli %81#3, %97#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %201 = trunci %200 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %202 = addi %199, %201 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %203 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %204 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %205 = addi %203, %204 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %206 = addi %205, %30 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %208 = buffer %207, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %addressResult_14, %dataResult_15 = store[%208] %192 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %209 = addi %33, %34 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %210:6 = fork [6] %209 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %211 = extui %210#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %212 = extui %210#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %213 = extui %210#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %214 = buffer %210#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i6>
    %215 = extui %214 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %216 = extui %210#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %217 = extui %210#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %218 = shli %51#4, %106#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %219 = trunci %218 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %220 = shli %51#5, %103#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %221 = trunci %220 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %222 = addi %219, %221 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %223 = shli %51#6, %100#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %224 = trunci %223 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %225 = shli %51#7, %97#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %226 = trunci %225 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %227 = addi %224, %226 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %228 = addi %222, %227 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %229 = addi %228, %211 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%229] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %230 = buffer %dataResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i32>
    %232 = subi %231, %39#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %233 = muli %232, %43#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %234 = buffer %94#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %235 = buffer %233, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %236 = buffer %235, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i32>
    %237 = shrsi %236, %234 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %238 = shli %57#4, %106#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %239 = trunci %238 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %240 = shli %57#5, %103#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %241 = trunci %240 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %242 = addi %239, %241 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %243 = shli %57#6, %100#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %244 = trunci %243 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %245 = shli %57#7, %97#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %246 = trunci %245 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %247 = addi %244, %246 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %248 = addi %242, %247 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %249 = addi %248, %212 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i10>
    %251 = buffer %250, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %addressResult_18, %dataResult_19 = store[%251] %237 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %252 = shli %63#4, %106#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %253 = trunci %252 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %254 = shli %63#5, %103#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %255 = trunci %254 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %256 = addi %253, %255 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %257 = shli %63#6, %100#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %258 = trunci %257 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %259 = shli %63#7, %97#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %260 = trunci %259 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %261 = addi %258, %260 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %262 = addi %256, %261 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %263 = addi %262, %213 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i10>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i10>
    %addressResult_20, %dataResult_21 = load[%265] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %266 = subi %dataResult_21, %39#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %267 = muli %266, %43#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %268 = buffer %94#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %269 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i32>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i32>
    %271 = shrsi %270, %268 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %272 = shli %69#4, %106#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %273 = trunci %272 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %274 = shli %69#5, %103#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %275 = trunci %274 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %276 = addi %273, %275 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %277 = shli %69#6, %100#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %278 = trunci %277 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %279 = shli %69#7, %97#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %280 = trunci %279 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %281 = addi %278, %280 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %282 = addi %276, %281 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i10>
    %284 = addi %283, %215 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %285 = buffer %284, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i10>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i10>
    %addressResult_22, %dataResult_23 = store[%286] %271 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %287 = shli %75#4, %106#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %288 = trunci %287 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %289 = shli %75#5, %103#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %290 = trunci %289 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %291 = addi %288, %290 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %292 = shli %75#6, %100#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %293 = trunci %292 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %294 = shli %75#7, %97#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %295 = trunci %294 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %296 = addi %293, %295 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %297 = addi %291, %296 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %298 = addi %297, %216 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %299 = buffer %298, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i10>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i10>
    %addressResult_24, %dataResult_25 = load[%300] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %301 = buffer %39#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %302 = subi %dataResult_25, %301 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %303 = buffer %43#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %304 = muli %302, %303 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %305 = shrsi %304, %94#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %306 = shli %81#4, %106#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %307 = trunci %306 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %308 = shli %81#5, %103#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %309 = trunci %308 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %310 = addi %307, %309 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %311 = shli %81#6, %100#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %312 = trunci %311 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %313 = shli %81#7, %97#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %314 = trunci %313 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %315 = addi %312, %314 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %316 = buffer %310, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i10>
    %317 = buffer %316, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i10>
    %318 = buffer %315, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i10>
    %319 = buffer %318, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i10>
    %320 = addi %317, %319 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %321 = buffer %217, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i10>
    %322 = addi %320, %321 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %323 = buffer %305, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %addressResult_26, %dataResult_27 = store[%322] %323 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %324 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %325:2 = fork [2] %324 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %326 = trunci %325#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %327 = constant %89 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %328 = cmpi ult, %325#1, %327 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %329 = buffer %328, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i1>
    %330:11 = fork [11] %329 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %331 = buffer %326, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i5>
    %trueResult, %falseResult = cond_br %330#0, %331 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %332 = buffer %330#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i1>
    %333 = buffer %332, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %333, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %334 = buffer %43#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %335 = buffer %334, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %336 = buffer %330#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i1>
    %337 = buffer %336, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %337, %335 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %338 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %330#3, %339 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %330#10, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %330#9, %55#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %340 = buffer %59#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %341 = buffer %340, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %330#8, %341 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %330#7, %67#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %330#6, %73#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %330#5, %79#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %330#4, %85#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %342 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %343 = constant %342 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %344 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %345 = constant %344 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %346 = addi %falseResult_33, %345 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %347:2 = fork [2] %346 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %348 = cmpi ne, %347#1, %343 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %349 = buffer %348, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i1>
    %350:4 = fork [4] %349 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %351 = buffer %347#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %350#3, %351 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %352 = buffer %350#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %352, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %353 = buffer %350#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %353, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %354 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <>
    %trueResult_54, %falseResult_55 = cond_br %350#0, %354 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %355:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

