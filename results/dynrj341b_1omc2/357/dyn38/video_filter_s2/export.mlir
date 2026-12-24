module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%82, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %299#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%83, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %299#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%84, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %299#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %10 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %13 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %14 = extui %13 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %15 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %19 = mux %78#0 [%14, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %22:8 = fork [8] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %23 = extui %22#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %24 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %25 = extui %22#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %26 = extui %22#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %27 = extui %22#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %28 = extui %22#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %29 = extui %22#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %30 = constant %86 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %31 = extui %22#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %32 = constant %87 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %33 = mux %78#7 [%16, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %36:7 = fork [7] %35 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %37 = mux %78#8 [%18, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %40:7 = fork [7] %39 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %41 = mux %78#9 [%6#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %78#1 [%6#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %46 = extui %45#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %47:8 = fork [8] %46 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %48 = mux %78#2 [%6#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %52 = extui %51#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %53:8 = fork [8] %52 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %54 = mux %78#3 [%6#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %58 = extui %57#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %59:8 = fork [8] %58 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %60 = mux %78#4 [%6#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %64 = extui %63#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %65:8 = fork [8] %64 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %66 = mux %78#5 [%6#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %70 = extui %69#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %71:8 = fork [8] %70 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %72 = mux %78#6 [%6#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %75:2 = fork [2] %74 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %76 = extui %75#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %77:8 = fork [8] %76 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%12#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %78:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %79 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %81:4 = fork [4] %80 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %82 = constant %81#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %83 = constant %81#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %84 = constant %81#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %85 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %86 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %87 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %88 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %89 = constant %88 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %90:6 = fork [6] %89 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %91 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %92 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %93:12 = fork [12] %92 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %94 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %95 = constant %94 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %96:12 = fork [12] %95 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %98 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %99:12 = fork [12] %98 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %100 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %101 = constant %100 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %102:12 = fork [12] %101 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %103 = shli %47#0, %102#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %105 = shli %47#1, %99#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %108 = shli %47#2, %96#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %110 = shli %47#3, %93#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %113 = addi %107, %112 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %114 = addi %113, %23 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%114] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %115 = subi %dataResult, %36#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %116 = muli %115, %40#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %117 = shrsi %116, %90#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %118 = shli %53#0, %102#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %120 = shli %53#1, %99#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %123 = shli %53#2, %96#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %124 = trunci %123 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %125 = shli %53#3, %93#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %127 = addi %124, %126 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %128 = addi %122, %127 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %129 = addi %128, %24 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_6, %dataResult_7 = store[%129] %117 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %130 = shli %59#0, %102#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %131 = trunci %130 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %132 = shli %59#1, %99#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %134 = addi %131, %133 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %135 = shli %59#2, %96#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %137 = shli %59#3, %93#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %139 = addi %136, %138 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %140 = addi %134, %139 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %141 = addi %140, %25 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%141] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %142 = subi %dataResult_9, %36#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %143 = muli %142, %40#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %144 = shrsi %143, %90#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %145 = shli %65#0, %102#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %147 = shli %65#1, %99#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %149 = addi %146, %148 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %150 = shli %65#2, %96#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %151 = trunci %150 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %152 = shli %65#3, %93#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %153 = trunci %152 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %154 = addi %151, %153 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %155 = addi %149, %154 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %156 = addi %155, %26 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%156] %144 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %157 = shli %71#0, %102#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %158 = trunci %157 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %159 = shli %71#1, %99#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %161 = addi %158, %160 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %162 = shli %71#2, %96#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %163 = trunci %162 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %164 = shli %71#3, %93#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %166 = addi %163, %165 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %167 = addi %161, %166 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %168 = addi %167, %27 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%168] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %169 = subi %dataResult_13, %36#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %170 = muli %169, %40#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %171 = shrsi %170, %90#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %172 = shli %77#0, %102#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %173 = trunci %172 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %174 = shli %77#1, %99#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %175 = trunci %174 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %176 = addi %173, %175 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %177 = shli %77#2, %96#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %178 = trunci %177 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %179 = shli %77#3, %93#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %180 = trunci %179 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %181 = addi %178, %180 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %182 = addi %176, %181 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %183 = addi %182, %28 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%183] %171 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %184 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %185:6 = fork [6] %184 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %186 = extui %185#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %187 = extui %185#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %188 = extui %185#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %189 = extui %185#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %190 = extui %185#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %191 = extui %185#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %192 = shli %47#4, %102#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %194 = shli %47#5, %99#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %195 = trunci %194 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %196 = addi %193, %195 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %197 = shli %47#6, %96#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %198 = trunci %197 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %199 = shli %47#7, %93#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %200 = trunci %199 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %201 = addi %198, %200 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %202 = addi %196, %201 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %203 = addi %202, %186 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%203] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %204 = subi %dataResult_17, %36#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %205 = muli %204, %40#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %206 = shrsi %205, %90#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %207 = shli %53#4, %102#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %208 = trunci %207 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %209 = shli %53#5, %99#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %210 = trunci %209 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %211 = addi %208, %210 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %212 = shli %53#6, %96#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %213 = trunci %212 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %214 = shli %53#7, %93#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %215 = trunci %214 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %216 = addi %213, %215 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %217 = addi %211, %216 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %218 = addi %217, %187 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_18, %dataResult_19 = store[%218] %206 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %219 = shli %59#4, %102#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %220 = trunci %219 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %221 = shli %59#5, %99#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %222 = trunci %221 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %223 = addi %220, %222 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %224 = shli %59#6, %96#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %225 = trunci %224 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %226 = shli %59#7, %93#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %227 = trunci %226 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %228 = addi %225, %227 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %229 = addi %223, %228 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %230 = addi %229, %188 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%230] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %231 = subi %dataResult_21, %36#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %232 = muli %231, %40#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %233 = shrsi %232, %90#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %234 = shli %65#4, %102#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %235 = trunci %234 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %236 = shli %65#5, %99#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %237 = trunci %236 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %238 = addi %235, %237 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %239 = shli %65#6, %96#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %240 = trunci %239 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %241 = shli %65#7, %93#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %242 = trunci %241 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %243 = addi %240, %242 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %244 = addi %238, %243 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %245 = addi %244, %189 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %addressResult_22, %dataResult_23 = store[%245] %233 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %246 = shli %71#4, %102#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %247 = trunci %246 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %248 = shli %71#5, %99#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %249 = trunci %248 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %250 = addi %247, %249 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %251 = shli %71#6, %96#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %252 = trunci %251 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %253 = shli %71#7, %93#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %254 = trunci %253 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %255 = addi %252, %254 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %256 = addi %250, %255 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %257 = addi %256, %190 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%257] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %258 = subi %dataResult_25, %36#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %259 = muli %258, %40#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %260 = shrsi %259, %90#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %261 = shli %77#4, %102#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %262 = trunci %261 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %263 = shli %77#5, %99#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %264 = trunci %263 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %265 = addi %262, %264 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %266 = shli %77#6, %96#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %267 = trunci %266 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %268 = shli %77#7, %93#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %269 = trunci %268 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %270 = addi %267, %269 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %271 = addi %265, %270 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %272 = addi %271, %191 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %addressResult_26, %dataResult_27 = store[%272] %260 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %273 = addi %29, %30 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %274:2 = fork [2] %273 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %275 = trunci %274#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %276 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %277 = cmpi ult, %274#1, %276 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %278:11 = fork [11] %277 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %278#0, %275 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %278#1, %36#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %278#2, %40#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %279 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %278#3, %280 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %278#10, %45#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %278#9, %51#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %278#8, %57#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %278#7, %63#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %278#6, %69#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %278#5, %75#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %278#4, %81#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %281 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %282 = constant %281 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %283 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %284 = constant %283 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %285 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i32>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %287 = addi %286, %284 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %288:2 = fork [2] %287 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %289 = cmpi ne, %288#1, %282 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %290:4 = fork [4] %289 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %290#3, %288#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %291 = buffer %falseResult_29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %292 = buffer %291, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %290#2, %292 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %293 = buffer %falseResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %290#1, %294 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %295 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <>
    %296 = buffer %295, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <>
    %trueResult_54, %falseResult_55 = cond_br %290#0, %296 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %297 = buffer %falseResult_55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <>
    %298 = buffer %297, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <>
    %299:3 = fork [3] %298 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

