module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%97, %addressResult_8, %addressResult_10, %dataResult_11) %276#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%98, %addressResult_12, %addressResult_14, %dataResult_15) %276#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%99, %addressResult, %addressResult_6, %dataResult_7) %276#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %12#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer92"} : <i5>
    %5:7 = fork [7] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %6 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer103"} : <i32>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer104"} : <i32>
    %8 = mux %12#1 [%arg0, %7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = mux %12#2 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <>
    %result, %index = control_merge [%0#2, %11]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %13:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %14 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %16 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer93"} : <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer94"} : <i32>
    %18 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i5>
    %19 = mux %93#7 [%15, %18] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %22:7 = fork [7] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %23 = extui %22#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %24 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %25 = extui %22#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %26 = buffer %22#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %27 = extui %26 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %28 = buffer %22#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %30 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %31 = extui %22#5 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %32 = extui %22#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %33 = constant %101 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %34 = buffer %93#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %35 = buffer %34, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %36 = mux %35 [%17, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %40 = buffer %93#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %41 = buffer %40, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %42 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i32>
    %44 = mux %41 [%43, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %47:4 = fork [4] %46 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %48 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i5>
    %49 = mux %93#6 [%5#6, %48] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %50 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i5>
    %51 = mux %93#0 [%5#0, %50] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %55 = extui %54#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %57 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i5>
    %58 = mux %93#1 [%5#1, %57] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %61:2 = fork [2] %60 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %62 = extui %61#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %63:4 = fork [4] %62 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %64 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i5>
    %65 = mux %93#2 [%5#2, %64] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %68:2 = fork [2] %67 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %69 = extui %68#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %70:4 = fork [4] %69 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %71 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i5>
    %72 = mux %93#3 [%5#3, %71] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %75:2 = fork [2] %74 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %76 = extui %75#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %77:4 = fork [4] %76 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %78 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i5>
    %79 = mux %93#4 [%5#4, %78] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %82:2 = fork [2] %81 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %83 = extui %82#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %84:4 = fork [4] %83 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %85 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i5>
    %86 = mux %93#5 [%5#5, %85] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %89:2 = fork [2] %88 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %90 = extui %89#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %91:4 = fork [4] %90 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %92 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <>
    %result_4, %index_5 = control_merge [%13#1, %92]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %93:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %94 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <>
    %96:4 = fork [4] %95 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %97 = constant %96#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %98 = constant %96#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %99 = constant %96#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %100 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %101 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %102 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %103 = constant %102 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %104:3 = fork [3] %103 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %105 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %106 = constant %105 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %107:6 = fork [6] %106 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %108 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %109 = constant %108 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %110:6 = fork [6] %109 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %111 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %112 = constant %111 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %113:6 = fork [6] %112 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %114 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %115 = constant %114 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %116:6 = fork [6] %115 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %117 = shli %56#0, %116#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %118 = trunci %117 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %119 = shli %56#1, %113#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %120 = trunci %119 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %121 = addi %118, %120 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %122 = shli %56#2, %110#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %124 = shli %56#3, %107#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %127 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %129 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %131 = addi %128, %130 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %132 = buffer %23, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i10>
    %133 = addi %131, %132 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%133] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %134 = buffer %39#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %135 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %137 = subi %136, %134 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %138 = muli %137, %47#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %139 = shrsi %138, %104#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %140 = shli %63#0, %116#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %142 = shli %63#1, %113#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %144 = addi %141, %143 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %145 = shli %63#2, %110#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %147 = shli %63#3, %107#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %149 = addi %146, %148 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %150 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %152 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i10>
    %154 = addi %151, %153 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %155 = buffer %24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i10>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i10>
    %157 = addi %154, %156 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %158 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %160 = buffer %157, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i10>
    %161 = buffer %160, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %addressResult_6, %dataResult_7 = store[%162] %159 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %163 = shli %70#0, %116#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %164 = trunci %163 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %165 = shli %70#1, %113#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %166 = trunci %165 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %167 = addi %164, %166 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %168 = shli %70#2, %110#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %169 = trunci %168 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %170 = shli %70#3, %107#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %171 = trunci %170 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %172 = addi %169, %171 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %173 = buffer %167, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %174 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %175 = addi %173, %174 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %176 = buffer %25, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i10>
    %177 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i10>
    %178 = addi %177, %176 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%178] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %179 = buffer %dataResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %181 = subi %180, %39#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i32>
    %183 = muli %182, %47#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %184 = shrsi %183, %104#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %185 = shli %77#0, %116#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %186 = trunci %185 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %187 = shli %77#1, %113#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %188 = trunci %187 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %189 = addi %186, %188 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %190 = shli %77#2, %110#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %191 = trunci %190 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %192 = shli %77#3, %107#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %194 = addi %191, %193 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %195 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i10>
    %196 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i10>
    %197 = addi %195, %196 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i10>
    %199 = addi %198, %27 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %201 = buffer %200, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i10>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i10>
    %addressResult_10, %dataResult_11 = store[%202] %184 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %203 = shli %84#0, %116#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %204 = trunci %203 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %205 = shli %84#1, %113#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %206 = trunci %205 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %207 = addi %204, %206 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %208 = shli %84#2, %110#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %209 = trunci %208 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %210 = shli %84#3, %107#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %211 = trunci %210 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %212 = addi %209, %211 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %213 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i10>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i10>
    %215 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i10>
    %216 = addi %214, %215 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i10>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i10>
    %219 = addi %218, %30 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%219] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %220 = subi %dataResult_13, %39#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i32>
    %223 = muli %222, %47#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %224 = shrsi %223, %104#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %225 = shli %91#0, %116#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %226 = trunci %225 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %227 = shli %91#1, %113#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %228 = trunci %227 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %229 = addi %226, %228 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %230 = shli %91#2, %110#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %231 = trunci %230 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %232 = shli %91#3, %107#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %233 = trunci %232 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %234 = addi %231, %233 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %235 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i10>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i10>
    %237 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i10>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i10>
    %239 = addi %236, %238 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %240 = buffer %31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i10>
    %241 = addi %239, %240 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %242 = buffer %224, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i32>
    %243 = buffer %242, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i32>
    %244 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i10>
    %245 = buffer %244, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i10>
    %addressResult_14, %dataResult_15 = store[%245] %243 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %246 = addi %32, %33 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %247:2 = fork [2] %246 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %248 = buffer %247#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i6>
    %249 = trunci %248 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %250 = constant %100 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %251 = cmpi ult, %247#1, %250 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %252 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i1>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i1>
    %254:11 = fork [11] %253 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %254#0, %249 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %255 = buffer %254#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i1>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %256, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %257 = buffer %254#9, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %257, %47#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %258 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %254#7, %259 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_22, %falseResult_23 = cond_br %254#1, %54#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %254#2, %61#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %254#3, %68#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %254#4, %75#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %254#5, %82#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %254#6, %89#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %trueResult_34, %falseResult_35 = cond_br %254#10, %96#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %260 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %261 = buffer %260, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i32>
    %262 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %263 = constant %265 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %264 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %265 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %266 = addi %262, %263 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %267 = buffer %266, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i6>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i6>
    %269:2 = fork [2] %268 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %270 = trunci %269#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %271 = constant %264 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %272 = cmpi ult, %269#1, %271 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %273:4 = fork [4] %272 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %274 = buffer %273#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i1>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %275, %270 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %trueResult_38, %falseResult_39 = cond_br %273#1, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %273#2, %261 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %273#3, %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %276:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

