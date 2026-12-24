module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%87, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %359#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%88, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %359#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%89, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %359#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = mux %9#0 [%2, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = mux %9#1 [%arg0, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %9#2 [%arg1, %trueResult_52] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_54]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %14 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %18 = mux %84#0 [%13, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %20:8 = fork [8] %19 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %21 = buffer %20#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %22 = extui %21 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %23 = buffer %20#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %24 = extui %23 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %25 = buffer %20#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %27 = buffer %20#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %28 = extui %27 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %29 = buffer %20#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %30 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %31 = buffer %20#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %32 = extui %31 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %33 = extui %20#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %34 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %35 = extui %20#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %36 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %37 = buffer %84#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %38 = mux %37 [%15, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %41:7 = fork [7] %40 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %42 = buffer %84#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %43 = mux %42 [%17, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %46:7 = fork [7] %45 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %47 = buffer %trueResult_32, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <i32>
    %48 = mux %84#9 [%6#6, %47] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = mux %84#1 [%6#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %52 = extui %51#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %53:8 = fork [8] %52 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %54 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i32>
    %55 = mux %84#2 [%6#1, %54] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %58 = extui %57#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %59:8 = fork [8] %58 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %60 = mux %84#3 [%6#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %63 = extui %62#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %64:8 = fork [8] %63 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %65 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i32>
    %66 = mux %84#4 [%6#3, %65] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %68:2 = fork [2] %67 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %69 = extui %68#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %70:8 = fork [8] %69 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %71 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i32>
    %72 = mux %84#5 [%6#4, %71] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %75 = extui %74#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %76:8 = fork [8] %75 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %77 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i32>
    %78 = mux %84#6 [%6#5, %77] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %80:2 = fork [2] %79 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %81 = extui %80#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %82:8 = fork [8] %81 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%10#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %83 = buffer %index_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %84:10 = fork [10] %83 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %85 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <>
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
    %108 = shli %53#0, %107#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %110 = shli %53#1, %104#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %113 = shli %53#2, %101#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %115 = shli %53#3, %98#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %118 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %119 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %120 = addi %118, %119 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %122 = addi %121, %22 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%122] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %123 = subi %dataResult, %41#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %124 = muli %123, %46#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %125 = shrsi %124, %95#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %126 = shli %59#0, %107#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %127 = trunci %126 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %128 = shli %59#1, %104#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %129 = trunci %128 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %130 = addi %127, %129 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %131 = shli %59#2, %101#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %132 = trunci %131 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %133 = shli %59#3, %98#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %134 = trunci %133 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %135 = addi %132, %134 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %136 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i10>
    %137 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i10>
    %138 = addi %136, %137 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %140 = addi %139, %24 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %141 = buffer %140, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %addressResult_6, %dataResult_7 = store[%141] %125 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %142 = shli %64#0, %107#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %144 = shli %64#1, %104#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %145 = trunci %144 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %146 = addi %143, %145 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %147 = shli %64#2, %101#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %149 = shli %64#3, %98#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %150 = trunci %149 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %151 = addi %148, %150 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %152 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %153 = buffer %151, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %154 = addi %152, %153 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i10>
    %156 = addi %155, %26 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%156] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %157 = subi %dataResult_9, %41#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %158 = muli %157, %46#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %159 = shrsi %158, %95#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %160 = shli %70#0, %107#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %161 = trunci %160 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %162 = shli %70#1, %104#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %163 = trunci %162 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %164 = addi %161, %163 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %165 = shli %70#2, %101#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %166 = trunci %165 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %167 = shli %70#3, %98#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %168 = trunci %167 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %169 = addi %166, %168 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %170 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i10>
    %171 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %172 = addi %170, %171 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %174 = buffer %173, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %175 = addi %174, %28 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %176 = buffer %175, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %addressResult_10, %dataResult_11 = store[%176] %159 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %177 = shli %76#0, %107#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %178 = trunci %177 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %179 = shli %76#1, %104#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %180 = trunci %179 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %181 = addi %178, %180 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %182 = shli %76#2, %101#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %183 = trunci %182 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %184 = shli %76#3, %98#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %185 = trunci %184 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %186 = addi %183, %185 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %187 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i10>
    %188 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i10>
    %189 = addi %187, %188 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i10>
    %191 = addi %190, %30 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%191] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %192 = subi %dataResult_13, %41#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %193 = muli %192, %46#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %194 = shrsi %193, %95#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %195 = shli %82#0, %107#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %196 = trunci %195 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %197 = shli %82#1, %104#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %198 = trunci %197 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %199 = addi %196, %198 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %200 = shli %82#2, %101#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %201 = trunci %200 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %202 = shli %82#3, %98#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %203 = trunci %202 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %204 = addi %201, %203 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %205 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i10>
    %206 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i10>
    %207 = addi %205, %206 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i10>
    %209 = buffer %208, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i10>
    %210 = addi %209, %32 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %211 = buffer %210, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %addressResult_14, %dataResult_15 = store[%211] %194 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %212 = addi %35, %36 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i6>
    %214:6 = fork [6] %213 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %215 = extui %214#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %216 = extui %214#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %217 = extui %214#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %218 = extui %214#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %219 = extui %214#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %220 = buffer %214#5, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i6>
    %221 = extui %220 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %222 = shli %53#4, %107#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %223 = trunci %222 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %224 = shli %53#5, %104#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %225 = trunci %224 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %226 = addi %223, %225 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %227 = shli %53#6, %101#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %228 = trunci %227 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %229 = shli %53#7, %98#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %230 = trunci %229 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %231 = addi %228, %230 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %232 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i10>
    %233 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i10>
    %234 = addi %232, %233 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i10>
    %236 = addi %235, %215 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%236] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %237 = buffer %41#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %238 = subi %dataResult_17, %237 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %239 = muli %238, %46#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %240 = shrsi %239, %95#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %241 = shli %59#4, %107#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %242 = trunci %241 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %243 = shli %59#5, %104#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %244 = trunci %243 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %245 = addi %242, %244 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %246 = shli %59#6, %101#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %247 = trunci %246 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %248 = shli %59#7, %98#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %249 = trunci %248 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %250 = addi %247, %249 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %251 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i10>
    %252 = buffer %250, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i10>
    %253 = addi %251, %252 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %254 = buffer %253, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i10>
    %255 = addi %254, %216 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %256 = buffer %255, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i10>
    %addressResult_18, %dataResult_19 = store[%256] %240 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %257 = shli %64#4, %107#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %258 = trunci %257 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %259 = shli %64#5, %104#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %260 = trunci %259 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %261 = addi %258, %260 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %262 = shli %64#6, %101#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %263 = trunci %262 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %264 = shli %64#7, %98#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %265 = trunci %264 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %266 = addi %263, %265 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %267 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i10>
    %268 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i10>
    %269 = addi %267, %268 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %270 = buffer %269, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i10>
    %271 = addi %270, %217 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%271] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %272 = subi %dataResult_21, %41#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %273 = muli %272, %46#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %274 = shrsi %273, %95#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %275 = shli %70#4, %107#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %276 = trunci %275 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %277 = shli %70#5, %104#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %278 = trunci %277 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %279 = addi %276, %278 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %280 = shli %70#6, %101#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %281 = trunci %280 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %282 = shli %70#7, %98#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %283 = trunci %282 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %284 = addi %281, %283 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %285 = buffer %279, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i10>
    %286 = buffer %285, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i10>
    %287 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i10>
    %288 = addi %286, %287 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %289 = buffer %218, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i10>
    %290 = buffer %288, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i10>
    %291 = addi %290, %289 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %292 = buffer %291, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i10>
    %addressResult_22, %dataResult_23 = store[%292] %274 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %293 = shli %76#4, %107#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %294 = trunci %293 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %295 = shli %76#5, %104#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %296 = trunci %295 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %297 = addi %294, %296 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %298 = shli %76#6, %101#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %299 = trunci %298 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %300 = shli %76#7, %98#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %301 = trunci %300 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %302 = addi %299, %301 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %303 = buffer %297, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i10>
    %304 = buffer %302, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i10>
    %305 = addi %303, %304 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %306 = buffer %305, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i10>
    %307 = addi %306, %219 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%307] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %308 = subi %dataResult_25, %41#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %309 = muli %308, %46#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %310 = shrsi %309, %95#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %311 = shli %82#4, %107#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %312 = trunci %311 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %313 = shli %82#5, %104#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %314 = trunci %313 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %315 = addi %312, %314 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %316 = shli %82#6, %101#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %317 = trunci %316 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %318 = shli %82#7, %98#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %319 = trunci %318 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %320 = addi %317, %319 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %321 = buffer %315, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i10>
    %322 = buffer %320, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i10>
    %323 = addi %321, %322 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %324 = buffer %323, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i10>
    %325 = buffer %324, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i10>
    %326 = addi %325, %221 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %addressResult_26, %dataResult_27 = store[%326] %310 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %327 = addi %33, %34 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i6>
    %329:2 = fork [2] %328 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %330 = buffer %329#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i6>
    %331 = trunci %330 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %332 = constant %90 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %333 = cmpi ult, %329#1, %332 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %334:11 = fork [11] %333 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %335 = buffer %334#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i1>
    %trueResult, %falseResult = cond_br %335, %331 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %336 = buffer %334#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %336, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %337 = buffer %334#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %337, %46#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %338 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %334#3, %339 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %340 = buffer %51#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %341 = buffer %334#10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %341, %340 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %342 = buffer %57#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %334#9, %342 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %343 = buffer %62#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %344 = buffer %334#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %344, %343 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %345 = buffer %68#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %334#7, %345 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %346 = buffer %74#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %334#6, %346 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %347 = buffer %80#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %334#5, %347 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %348 = buffer %334#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %348, %86#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %349 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %350 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %351 = constant %350 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %352 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %353 = constant %352 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %354 = addi %349, %353 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %355 = buffer %354, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i32>
    %356:2 = fork [2] %355 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %357 = cmpi ne, %356#1, %351 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %358:4 = fork [4] %357 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %358#3, %356#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %358#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %358#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %358#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %359:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

