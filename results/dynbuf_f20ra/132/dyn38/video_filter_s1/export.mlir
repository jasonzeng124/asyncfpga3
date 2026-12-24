module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.16666666999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%83, %addressResult_8, %addressResult_10, %dataResult_11) %245#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%84, %addressResult_12, %addressResult_14, %dataResult_15) %245#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%85, %addressResult, %addressResult_6, %dataResult_7) %245#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer74"} : <i5>
    %4 = mux %10#0 [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %7 = mux %10#1 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %10#2 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer75"} : <>
    %result, %index = control_merge [%0#2, %9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %12 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %14 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %15 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17 = mux %80#7 [%13, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %19:7 = fork [7] %18 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %20 = buffer %19#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %21 = buffer %20, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %22 = extui %21 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %23 = buffer %19#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %24 = buffer %23, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %25 = extui %24 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %26 = extui %19#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %27 = extui %19#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %28 = extui %19#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %29 = buffer %19#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %30 = buffer %29, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %31 = extui %30 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %32 = extui %19#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %33 = constant %87 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %34 = mux %80#8 [%14, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %37:4 = fork [4] %36 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %38 = buffer %80#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %39 = mux %38 [%16, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %42:4 = fork [4] %41 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %43 = mux %80#6 [%6#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %44 = mux %80#0 [%6#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %47 = buffer %46#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i5>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %49:4 = fork [4] %48 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %50 = mux %80#1 [%6#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i5>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i5>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %54 = extui %53#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %56 = mux %80#2 [%6#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i5>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i5>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %60 = extui %59#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %61:4 = fork [4] %60 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %62 = mux %80#3 [%6#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i5>
    %64:2 = fork [2] %63 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %65 = buffer %64#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i5>
    %66 = extui %65 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %67:4 = fork [4] %66 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %68 = mux %80#4 [%6#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i5>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i5>
    %71:2 = fork [2] %70 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %72 = extui %71#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %73:4 = fork [4] %72 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %74 = mux %80#5 [%6#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i5>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i5>
    %77:2 = fork [2] %76 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %78 = extui %77#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %79:4 = fork [4] %78 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%11#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %80:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %81 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <>
    %82:4 = fork [4] %81 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %83 = constant %82#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %84 = constant %82#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %85 = constant %82#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %86 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %87 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %88 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %89 = constant %88 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %90:3 = fork [3] %89 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %91 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %92 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %93:6 = fork [6] %92 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %94 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %95 = constant %94 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %96:6 = fork [6] %95 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %98 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %99:6 = fork [6] %98 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %100 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %101 = constant %100 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %102:6 = fork [6] %101 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %103 = shli %49#0, %102#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %105 = shli %49#1, %99#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %108 = shli %49#2, %96#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %110 = shli %49#3, %93#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %113 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %114 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %115 = addi %113, %114 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %117 = addi %116, %22 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%117] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %118 = buffer %37#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %119 = subi %dataResult, %118 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %120 = muli %119, %42#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %121 = shrsi %120, %90#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %122 = shli %55#0, %102#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %124 = shli %55#1, %99#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %127 = shli %55#2, %96#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %129 = shli %55#3, %93#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %131 = addi %128, %130 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %132 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i10>
    %133 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i10>
    %134 = addi %132, %133 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %136 = buffer %135, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i10>
    %137 = addi %136, %25 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_6, %dataResult_7 = store[%137] %121 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %138 = shli %61#0, %102#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %140 = shli %61#1, %99#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %142 = addi %139, %141 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %143 = shli %61#2, %96#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %144 = trunci %143 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %145 = shli %61#3, %93#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %147 = addi %144, %146 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %148 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %149 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %150 = addi %148, %149 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %151 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i10>
    %152 = buffer %151, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i10>
    %153 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i10>
    %154 = addi %153, %152 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%154] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %155 = buffer %37#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %156 = subi %dataResult_9, %155 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %157 = muli %156, %42#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %158 = shrsi %157, %90#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %159 = shli %67#0, %102#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %161 = shli %67#1, %99#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %163 = addi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %164 = shli %67#2, %96#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %166 = shli %67#3, %93#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %168 = addi %165, %167 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %169 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i10>
    %170 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i10>
    %171 = addi %169, %170 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %172 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i10>
    %173 = buffer %172, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i10>
    %174 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i10>
    %175 = addi %174, %173 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %176 = buffer %175, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i10>
    %addressResult_10, %dataResult_11 = store[%176] %158 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %177 = shli %73#0, %102#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %178 = trunci %177 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %179 = shli %73#1, %99#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %180 = trunci %179 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %181 = addi %178, %180 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %182 = shli %73#2, %96#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %183 = trunci %182 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %184 = shli %73#3, %93#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %185 = trunci %184 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %186 = addi %183, %185 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %187 = buffer %181, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i10>
    %188 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i10>
    %189 = addi %187, %188 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %190 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i10>
    %191 = buffer %190, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i10>
    %192 = buffer %189, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %193 = addi %192, %191 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%193] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %194 = buffer %37#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %195 = subi %dataResult_13, %194 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %196 = muli %195, %42#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %197 = shrsi %196, %90#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %198 = shli %79#0, %102#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %199 = trunci %198 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %200 = shli %79#1, %99#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %201 = trunci %200 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %202 = addi %199, %201 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %203 = shli %79#2, %96#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %204 = trunci %203 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %205 = shli %79#3, %93#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %206 = trunci %205 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %207 = addi %204, %206 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %208 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i10>
    %209 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i10>
    %210 = addi %208, %209 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i10>
    %212 = addi %211, %31 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %213 = buffer %212, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i10>
    %addressResult_14, %dataResult_15 = store[%213] %197 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %214 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i6>
    %215 = addi %214, %33 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %216:2 = fork [2] %215 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %217 = buffer %216#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i6>
    %218 = trunci %217 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %219 = constant %86 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %220 = buffer %216#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i6>
    %221 = cmpi ult, %220, %219 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i1>
    %223:11 = fork [11] %222 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %223#0, %218 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %223#8, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %224 = buffer %223#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %224, %42#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %225 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %223#7, %226 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %227 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %trueResult_22, %falseResult_23 = cond_br %223#1, %227 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %223#2, %53#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %223#3, %59#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %228 = buffer %64#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %223#4, %228 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %223#5, %71#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %223#6, %77#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %229 = buffer %223#10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %229, %82#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %230 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i5>
    %231 = extui %230 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %232 = constant %234 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %233 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %234 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %235 = addi %231, %232 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i6>
    %237:2 = fork [2] %236 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %238 = trunci %237#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %239 = constant %233 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %240 = cmpi ult, %237#1, %239 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %241:4 = fork [4] %240 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %241#0, %238 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %242 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i32>
    %243 = buffer %241#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %243, %242 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %244 = buffer %241#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %244, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %241#3, %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %245:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

