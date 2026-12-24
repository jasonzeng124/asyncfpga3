module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%93, %addressResult_8, %addressResult_10, %dataResult_11) %251#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%94, %addressResult_12, %addressResult_14, %dataResult_15) %251#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%95, %addressResult, %addressResult_6, %dataResult_7) %251#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = buffer %11#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %4 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer81"} : <i5>
    %5 = mux %3 [%2, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %7:7 = fork [7] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %8 = buffer %11#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %9 = mux %8 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %11#2 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %12 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %14 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %16 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %17 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %19 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i5>
    %20 = mux %91#7 [%15, %19] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %22:7 = fork [7] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %23 = buffer %22#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %24 = extui %23 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %25 = buffer %22#1, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %27 = buffer %22#2, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %28 = extui %27 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %29 = buffer %22#3, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %30 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %31 = extui %22#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %32 = buffer %22#5, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %33 = extui %32 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %34 = extui %22#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %35 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %36 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %37 = buffer %91#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %38 = mux %37 [%36, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %41:4 = fork [4] %40 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %42 = mux %91#9 [%18, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %45:4 = fork [4] %44 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %46 = buffer %trueResult_20, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i5>
    %47 = mux %91#6 [%7#6, %46] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %48 = buffer %trueResult_22, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i5>
    %49 = mux %91#0 [%7#0, %48] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %53 = extui %52#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %54:4 = fork [4] %53 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %55 = buffer %trueResult_24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i5>
    %56 = mux %91#1 [%7#1, %55] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %60 = extui %59#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %61:4 = fork [4] %60 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %62 = buffer %trueResult_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i5>
    %63 = mux %91#2 [%7#2, %62] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i5>
    %66:2 = fork [2] %65 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %67 = extui %66#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %68:4 = fork [4] %67 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %69 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i5>
    %70 = mux %91#3 [%7#3, %69] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i5>
    %72:2 = fork [2] %71 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %73 = extui %72#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i64>
    %75:4 = fork [4] %74 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %76 = buffer %trueResult_30, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i5>
    %77 = mux %91#4 [%7#4, %76] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i5>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i5>
    %80:2 = fork [2] %79 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %81 = extui %80#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %82:4 = fork [4] %81 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %83 = buffer %trueResult_32, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i5>
    %84 = mux %91#5 [%7#5, %83] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i5>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i5>
    %87:2 = fork [2] %86 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %88 = extui %87#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %89:4 = fork [4] %88 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %90 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <>
    %result_4, %index_5 = control_merge [%13#1, %90]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %91:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %92:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %93 = constant %92#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %94 = constant %92#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %95 = constant %92#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %96 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %98 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %99 = constant %98 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %100:3 = fork [3] %99 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %101 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %102 = constant %101 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %103:6 = fork [6] %102 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %104 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %105 = constant %104 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %106:6 = fork [6] %105 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %107 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %108 = constant %107 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %109:6 = fork [6] %108 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %110 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %111 = constant %110 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %112:6 = fork [6] %111 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %113 = shli %54#0, %112#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %115 = shli %54#1, %109#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %118 = shli %54#2, %106#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %120 = shli %54#3, %103#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %123 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i10>
    %125 = addi %123, %124 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i10>
    %127 = addi %126, %24 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%127] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %128 = subi %dataResult, %41#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %129 = buffer %45#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %130 = muli %128, %129 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %131 = shrsi %130, %100#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %132 = shli %61#0, %112#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %134 = shli %61#1, %109#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %135 = trunci %134 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %136 = addi %133, %135 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %137 = shli %61#2, %106#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %139 = shli %61#3, %103#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %140 = trunci %139 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %141 = addi %138, %140 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %142 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %143 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %144 = addi %142, %143 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %146 = buffer %145, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %147 = addi %146, %26 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %148 = buffer %147, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i10>
    %addressResult_6, %dataResult_7 = store[%148] %131 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %149 = shli %68#0, %112#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %150 = trunci %149 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %151 = shli %68#1, %109#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %153 = addi %150, %152 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %154 = shli %68#2, %106#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %155 = trunci %154 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %156 = shli %68#3, %103#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %157 = trunci %156 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %158 = addi %155, %157 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %159 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i10>
    %160 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %161 = addi %159, %160 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %163 = addi %162, %28 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%163] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %164 = subi %dataResult_9, %41#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %165 = buffer %45#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %166 = muli %164, %165 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %167 = shrsi %166, %100#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %168 = shli %75#0, %112#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %169 = trunci %168 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %170 = shli %75#1, %109#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %171 = trunci %170 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %172 = addi %169, %171 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %173 = shli %75#2, %106#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %174 = trunci %173 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %175 = shli %75#3, %103#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %176 = trunci %175 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %177 = addi %174, %176 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %178 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %179 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %180 = addi %178, %179 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %181 = buffer %180, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i10>
    %182 = buffer %181, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i10>
    %183 = addi %182, %30 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %184 = buffer %183, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i10>
    %addressResult_10, %dataResult_11 = store[%184] %167 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %185 = shli %82#0, %112#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %186 = trunci %185 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %187 = shli %82#1, %109#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %188 = trunci %187 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %189 = addi %186, %188 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %190 = shli %82#2, %106#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %191 = trunci %190 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %192 = shli %82#3, %103#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %194 = addi %191, %193 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %195 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i10>
    %196 = buffer %194, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i10>
    %197 = addi %195, %196 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %198 = buffer %31, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i10>
    %199 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i10>
    %200 = addi %199, %198 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%200] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %201 = subi %dataResult_13, %41#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %202 = buffer %45#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %203 = muli %201, %202 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %204 = shrsi %203, %100#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %205 = shli %89#0, %112#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %206 = trunci %205 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %207 = shli %89#1, %109#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %208 = trunci %207 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %209 = addi %206, %208 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %210 = shli %89#2, %106#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %211 = trunci %210 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %212 = shli %89#3, %103#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %213 = trunci %212 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %214 = addi %211, %213 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %215 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i10>
    %216 = buffer %214, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %217 = addi %215, %216 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i10>
    %219 = buffer %218, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i10>
    %220 = addi %219, %33 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %221 = buffer %220, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i10>
    %addressResult_14, %dataResult_15 = store[%221] %204 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %222 = addi %34, %35 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i6>
    %224:2 = fork [2] %223 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %225 = trunci %224#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %226 = constant %96 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %227 = cmpi ult, %224#1, %226 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %228:11 = fork [11] %227 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %228#0, %225 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %229 = buffer %228#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i1>
    %230 = buffer %229, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %230, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %231 = buffer %228#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %231, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %232 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %228#7, %233 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_22, %falseResult_23 = cond_br %228#1, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %228#2, %59#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %228#3, %66#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %234 = buffer %72#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %228#4, %234 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %228#5, %80#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %228#6, %87#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %235 = buffer %92#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <>
    %trueResult_34, %falseResult_35 = cond_br %228#10, %235 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %236 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i5>
    %237 = extui %236 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %238 = constant %240 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %239 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %240 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %241 = addi %237, %238 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %242 = buffer %241, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i6>
    %243:2 = fork [2] %242 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %244 = trunci %243#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %245 = constant %239 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %246 = cmpi ult, %243#1, %245 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %247:4 = fork [4] %246 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %247#0, %244 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %248 = buffer %247#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %248, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %249 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %247#2, %249 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %250 = buffer %falseResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <>
    %trueResult_42, %falseResult_43 = cond_br %247#3, %250 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %251:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

