module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%84, %addressResult_8, %addressResult_10, %dataResult_11) %215#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%85, %addressResult_12, %addressResult_14, %dataResult_15) %215#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%86, %addressResult, %addressResult_6, %dataResult_7) %215#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i5>
    %4 = mux %10#0 [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %7 = mux %10#1 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %10#2 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %11 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %13 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %14 = extui %13 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %15 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %16 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %17 = mux %81#7 [%14, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %19:7 = fork [7] %18 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %20 = buffer %19#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %21 = extui %20 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %22 = buffer %19#1, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %23 = extui %22 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %24 = buffer %19#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %25 = extui %24 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %26 = buffer %19#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %27 = buffer %26, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %28 = extui %27 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %29 = buffer %19#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %30 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %31 = extui %19#5 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %32 = extui %19#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %33 = constant %88 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %34 = buffer %81#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %35 = mux %34 [%15, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %38:4 = fork [4] %37 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %39 = buffer %81#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %40 = mux %39 [%16, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %44 = mux %81#6 [%6#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %45 = mux %81#0 [%6#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %49 = extui %48#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %50:4 = fork [4] %49 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %51 = mux %81#1 [%6#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %55 = extui %54#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %57 = mux %81#2 [%6#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %60:2 = fork [2] %59 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %61 = extui %60#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %62:4 = fork [4] %61 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %63 = mux %81#3 [%6#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %66:2 = fork [2] %65 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %67 = extui %66#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %68:4 = fork [4] %67 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %69 = mux %81#4 [%6#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %72:2 = fork [2] %71 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %73 = extui %72#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %74:4 = fork [4] %73 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %75 = mux %81#5 [%6#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i5>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i5>
    %78:2 = fork [2] %77 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %79 = extui %78#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %80:4 = fork [4] %79 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%12#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %81:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %82 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <>
    %83:4 = fork [4] %82 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %84 = constant %83#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %85 = constant %83#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %86 = constant %83#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %87 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %88 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %89 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %90 = constant %89 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %91:3 = fork [3] %90 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %92 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %93 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %94:6 = fork [6] %93 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %95 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %96 = constant %95 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %97:6 = fork [6] %96 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %98 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %99 = constant %98 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %100:6 = fork [6] %99 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %101 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %102 = constant %101 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %103:6 = fork [6] %102 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %104 = shli %50#0, %103#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %105 = trunci %104 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %106 = shli %50#1, %100#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %107 = trunci %106 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %108 = addi %105, %107 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %109 = shli %50#2, %97#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %111 = shli %50#3, %94#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %113 = addi %110, %112 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %114 = addi %108, %113 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %115 = addi %114, %21 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%115] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %116 = subi %dataResult, %38#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %117 = muli %116, %43#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %118 = shrsi %117, %91#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %119 = shli %56#0, %103#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %120 = trunci %119 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %121 = shli %56#1, %100#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %122 = trunci %121 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %123 = addi %120, %122 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %124 = shli %56#2, %97#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %126 = shli %56#3, %94#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %127 = trunci %126 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %128 = addi %125, %127 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %129 = addi %123, %128 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %131 = buffer %130, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %132 = addi %131, %23 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_6, %dataResult_7 = store[%132] %118 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %133 = shli %62#0, %103#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %134 = trunci %133 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %135 = shli %62#1, %100#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %137 = addi %134, %136 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %138 = shli %62#2, %97#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %140 = shli %62#3, %94#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %142 = addi %139, %141 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %143 = addi %137, %142 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %144 = addi %143, %25 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%144] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %145 = subi %dataResult_9, %38#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %146 = muli %145, %43#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %147 = shrsi %146, %91#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %148 = shli %68#0, %103#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %150 = shli %68#1, %100#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %151 = trunci %150 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %152 = addi %149, %151 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %153 = shli %68#2, %97#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %155 = shli %68#3, %94#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %156 = trunci %155 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %157 = addi %154, %156 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %158 = addi %152, %157 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %159 = buffer %158, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %160 = addi %159, %28 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%160] %147 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %161 = shli %74#0, %103#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %163 = shli %74#1, %100#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %164 = trunci %163 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %165 = addi %162, %164 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %166 = shli %74#2, %97#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %168 = shli %74#3, %94#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %169 = trunci %168 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %170 = addi %167, %169 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %171 = addi %165, %170 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %172 = addi %171, %30 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%172] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %173 = subi %dataResult_13, %38#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %174 = muli %173, %43#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %175 = shrsi %174, %91#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %176 = shli %80#0, %103#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %178 = shli %80#1, %100#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %179 = trunci %178 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %180 = buffer %177, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %181 = addi %180, %179 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %182 = shli %80#2, %97#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %183 = trunci %182 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %184 = shli %80#3, %94#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %185 = trunci %184 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %186 = addi %183, %185 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %187 = addi %181, %186 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %188 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i10>
    %189 = addi %187, %188 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %190 = buffer %189, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %addressResult_14, %dataResult_15 = store[%190] %175 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %191 = addi %32, %33 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %192:2 = fork [2] %191 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %193 = buffer %192#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i6>
    %194 = trunci %193 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %195 = constant %87 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %196 = cmpi ult, %192#1, %195 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %198:11 = fork [11] %197 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %198#0, %194 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %199 = buffer %198#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %199, %38#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %200 = buffer %198#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %200, %43#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %201 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %198#7, %202 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_22, %falseResult_23 = cond_br %198#1, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %198#2, %54#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %198#3, %60#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %198#4, %66#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %198#5, %72#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %198#6, %78#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %trueResult_34, %falseResult_35 = cond_br %198#10, %83#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %203 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %204 = constant %206 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %205 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %206 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %207 = addi %203, %204 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %208:2 = fork [2] %207 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %209 = trunci %208#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %210 = constant %205 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %211 = cmpi ult, %208#1, %210 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %212:4 = fork [4] %211 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %212#0, %209 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %213 = buffer %212#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %213, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %214 = buffer %212#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %214, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %212#3, %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %215:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

