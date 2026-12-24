module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%95, %addressResult_8, %addressResult_10, %dataResult_11) %232#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%96, %addressResult_12, %addressResult_14, %dataResult_15) %232#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%97, %addressResult, %addressResult_6, %dataResult_7) %232#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %9#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5:7 = fork [7] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %6 = buffer %9#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i1>
    %7 = mux %6 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %9#2 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %12 = extui %11 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %13 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %14 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i5>
    %16 = mux %92#7 [%12, %15] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %18:7 = fork [7] %17 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %19 = buffer %18#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %20 = extui %19 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %21 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %22 = extui %21 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %23 = extui %18#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %24 = buffer %18#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %25 = buffer %24, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %27 = buffer %18#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %28 = extui %27 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %29 = buffer %18#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %30 = buffer %29, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %31 = extui %30 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %32 = buffer %18#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %33 = extui %32 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %34 = constant %99 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %35 = buffer %92#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %36 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %37 = buffer %36, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i32>
    %38 = mux %35 [%13, %37] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %41:4 = fork [4] %40 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %42 = buffer %92#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %43 = mux %42 [%14, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %46:4 = fork [4] %45 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %47 = buffer %92#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %48 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i5>
    %49 = mux %47 [%5#6, %48] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %50 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i5>
    %51 = mux %92#0 [%5#0, %50] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %55 = extui %54#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %57 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i5>
    %58 = mux %92#1 [%5#1, %57] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %61:2 = fork [2] %60 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %62 = extui %61#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %63:4 = fork [4] %62 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %64 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i5>
    %65 = mux %92#2 [%5#2, %64] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %68:2 = fork [2] %67 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %69 = extui %68#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %70:4 = fork [4] %69 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %71 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i5>
    %72 = mux %92#3 [%5#3, %71] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %75 = extui %74#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i64>
    %77:4 = fork [4] %76 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %78 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i5>
    %79 = mux %92#4 [%5#4, %78] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i5>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i5>
    %82:2 = fork [2] %81 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %83 = extui %82#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %84:4 = fork [4] %83 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %85 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i5>
    %86 = mux %92#5 [%5#5, %85] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i5>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i5>
    %89:2 = fork [2] %88 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %90 = extui %89#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %91:4 = fork [4] %90 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%10#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %92:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %93 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <>
    %94:4 = fork [4] %93 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %95 = constant %94#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %96 = constant %94#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %97 = constant %94#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %98 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %99 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %100 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %101 = constant %100 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %102:3 = fork [3] %101 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %103 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %104 = constant %103 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %105:6 = fork [6] %104 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %106 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %107 = constant %106 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %108:6 = fork [6] %107 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %109 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %110 = constant %109 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %111:6 = fork [6] %110 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %112 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %113 = constant %112 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %114:6 = fork [6] %113 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %115 = shli %56#0, %114#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %117 = shli %56#1, %111#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %118 = trunci %117 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %119 = addi %116, %118 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %120 = shli %56#2, %108#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %122 = shli %56#3, %105#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %124 = addi %121, %123 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %125 = addi %119, %124 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %127 = addi %126, %20 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%127] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %128 = subi %dataResult, %41#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %129 = muli %128, %46#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %130 = shrsi %129, %102#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %131 = shli %63#0, %114#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %132 = trunci %131 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %133 = shli %63#1, %111#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %134 = trunci %133 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %135 = addi %132, %134 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %136 = shli %63#2, %108#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %137 = trunci %136 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %138 = shli %63#3, %105#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %140 = addi %137, %139 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %141 = addi %135, %140 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %143 = addi %142, %22 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %144 = buffer %143, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %addressResult_6, %dataResult_7 = store[%144] %130 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %145 = shli %70#0, %114#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %147 = shli %70#1, %111#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %149 = addi %146, %148 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %150 = shli %70#2, %108#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %151 = trunci %150 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %152 = shli %70#3, %105#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %153 = trunci %152 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %154 = addi %151, %153 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %155 = addi %149, %154 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %156 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i10>
    %157 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i10>
    %158 = addi %157, %156 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%158] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %159 = subi %dataResult_9, %41#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %160 = muli %159, %46#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %161 = shrsi %160, %102#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %162 = shli %77#0, %114#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %163 = trunci %162 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %164 = shli %77#1, %111#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %166 = addi %163, %165 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %167 = shli %77#2, %108#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %168 = trunci %167 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %169 = shli %77#3, %105#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %170 = trunci %169 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %171 = addi %168, %170 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %172 = addi %166, %171 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i10>
    %174 = buffer %173, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %175 = addi %174, %26 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%175] %161 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %176 = shli %84#0, %114#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %178 = shli %84#1, %111#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %179 = trunci %178 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %180 = addi %177, %179 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %181 = shli %84#2, %108#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %182 = trunci %181 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %183 = shli %84#3, %105#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %184 = trunci %183 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %185 = addi %182, %184 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %186 = addi %180, %185 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %188 = addi %187, %28 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%188] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %189 = subi %dataResult_13, %41#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %190 = muli %189, %46#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %191 = shrsi %190, %102#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %192 = shli %91#0, %114#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %194 = shli %91#1, %111#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %195 = trunci %194 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %196 = addi %193, %195 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %197 = shli %91#2, %108#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %198 = trunci %197 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %199 = shli %91#3, %105#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %200 = trunci %199 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %201 = addi %198, %200 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %202 = addi %196, %201 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %204 = addi %203, %31 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %205 = buffer %204, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %addressResult_14, %dataResult_15 = store[%205] %191 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %206 = addi %33, %34 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %207:2 = fork [2] %206 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %208 = trunci %207#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %209 = constant %98 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %210 = cmpi ult, %207#1, %209 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %211:11 = fork [11] %210 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %211#0, %208 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %212 = buffer %211#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %212, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %213 = buffer %211#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %213, %46#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %214 = buffer %49, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %211#7, %215 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_22, %falseResult_23 = cond_br %211#1, %54#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %211#2, %61#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %211#3, %68#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %216 = buffer %74#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %211#4, %216 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %211#5, %82#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %211#6, %89#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %217 = buffer %211#10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %217, %94#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %218 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %219 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i5>
    %220 = extui %219 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %221 = constant %223 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %222 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %223 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %224 = addi %220, %221 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %225 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i6>
    %226:2 = fork [2] %225 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %227 = trunci %226#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %228 = constant %222 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %229 = cmpi ult, %226#1, %228 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %230:4 = fork [4] %229 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %230#0, %227 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %231 = buffer %230#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %231, %218 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %230#2, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %230#3, %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %232:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

