module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%94, %addressResult_8, %addressResult_10, %dataResult_11) %252#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%95, %addressResult_12, %addressResult_14, %dataResult_15) %252#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%96, %addressResult, %addressResult_6, %dataResult_7) %252#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %12#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i5>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %7 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer80"} : <i32>
    %8 = mux %12#1 [%arg0, %7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i32>
    %10 = mux %12#2 [%arg1, %9] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer82"} : <>
    %result, %index = control_merge [%0#2, %11]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %13:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %14 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %16 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %18 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %19 = mux %92#7 [%15, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %22:7 = fork [7] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %23 = buffer %22#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %24 = extui %23 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %25 = buffer %22#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %27 = buffer %22#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %28 = extui %27 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %29 = buffer %22#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %30 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %31 = buffer %22#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %33 = buffer %22#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %34 = extui %33 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %35 = extui %22#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %36 = constant %98 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %37 = buffer %92#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i1>
    %38 = mux %37 [%17, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %41:4 = fork [4] %40 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %42 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %43 = buffer %92#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %44 = mux %43 [%42, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %48 = buffer %92#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %49 = mux %48 [%6#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %50 = buffer %92#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %51 = mux %50 [%6#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %55 = extui %54#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %57 = buffer %92#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %58 = mux %57 [%6#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %61:2 = fork [2] %60 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %62 = extui %61#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %63:4 = fork [4] %62 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %64 = buffer %92#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %65 = mux %64 [%6#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %68:2 = fork [2] %67 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %69 = extui %68#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %70:4 = fork [4] %69 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %71 = buffer %92#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %72 = mux %71 [%6#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i5>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i5>
    %75:2 = fork [2] %74 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %76 = extui %75#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %77:4 = fork [4] %76 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %78 = buffer %92#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %79 = mux %78 [%6#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i5>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i5>
    %82:2 = fork [2] %81 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %83 = extui %82#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %84:4 = fork [4] %83 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %85 = buffer %92#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i1>
    %86 = mux %85 [%6#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i5>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i5>
    %89:2 = fork [2] %88 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %90 = extui %89#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %91:4 = fork [4] %90 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%13#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %92:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %93:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %94 = constant %93#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %95 = constant %93#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %96 = constant %93#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %98 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %99 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %100 = constant %99 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %101:3 = fork [3] %100 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %102 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %103 = constant %102 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %104:6 = fork [6] %103 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %105 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %106 = constant %105 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %107:6 = fork [6] %106 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %108 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %109 = constant %108 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %110:6 = fork [6] %109 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %111 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %112 = constant %111 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %113:6 = fork [6] %112 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %114 = shli %56#0, %113#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %115 = trunci %114 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %116 = shli %56#1, %110#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %118 = addi %115, %117 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %119 = shli %56#2, %107#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %120 = trunci %119 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %121 = shli %56#3, %104#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %122 = trunci %121 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %123 = addi %120, %122 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %124 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %125 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %126 = addi %124, %125 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %128 = addi %127, %24 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%128] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %129 = subi %dataResult, %41#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %130 = muli %129, %47#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %131 = shrsi %130, %101#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %132 = shli %63#0, %113#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %134 = shli %63#1, %110#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %135 = trunci %134 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %136 = addi %133, %135 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %137 = shli %63#2, %107#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %139 = shli %63#3, %104#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %140 = trunci %139 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %141 = addi %138, %140 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %142 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %143 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i10>
    %144 = addi %142, %143 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i10>
    %146 = addi %145, %26 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %147 = buffer %146, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i10>
    %addressResult_6, %dataResult_7 = store[%147] %131 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %148 = shli %70#0, %113#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %150 = shli %70#1, %110#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %151 = trunci %150 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %152 = addi %149, %151 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %153 = shli %70#2, %107#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %155 = shli %70#3, %104#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %156 = trunci %155 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %157 = addi %154, %156 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %158 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i10>
    %159 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i10>
    %160 = addi %158, %159 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i10>
    %162 = addi %161, %28 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%162] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %163 = subi %dataResult_9, %41#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %164 = muli %163, %47#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %165 = shrsi %164, %101#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %166 = shli %77#0, %113#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %168 = shli %77#1, %110#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %169 = trunci %168 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %170 = addi %167, %169 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %171 = shli %77#2, %107#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %173 = shli %77#3, %104#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %174 = trunci %173 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %175 = addi %172, %174 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %176 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i10>
    %177 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %178 = addi %176, %177 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i10>
    %180 = addi %179, %30 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %181 = buffer %180, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i10>
    %addressResult_10, %dataResult_11 = store[%181] %165 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %182 = shli %84#0, %113#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %183 = trunci %182 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %184 = shli %84#1, %110#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %185 = trunci %184 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %186 = addi %183, %185 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %187 = shli %84#2, %107#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %188 = trunci %187 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %189 = shli %84#3, %104#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %190 = trunci %189 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %191 = addi %188, %190 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %192 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i10>
    %193 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i10>
    %194 = addi %192, %193 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i10>
    %196 = addi %195, %32 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%196] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %197 = subi %dataResult_13, %41#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %198 = muli %197, %47#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %199 = shrsi %198, %101#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %200 = shli %91#0, %113#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %201 = trunci %200 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %202 = shli %91#1, %110#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %203 = trunci %202 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %204 = addi %201, %203 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %205 = shli %91#2, %107#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %206 = trunci %205 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %207 = shli %91#3, %104#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %208 = trunci %207 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %209 = addi %206, %208 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %210 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i10>
    %211 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i10>
    %212 = addi %210, %211 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i10>
    %214 = buffer %213, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i10>
    %215 = addi %214, %34 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %216 = buffer %215, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i10>
    %addressResult_14, %dataResult_15 = store[%216] %199 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %217 = addi %35, %36 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i6>
    %219:2 = fork [2] %218 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %220 = trunci %219#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %221 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %222 = cmpi ult, %219#1, %221 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i1>
    %224:11 = fork [11] %223 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %225 = buffer %220, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i5>
    %trueResult, %falseResult = cond_br %224#0, %225 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %226 = buffer %224#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %226, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %227 = buffer %224#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %227, %47#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %228 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %224#7, %229 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %230 = buffer %54#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %trueResult_22, %falseResult_23 = cond_br %224#1, %230 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %231 = buffer %61#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %224#2, %231 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %232 = buffer %68#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %224#3, %232 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %233 = buffer %75#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %224#4, %233 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %234 = buffer %82#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %224#5, %234 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %235 = buffer %89#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %224#6, %235 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %236 = buffer %93#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <>
    %trueResult_34, %falseResult_35 = cond_br %224#10, %236 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %237 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %238 = constant %240 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %239 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %240 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %241 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i6>
    %242 = addi %241, %238 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i6>
    %244:2 = fork [2] %243 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %245 = buffer %244#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i6>
    %246 = trunci %245 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %247 = constant %239 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %248 = cmpi ult, %244#1, %247 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %249:4 = fork [4] %248 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %250 = buffer %249#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %250, %246 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %trueResult_38, %falseResult_39 = cond_br %249#1, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %249#2, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %251 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <>
    %trueResult_42, %falseResult_43 = cond_br %249#3, %251 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %252:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

