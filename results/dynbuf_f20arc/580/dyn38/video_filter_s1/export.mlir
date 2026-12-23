module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%93, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %385#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%94, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %385#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%95, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %385#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = buffer %1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 0 : ui32, handshake.name = "buffer0"} : <i1>
    %3 = extui %2 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %5 = mux %12#0 [%4, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %7:7 = fork [7] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %8 = buffer %trueResult_50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer124"} : <i32>
    %9 = mux %12#1 [%arg0, %8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer125"} : <i32>
    %11 = mux %12#2 [%arg1, %10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_54]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %13:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %14 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %16 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %17 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %18 = buffer %7#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19 = mux %90#0 [%15, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %21:8 = fork [8] %20 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %22 = extui %21#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %23 = buffer %21#1, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %24 = extui %23 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %25 = buffer %21#2, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %27 = extui %21#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %28 = extui %21#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %29 = extui %21#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %30 = extui %21#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %31 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %32 = buffer %21#7, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %33 = extui %32 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %34 = constant %98 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %35 = buffer %90#7, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i1>
    %36 = mux %35 [%16, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %39:7 = fork [7] %38 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %40 = buffer %90#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i1>
    %41 = buffer %40, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i1>
    %42 = mux %41 [%17, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %45:7 = fork [7] %44 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %46 = mux %90#9 [%7#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %7#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %48 = mux %90#1 [%47, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %52 = buffer %51#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %53 = extui %52 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %54:8 = fork [8] %53 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %55 = mux %90#2 [%7#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %59 = extui %58#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %60 = buffer %59, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i64>
    %61:8 = fork [8] %60 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %62 = mux %90#3 [%7#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %66 = extui %65#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i64>
    %68:8 = fork [8] %67 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %69 = mux %90#4 [%18, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %73 = extui %72#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %74 = buffer %73, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i64>
    %75:8 = fork [8] %74 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %76 = buffer %90#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i1>
    %77 = mux %76 [%7#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %81 = extui %80#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %82:8 = fork [8] %81 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %83 = mux %90#6 [%7#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %86:2 = fork [2] %85 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %87 = extui %86#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i64>
    %89:8 = fork [8] %88 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%13#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %90:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %91 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <>
    %92:4 = fork [4] %91 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %93 = constant %92#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %94 = constant %92#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %95 = constant %92#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %96 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %98 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %99 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %100 = constant %99 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %101:6 = fork [6] %100 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %102 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %103 = constant %102 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %104:12 = fork [12] %103 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %105 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %106 = constant %105 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %107:12 = fork [12] %106 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %108 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %109 = constant %108 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %110:12 = fork [12] %109 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %111 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %112 = constant %111 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i64>
    %114:12 = fork [12] %113 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %115 = shli %54#0, %114#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %116 = buffer %115, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %118 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i64>
    %119 = buffer %110#11, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i64>
    %120 = shli %118, %119 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %122 = addi %117, %121 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %123 = shli %54#2, %107#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %124 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %126 = shli %54#3, %104#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %127 = trunci %126 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %128 = buffer %127, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i10>
    %129 = addi %125, %128 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %130 = addi %122, %129 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %131 = buffer %22, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i10>
    %132 = addi %130, %131 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%132] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %133 = subi %dataResult, %39#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %134 = muli %133, %45#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %135 = shrsi %134, %101#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %136 = shli %61#0, %114#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %137 = trunci %136 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %138 = shli %61#1, %110#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %140 = addi %137, %139 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %141 = shli %61#2, %107#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %142 = buffer %141, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %144 = buffer %61#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i64>
    %145 = buffer %104#10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i64>
    %146 = shli %144, %145 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %148 = addi %143, %147 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %149 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i10>
    %150 = addi %149, %148 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %151 = addi %150, %24 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %152 = buffer %151, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i10>
    %addressResult_6, %dataResult_7 = store[%152] %135 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %153 = buffer %68#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i64>
    %154 = buffer %114#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i64>
    %155 = shli %153, %154 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %156 = trunci %155 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %157 = buffer %68#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i64>
    %158 = buffer %110#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i64>
    %159 = shli %157, %158 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %161 = addi %156, %160 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %162 = shli %68#2, %107#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %163 = trunci %162 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %164 = shli %68#3, %104#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i64>
    %166 = trunci %165 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %167 = buffer %163, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i10>
    %168 = addi %167, %166 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %169 = addi %161, %168 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %170 = addi %169, %26 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %171 = buffer %170, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i10>
    %addressResult_8, %dataResult_9 = load[%171] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %172 = buffer %39#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %173 = subi %dataResult_9, %172 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %174 = buffer %45#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %175 = muli %173, %174 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %176 = buffer %101#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i32>
    %177 = shrsi %175, %176 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %178 = shli %75#0, %114#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %179 = buffer %178, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i64>
    %180 = trunci %179 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %181 = shli %75#1, %110#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %182 = trunci %181 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %183 = buffer %182, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i10>
    %184 = addi %180, %183 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %185 = buffer %75#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i64>
    %186 = buffer %107#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i64>
    %187 = shli %185, %186 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %188 = trunci %187 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %189 = buffer %75#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i64>
    %190 = buffer %104#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i64>
    %191 = shli %189, %190 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %194 = buffer %188, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i10>
    %195 = addi %194, %193 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %196 = addi %184, %195 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %197 = buffer %27, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i10>
    %198 = addi %196, %197 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %199 = buffer %198, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i10>
    %addressResult_10, %dataResult_11 = store[%199] %177 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %200 = shli %82#0, %114#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i64>
    %202 = trunci %201 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %203 = shli %82#1, %110#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %204 = trunci %203 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i10>
    %206 = addi %202, %205 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %207 = shli %82#2, %107#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %208 = trunci %207 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %209 = shli %82#3, %104#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %210 = buffer %209, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i64>
    %211 = trunci %210 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %212 = buffer %208, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i10>
    %213 = addi %212, %211 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %214 = addi %206, %213 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %215 = buffer %28, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i10>
    %216 = addi %214, %215 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%216] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %217 = subi %dataResult_13, %39#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %218 = muli %217, %45#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %219 = shrsi %218, %101#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %220 = buffer %89#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i64>
    %221 = buffer %114#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i64>
    %222 = shli %220, %221 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %223 = trunci %222 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %224 = buffer %89#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i64>
    %225 = buffer %110#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i64>
    %226 = shli %224, %225 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %227 = trunci %226 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %228 = addi %223, %227 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %229 = shli %89#2, %107#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i64>
    %231 = trunci %230 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %232 = shli %89#3, %104#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %233 = buffer %232, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i64>
    %234 = trunci %233 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %235 = addi %231, %234 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %236 = addi %228, %235 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %237 = buffer %29, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i10>
    %238 = addi %236, %237 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %239 = buffer %238, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i10>
    %addressResult_14, %dataResult_15 = store[%239] %219 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %240 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i6>
    %241 = addi %33, %240 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %242:6 = fork [6] %241 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %243 = extui %242#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %244 = extui %242#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %245 = extui %242#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %246 = buffer %242#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i6>
    %247 = extui %246 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %248 = extui %242#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %249 = extui %242#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %250 = shli %54#4, %114#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %251 = trunci %250 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %252 = shli %54#5, %110#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %253 = trunci %252 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %254 = addi %251, %253 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %255 = shli %54#6, %107#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %256 = buffer %255, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i64>
    %257 = trunci %256 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %258 = shli %54#7, %104#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i64>
    %260 = trunci %259 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %261 = addi %257, %260 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %262 = buffer %254, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <i10>
    %263 = addi %262, %261 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %264 = addi %263, %243 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%264] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %265 = subi %dataResult_17, %39#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %266 = muli %265, %45#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %267 = shrsi %266, %101#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %268 = shli %61#4, %114#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %269 = trunci %268 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %270 = shli %61#5, %110#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %271 = trunci %270 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %272 = buffer %269, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i10>
    %273 = buffer %271, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i10>
    %274 = addi %272, %273 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %275 = shli %61#6, %107#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %276 = buffer %275, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i64>
    %277 = trunci %276 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %278 = shli %61#7, %104#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %279 = trunci %278 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %280 = buffer %279, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer99"} : <i10>
    %281 = addi %277, %280 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %282 = addi %274, %281 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %283 = addi %282, %244 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %284 = buffer %283, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer100"} : <i10>
    %addressResult_18, %dataResult_19 = store[%284] %267 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %285 = shli %68#4, %114#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %286 = trunci %285 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %287 = shli %68#5, %110#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %288 = trunci %287 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %289 = addi %286, %288 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %290 = shli %68#6, %107#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %291 = trunci %290 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %292 = shli %68#7, %104#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %293 = trunci %292 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %294 = addi %291, %293 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %295 = buffer %289, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer101"} : <i10>
    %296 = buffer %294, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer102"} : <i10>
    %297 = addi %295, %296 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %298 = addi %297, %245 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%298] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %299 = subi %dataResult_21, %39#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %300 = muli %299, %45#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %301 = shrsi %300, %101#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %302 = shli %75#4, %114#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %303 = trunci %302 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %304 = shli %75#5, %110#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %305 = trunci %304 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %306 = buffer %303, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer103"} : <i10>
    %307 = buffer %305, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer104"} : <i10>
    %308 = buffer %307, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer105"} : <i10>
    %309 = addi %306, %308 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %310 = buffer %75#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i64>
    %311 = buffer %107#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i64>
    %312 = shli %310, %311 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %313 = trunci %312 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %314 = shli %75#7, %104#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %315 = trunci %314 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %316 = buffer %315, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer106"} : <i10>
    %317 = addi %313, %316 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %318 = buffer %317, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer107"} : <i10>
    %319 = addi %309, %318 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %320 = addi %319, %247 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %321 = buffer %320, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer108"} : <i10>
    %addressResult_22, %dataResult_23 = store[%321] %301 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %322 = shli %82#4, %114#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %323 = trunci %322 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %324 = buffer %82#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i64>
    %325 = buffer %110#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i64>
    %326 = shli %324, %325 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %327 = trunci %326 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %328 = buffer %323, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer109"} : <i10>
    %329 = addi %328, %327 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %330 = shli %82#6, %107#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %331 = buffer %330, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer110"} : <i64>
    %332 = trunci %331 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %333 = buffer %82#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i64>
    %334 = buffer %104#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i64>
    %335 = shli %333, %334 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %336 = trunci %335 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %337 = addi %332, %336 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %338 = addi %329, %337 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %339 = addi %338, %248 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%339] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %340 = subi %dataResult_25, %39#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %341 = muli %340, %45#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %342 = shrsi %341, %101#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %343 = shli %89#4, %114#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %344 = buffer %343, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer111"} : <i64>
    %345 = trunci %344 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %346 = shli %89#5, %110#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %347 = buffer %346, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer112"} : <i64>
    %348 = trunci %347 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %349 = addi %345, %348 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %350 = shli %89#6, %107#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %351 = trunci %350 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %352 = shli %89#7, %104#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %353 = trunci %352 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %354 = addi %351, %353 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %355 = buffer %354, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer113"} : <i10>
    %356 = addi %349, %355 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %357 = buffer %249, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i10>
    %358 = buffer %356, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer114"} : <i10>
    %359 = addi %358, %357 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %360 = buffer %359, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer115"} : <i10>
    %addressResult_26, %dataResult_27 = store[%360] %342 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %361 = addi %30, %31 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %362 = buffer %361, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer116"} : <i6>
    %363:2 = fork [2] %362 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %364 = trunci %363#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %365 = constant %96 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %366 = cmpi ult, %363#1, %365 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %367:11 = fork [11] %366 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %367#0, %364 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %368 = buffer %367#1, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer117"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %368, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %369 = buffer %367#2, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer118"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %369, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %370 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %371 = buffer %370, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %367#3, %371 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %367#10, %51#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %367#9, %58#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %367#8, %65#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %367#7, %72#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %372 = buffer %367#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer119"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %372, %80#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %367#5, %86#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %367#4, %92#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %373 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer120"} : <i32>
    %374 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %375 = constant %374 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %376 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %377 = constant %376 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %378 = addi %falseResult_33, %377 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %379 = buffer %378, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer121"} : <i32>
    %380:2 = fork [2] %379 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %381 = cmpi ne, %380#1, %375 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %382 = buffer %381, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer122"} : <i1>
    %383:4 = fork [4] %382 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %384 = buffer %383#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer123"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %384, %380#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %383#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %383#1, %373 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %383#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %385:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

