module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%96, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %373#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%97, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %373#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%98, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %373#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = mux %13#0 [%2, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = buffer %13#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %8 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer112"} : <i32>
    %9 = mux %7 [%arg0, %8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %13#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %11 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer113"} : <i32>
    %12 = mux %10 [%arg1, %11] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_54]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %14:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %15 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %16 = extui %15 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %17 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %20 = mux %94#0 [%16, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %22:8 = fork [8] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %23 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %24 = buffer %23, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %25 = extui %24 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %26 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %27 = buffer %22#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %28 = buffer %27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %29 = extui %28 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %30 = buffer %22#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %31 = buffer %30, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %33 = extui %22#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %34 = extui %22#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %35 = extui %22#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %36 = constant %100 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %37 = extui %22#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %38 = constant %101 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %39 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %40 = buffer %94#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i1>
    %41 = mux %40 [%39, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %44:7 = fork [7] %43 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %45 = buffer %94#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i1>
    %46 = mux %45 [%19, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %49:7 = fork [7] %48 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %50 = buffer %94#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i1>
    %51 = mux %50 [%6#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %94#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i1>
    %53 = mux %52 [%6#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %57 = extui %56#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %58:8 = fork [8] %57 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %59 = buffer %94#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %60 = mux %59 [%6#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %64 = extui %63#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %65:8 = fork [8] %64 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %66 = buffer %94#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i1>
    %67 = mux %66 [%6#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %71 = extui %70#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %72:8 = fork [8] %71 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %73 = buffer %94#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %74 = mux %73 [%6#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %77 = extui %76#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i64>
    %79:8 = fork [8] %78 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %80 = buffer %94#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %81 = mux %80 [%6#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %84 = extui %83#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i64>
    %86:8 = fork [8] %85 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %87 = buffer %94#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i1>
    %88 = mux %87 [%6#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %91:2 = fork [2] %90 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %92 = extui %91#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %93:8 = fork [8] %92 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%14#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %94:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %95:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %96 = constant %95#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %97 = constant %95#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %98 = constant %95#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %99 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %100 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %101 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %102 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %103 = constant %102 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %104:6 = fork [6] %103 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %105 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %106 = constant %105 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %107:12 = fork [12] %106 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %108 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %109 = constant %108 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %110:12 = fork [12] %109 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %111 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %112 = constant %111 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %113:12 = fork [12] %112 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %114 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %115 = constant %114 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %116:12 = fork [12] %115 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %117 = shli %58#0, %116#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %118 = trunci %117 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %119 = shli %58#1, %113#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %120 = trunci %119 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %121 = addi %118, %120 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %122 = shli %58#2, %110#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %124 = shli %58#3, %107#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %127 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i10>
    %128 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i10>
    %129 = addi %127, %128 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i10>
    %131 = addi %130, %25 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%131] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %132 = subi %dataResult, %44#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %133 = muli %132, %49#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %134 = shrsi %133, %104#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %135 = shli %65#0, %116#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %137 = shli %65#1, %113#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %139 = addi %136, %138 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %140 = shli %65#2, %110#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %142 = shli %65#3, %107#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %144 = addi %141, %143 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %145 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i10>
    %146 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i10>
    %147 = addi %145, %146 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %148 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i10>
    %149 = buffer %148, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i10>
    %150 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i10>
    %151 = addi %150, %149 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %152 = buffer %151, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %addressResult_6, %dataResult_7 = store[%152] %134 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %153 = shli %72#0, %116#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %155 = shli %72#1, %113#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %156 = trunci %155 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %157 = addi %154, %156 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %158 = shli %72#2, %110#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %159 = trunci %158 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %160 = shli %72#3, %107#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %161 = trunci %160 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %162 = addi %159, %161 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %163 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i10>
    %164 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i10>
    %165 = addi %163, %164 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i10>
    %167 = addi %166, %29 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%167] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %168 = subi %dataResult_9, %44#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %169 = muli %168, %49#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %170 = shrsi %169, %104#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %171 = shli %79#0, %116#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %173 = shli %79#1, %113#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %174 = trunci %173 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %175 = addi %172, %174 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %176 = shli %79#2, %110#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %178 = shli %79#3, %107#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %179 = trunci %178 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %180 = addi %177, %179 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %181 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i10>
    %182 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i10>
    %183 = addi %181, %182 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i10>
    %185 = buffer %184, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i10>
    %186 = addi %185, %32 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%186] %170 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %187 = shli %86#0, %116#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %188 = trunci %187 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %189 = shli %86#1, %113#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %190 = trunci %189 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %191 = addi %188, %190 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %192 = shli %86#2, %110#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %194 = shli %86#3, %107#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %195 = trunci %194 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %196 = addi %193, %195 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %197 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i10>
    %198 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i10>
    %199 = addi %197, %198 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %200 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i10>
    %201 = buffer %200, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i10>
    %202 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i10>
    %203 = addi %202, %201 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%203] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %204 = subi %dataResult_13, %44#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %205 = muli %204, %49#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %206 = shrsi %205, %104#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %207 = shli %93#0, %116#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %208 = trunci %207 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %209 = shli %93#1, %113#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %210 = trunci %209 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %211 = addi %208, %210 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %212 = shli %93#2, %110#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %213 = trunci %212 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %214 = shli %93#3, %107#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %215 = trunci %214 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %216 = addi %213, %215 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %217 = buffer %211, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i10>
    %218 = buffer %217, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i10>
    %219 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i10>
    %220 = buffer %219, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i10>
    %221 = addi %218, %220 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %222 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i10>
    %223 = buffer %222, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %224 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i10>
    %225 = addi %224, %223 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%225] %206 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %226 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i6>
    %227 = addi %226, %38 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i6>
    %229:6 = fork [6] %228 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %230 = extui %229#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %231 = extui %229#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %232 = extui %229#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %233 = buffer %229#3, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i6>
    %234 = extui %233 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %235 = extui %229#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %236 = extui %229#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %237 = shli %58#4, %116#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %238 = trunci %237 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %239 = shli %58#5, %113#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %240 = trunci %239 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %241 = addi %238, %240 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %242 = shli %58#6, %110#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %243 = trunci %242 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %244 = shli %58#7, %107#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %245 = trunci %244 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %246 = addi %243, %245 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %247 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i10>
    %248 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i10>
    %249 = addi %247, %248 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %250 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i10>
    %251 = addi %250, %230 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%251] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %252 = subi %dataResult_17, %44#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %253 = muli %252, %49#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %254 = shrsi %253, %104#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %255 = shli %65#4, %116#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %256 = trunci %255 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %257 = shli %65#5, %113#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %258 = trunci %257 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %259 = addi %256, %258 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %260 = shli %65#6, %110#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %261 = trunci %260 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %262 = shli %65#7, %107#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %263 = trunci %262 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %264 = addi %261, %263 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %265 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i10>
    %266 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i10>
    %267 = addi %265, %266 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %268 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i10>
    %269 = buffer %268, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i10>
    %270 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i10>
    %271 = buffer %270, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i10>
    %272 = addi %271, %269 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_18, %dataResult_19 = store[%272] %254 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %273 = shli %72#4, %116#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %274 = trunci %273 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %275 = shli %72#5, %113#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %276 = trunci %275 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %277 = addi %274, %276 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %278 = shli %72#6, %110#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %279 = trunci %278 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %280 = shli %72#7, %107#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %281 = trunci %280 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %282 = addi %279, %281 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %283 = buffer %277, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i10>
    %284 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i10>
    %285 = addi %283, %284 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i10>
    %287 = addi %286, %232 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%287] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %288 = subi %dataResult_21, %44#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %289 = muli %288, %49#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %290 = shrsi %289, %104#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %291 = shli %79#4, %116#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %292 = trunci %291 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %293 = shli %79#5, %113#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %294 = trunci %293 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %295 = addi %292, %294 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %296 = shli %79#6, %110#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %297 = trunci %296 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %298 = shli %79#7, %107#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %299 = trunci %298 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %300 = addi %297, %299 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %301 = buffer %295, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i10>
    %302 = buffer %300, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i10>
    %303 = addi %301, %302 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <i10>
    %305 = addi %304, %234 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %306 = buffer %305, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i10>
    %addressResult_22, %dataResult_23 = store[%306] %290 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %307 = shli %86#4, %116#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %308 = trunci %307 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %309 = shli %86#5, %113#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %310 = trunci %309 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %311 = addi %308, %310 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %312 = shli %86#6, %110#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %313 = trunci %312 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %314 = shli %86#7, %107#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %315 = trunci %314 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %316 = addi %313, %315 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %317 = buffer %311, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i10>
    %318 = buffer %316, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i10>
    %319 = addi %317, %318 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i10>
    %321 = addi %320, %235 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%321] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %322 = subi %dataResult_25, %44#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %323 = muli %322, %49#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %324 = shrsi %323, %104#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %325 = shli %93#4, %116#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %326 = trunci %325 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %327 = shli %93#5, %113#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %328 = trunci %327 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %329 = addi %326, %328 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %330 = shli %93#6, %110#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %331 = trunci %330 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %332 = shli %93#7, %107#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %333 = trunci %332 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %334 = addi %331, %333 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %335 = buffer %329, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i10>
    %336 = buffer %334, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer99"} : <i10>
    %337 = addi %335, %336 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %338 = buffer %236, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i10>
    %339 = buffer %338, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i10>
    %340 = buffer %337, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer100"} : <i10>
    %341 = buffer %340, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer101"} : <i10>
    %342 = addi %341, %339 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %addressResult_26, %dataResult_27 = store[%342] %324 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %343 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i6>
    %344 = addi %343, %36 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %345 = buffer %344, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer102"} : <i6>
    %346:2 = fork [2] %345 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %347 = buffer %346#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer103"} : <i6>
    %348 = trunci %347 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %349 = constant %99 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %350 = cmpi ult, %346#1, %349 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %351 = buffer %350, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer104"} : <i1>
    %352:11 = fork [11] %351 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %352#0, %348 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %353 = buffer %352#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer105"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %353, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %354 = buffer %352#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer106"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %354, %49#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %355 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %356 = buffer %355, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %352#3, %356 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %352#10, %56#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %352#9, %63#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %352#8, %70#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %357 = buffer %76#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %352#7, %357 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %358 = buffer %83#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %352#6, %358 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %352#5, %91#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %359 = buffer %95#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <>
    %360 = buffer %352#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer107"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %360, %359 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %361 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %362 = constant %361 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %363 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %364 = constant %363 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %365 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i32>
    %366 = addi %365, %364 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %367:2 = fork [2] %366 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %368 = buffer %367#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i32>
    %369 = cmpi ne, %368, %362 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %370 = buffer %369, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i1>
    %371:4 = fork [4] %370 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %372 = buffer %367#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %371#3, %372 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %371#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %371#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %371#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %373:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

