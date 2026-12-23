module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%90, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %326#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%91, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %326#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%92, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %326#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = buffer %trueResult_48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i32>
    %4 = mux %13#0 [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5:7 = fork [7] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = buffer %13#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %7 = mux %6 [%arg0, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %13#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %9 = buffer %trueResult_52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i32>
    %10 = mux %8 [%arg1, %9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %trueResult_54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <>
    %result, %index = control_merge [%0#2, %12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %14:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %15 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %16 = extui %15 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %17 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i5>
    %18 = mux %88#0 [%16, %17] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %20:8 = fork [8] %19 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %21 = extui %20#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %22 = buffer %20#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %23 = extui %22 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %24 = extui %20#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %25 = extui %20#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %26 = buffer %20#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %27 = extui %26 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %28 = extui %20#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %29 = extui %20#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %30 = constant %94 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %31 = extui %20#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %32 = constant %95 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %33 = buffer %88#7, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i1>
    %34 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %36 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i32>
    %38 = mux %33 [%37, %35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %39:7 = fork [7] %38 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %40 = buffer %88#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %41 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %42 = mux %40 [%10, %41] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %44:7 = fork [7] %43 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %45 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i32>
    %47 = mux %88#9 [%5#6, %46] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = mux %88#1 [%5#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %52 = extui %51#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %53:8 = fork [8] %52 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %54 = mux %88#2 [%5#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %58 = extui %57#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %59:8 = fork [8] %58 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %60 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %61 = mux %88#3 [%5#2, %60] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %63 = buffer %62#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %65 = extui %64 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %66:8 = fork [8] %65 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %67 = mux %88#4 [%5#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %71 = extui %70#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %72:8 = fork [8] %71 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %73 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i32>
    %74 = mux %88#5 [%5#4, %73] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %77 = buffer %76#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %78 = extui %77 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %79:8 = fork [8] %78 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %80 = mux %88#6 [%5#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %84 = extui %83#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %85:8 = fork [8] %84 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %86 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <>
    %result_4, %index_5 = control_merge [%14#1, %87]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %88:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %89:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %90 = constant %89#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %91 = constant %89#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %92 = constant %89#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %93 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %94 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %95 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %96 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %97 = constant %96 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %98:6 = fork [6] %97 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %99 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %100 = constant %99 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %101:12 = fork [12] %100 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %102 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %103 = constant %102 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %104:12 = fork [12] %103 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %105 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %106 = constant %105 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %107:12 = fork [12] %106 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %108 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %109 = constant %108 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %110:12 = fork [12] %109 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %111 = shli %53#0, %110#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %113 = shli %53#1, %107#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %115 = addi %112, %114 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %116 = shli %53#2, %104#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %118 = shli %53#3, %101#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %120 = addi %117, %119 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %121 = addi %115, %120 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %122 = buffer %21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i10>
    %123 = addi %121, %122 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%123] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %124 = subi %dataResult, %39#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %125 = muli %124, %44#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %126 = shrsi %125, %98#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %127 = shli %59#0, %110#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %129 = shli %59#1, %107#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %131 = addi %128, %130 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %132 = shli %59#2, %104#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %134 = shli %59#3, %101#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %135 = trunci %134 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %136 = addi %133, %135 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %137 = addi %131, %136 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %138 = addi %137, %23 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i10>
    %140 = buffer %139, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i10>
    %addressResult_6, %dataResult_7 = store[%140] %126 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %141 = shli %66#0, %110#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %142 = trunci %141 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %143 = shli %66#1, %107#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %144 = trunci %143 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %145 = addi %142, %144 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %146 = shli %66#2, %104#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %148 = shli %66#3, %101#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %150 = addi %147, %149 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %151 = addi %145, %150 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %152 = buffer %24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i10>
    %153 = addi %151, %152 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%153] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %154 = subi %dataResult_9, %39#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %155 = muli %154, %44#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %156 = shrsi %155, %98#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %157 = shli %72#0, %110#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %158 = trunci %157 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %159 = shli %72#1, %107#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %161 = addi %158, %160 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %162 = shli %72#2, %104#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %163 = trunci %162 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %164 = shli %72#3, %101#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %166 = addi %163, %165 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %167 = addi %161, %166 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %168 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i10>
    %169 = addi %167, %168 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %170 = buffer %169, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i10>
    %addressResult_10, %dataResult_11 = store[%170] %156 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %171 = shli %79#0, %110#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %173 = shli %79#1, %107#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %174 = trunci %173 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %175 = addi %172, %174 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %176 = shli %79#2, %104#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %178 = shli %79#3, %101#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %179 = trunci %178 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %180 = addi %177, %179 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %181 = addi %175, %180 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %182 = addi %181, %27 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%182] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %183 = subi %dataResult_13, %39#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %184 = muli %183, %44#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %185 = shrsi %184, %98#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %186 = shli %85#0, %110#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %187 = trunci %186 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %188 = shli %85#1, %107#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %189 = trunci %188 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %190 = addi %187, %189 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %191 = shli %85#2, %104#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %192 = trunci %191 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %193 = shli %85#3, %101#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %194 = trunci %193 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %195 = addi %192, %194 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %196 = addi %190, %195 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %197 = buffer %28, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i10>
    %198 = addi %196, %197 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %199 = buffer %198, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i10>
    %addressResult_14, %dataResult_15 = store[%199] %185 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %200 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %201 = buffer %200, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i6>
    %202:6 = fork [6] %201 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %203 = extui %202#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %204 = extui %202#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %205 = extui %202#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %206 = extui %202#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %207 = extui %202#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %208 = buffer %202#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i6>
    %209 = buffer %208, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i6>
    %210 = extui %209 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %211 = shli %53#4, %110#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %212 = trunci %211 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %213 = shli %53#5, %107#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %214 = trunci %213 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %215 = addi %212, %214 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %216 = shli %53#6, %104#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %217 = trunci %216 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %218 = shli %53#7, %101#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %219 = trunci %218 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %220 = addi %217, %219 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %221 = addi %215, %220 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %222 = addi %221, %203 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%222] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %223 = subi %dataResult_17, %39#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %224 = muli %223, %44#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %225 = shrsi %224, %98#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %226 = shli %59#4, %110#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %227 = trunci %226 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %228 = shli %59#5, %107#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %229 = trunci %228 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %230 = addi %227, %229 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %231 = shli %59#6, %104#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %232 = trunci %231 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %233 = shli %59#7, %101#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %234 = trunci %233 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %235 = addi %232, %234 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %236 = addi %230, %235 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %237 = buffer %204, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %238 = buffer %236, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %239 = addi %238, %237 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_18, %dataResult_19 = store[%239] %225 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %240 = shli %66#4, %110#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %241 = trunci %240 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %242 = shli %66#5, %107#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %243 = trunci %242 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %244 = addi %241, %243 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %245 = shli %66#6, %104#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %246 = trunci %245 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %247 = shli %66#7, %101#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %248 = trunci %247 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %249 = addi %246, %248 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %250 = addi %244, %249 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %251 = addi %250, %205 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%251] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %252 = subi %dataResult_21, %39#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %253 = muli %252, %44#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %254 = shrsi %253, %98#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %255 = shli %72#4, %110#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %256 = trunci %255 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %257 = shli %72#5, %107#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %258 = trunci %257 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %259 = addi %256, %258 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %260 = shli %72#6, %104#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %261 = trunci %260 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %262 = shli %72#7, %101#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %263 = trunci %262 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %264 = addi %261, %263 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %265 = addi %259, %264 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %266 = addi %265, %206 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %268 = buffer %267, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i10>
    %addressResult_22, %dataResult_23 = store[%268] %254 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %269 = shli %79#4, %110#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %270 = trunci %269 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %271 = shli %79#5, %107#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %272 = trunci %271 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %273 = addi %270, %272 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %274 = shli %79#6, %104#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %275 = trunci %274 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %276 = shli %79#7, %101#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %277 = trunci %276 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %278 = addi %275, %277 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %279 = addi %273, %278 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %280 = addi %279, %207 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%280] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %281 = subi %dataResult_25, %39#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %282 = muli %281, %44#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %283 = shrsi %282, %98#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %284 = shli %85#4, %110#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %285 = trunci %284 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %286 = shli %85#5, %107#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %287 = trunci %286 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %288 = addi %285, %287 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %289 = shli %85#6, %104#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %290 = trunci %289 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %291 = shli %85#7, %101#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %292 = trunci %291 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %293 = addi %290, %292 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %294 = addi %288, %293 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %295 = buffer %294, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %296 = addi %295, %210 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %addressResult_26, %dataResult_27 = store[%296] %283 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %297 = addi %29, %30 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %298:2 = fork [2] %297 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %299 = trunci %298#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %300 = constant %93 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %301 = cmpi ult, %298#1, %300 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %302 = buffer %301, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %303:11 = fork [11] %302 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %303#0, %299 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %304 = buffer %303#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %304, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %305 = buffer %303#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %306 = buffer %305, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %306, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %303#3, %47 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %307 = buffer %303#10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %307, %51#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %308 = buffer %303#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %308, %57#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %309 = buffer %62#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %303#8, %309 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %310 = buffer %303#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %310, %70#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %311 = buffer %303#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %311, %76#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %312 = buffer %303#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %312, %83#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %303#4, %89#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %313 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %314 = constant %313 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %315 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %316 = constant %315 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %317 = addi %falseResult_33, %316 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %318:2 = fork [2] %317 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %319 = cmpi ne, %318#1, %314 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %320:4 = fork [4] %319 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %321 = buffer %318#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i32>
    %322 = buffer %320#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %322, %321 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %323 = buffer %320#2, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %323, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %324 = buffer %320#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i1>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %325, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %320#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %326:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

