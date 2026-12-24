module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%82, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %307#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%83, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %307#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%84, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %307#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = mux %8#0 [%2, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5:7 = fork [7] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = mux %8#1 [%arg0, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %8#2 [%arg1, %trueResult_52] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_54]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %12 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = mux %80#0 [%11, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %16:8 = fork [8] %15 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %17 = buffer %16#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %18 = extui %17 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %19 = buffer %16#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %20 = buffer %19, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %21 = extui %20 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %22 = buffer %16#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %23 = extui %22 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %24 = buffer %16#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %25 = extui %24 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %26 = extui %16#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %27 = extui %16#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %28 = extui %16#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %29 = constant %86 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %30 = buffer %16#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %31 = extui %30 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %32 = constant %87 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %33 = buffer %80#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %34 = mux %33 [%12, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %37:7 = fork [7] %36 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %38 = buffer %80#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %39 = mux %38 [%13, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %42:7 = fork [7] %41 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %43 = mux %80#9 [%5#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %80#1 [%5#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %48 = extui %47#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %49:8 = fork [8] %48 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %50 = mux %80#2 [%5#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %54 = extui %53#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %55:8 = fork [8] %54 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %56 = mux %80#3 [%5#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %60 = extui %59#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %61:8 = fork [8] %60 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %62 = mux %80#4 [%5#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %66 = extui %65#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %67:8 = fork [8] %66 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %68 = mux %80#5 [%5#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %71 = extui %70#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i64>
    %73:8 = fork [8] %72 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %74 = mux %80#6 [%5#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %77:2 = fork [2] %76 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %78 = extui %77#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %79:8 = fork [8] %78 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%9#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %80:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %81:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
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
    %103 = shli %49#0, %102#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %105 = shli %49#1, %99#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %108 = shli %49#2, %96#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %110 = shli %49#3, %93#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %113 = addi %107, %112 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %114 = addi %113, %18 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%114] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %115 = subi %dataResult, %37#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %116 = muli %115, %42#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %117 = shrsi %116, %90#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %118 = shli %55#0, %102#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %120 = shli %55#1, %99#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %123 = shli %55#2, %96#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %124 = trunci %123 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %125 = shli %55#3, %93#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %127 = addi %124, %126 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %128 = addi %122, %127 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %129 = buffer %128, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %130 = addi %129, %21 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_6, %dataResult_7 = store[%130] %117 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %131 = shli %61#0, %102#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %132 = trunci %131 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %133 = shli %61#1, %99#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %134 = trunci %133 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %135 = addi %132, %134 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %136 = shli %61#2, %96#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %137 = trunci %136 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %138 = shli %61#3, %93#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %140 = addi %137, %139 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %141 = addi %135, %140 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %142 = addi %141, %23 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%142] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %143 = subi %dataResult_9, %37#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %144 = muli %143, %42#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %145 = shrsi %144, %90#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %146 = shli %67#0, %102#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %148 = shli %67#1, %99#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %150 = addi %147, %149 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %151 = shli %67#2, %96#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %153 = shli %67#3, %93#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %155 = addi %152, %154 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %156 = addi %150, %155 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %157 = addi %156, %25 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %158 = buffer %157, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %addressResult_10, %dataResult_11 = store[%158] %145 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %159 = shli %73#0, %102#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %161 = shli %73#1, %99#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %163 = addi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %164 = shli %73#2, %96#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %166 = shli %73#3, %93#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %168 = addi %165, %167 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %169 = addi %163, %168 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %170 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i10>
    %171 = addi %169, %170 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%171] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %172 = subi %dataResult_13, %37#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %173 = muli %172, %42#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %174 = shrsi %173, %90#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %175 = shli %79#0, %102#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %176 = trunci %175 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %177 = shli %79#1, %99#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %178 = trunci %177 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %179 = addi %176, %178 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %180 = shli %79#2, %96#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %181 = trunci %180 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %182 = shli %79#3, %93#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %183 = trunci %182 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %184 = addi %181, %183 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %185 = addi %179, %184 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %186 = buffer %27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i10>
    %187 = addi %185, %186 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %188 = buffer %187, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %addressResult_14, %dataResult_15 = store[%188] %174 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %189 = addi %31, %32 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %190:6 = fork [6] %189 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %191 = extui %190#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %192 = buffer %190#1, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i6>
    %193 = extui %192 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %194 = extui %190#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %195 = extui %190#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %196 = extui %190#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %197 = extui %190#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %198 = shli %49#4, %102#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %199 = trunci %198 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %200 = shli %49#5, %99#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %201 = trunci %200 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %202 = addi %199, %201 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %203 = shli %49#6, %96#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %204 = trunci %203 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %205 = shli %49#7, %93#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %206 = trunci %205 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %207 = addi %204, %206 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %208 = addi %202, %207 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %209 = addi %208, %191 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%209] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %210 = subi %dataResult_17, %37#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %211 = muli %210, %42#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %212 = shrsi %211, %90#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %213 = shli %55#4, %102#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %214 = trunci %213 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %215 = shli %55#5, %99#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %216 = trunci %215 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %217 = addi %214, %216 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %218 = shli %55#6, %96#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %219 = trunci %218 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %220 = shli %55#7, %93#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %221 = trunci %220 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %222 = addi %219, %221 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %223 = addi %217, %222 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %224 = buffer %223, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %225 = addi %224, %193 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_18, %dataResult_19 = store[%225] %212 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %226 = shli %61#4, %102#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %227 = trunci %226 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %228 = shli %61#5, %99#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %229 = trunci %228 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %230 = addi %227, %229 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %231 = shli %61#6, %96#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %232 = trunci %231 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %233 = shli %61#7, %93#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %234 = trunci %233 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %235 = addi %232, %234 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %236 = addi %230, %235 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %237 = addi %236, %194 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%237] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %238 = subi %dataResult_21, %37#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %239 = muli %238, %42#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %240 = shrsi %239, %90#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %241 = shli %67#4, %102#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %242 = trunci %241 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %243 = shli %67#5, %99#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %244 = trunci %243 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %245 = addi %242, %244 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %246 = shli %67#6, %96#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %247 = trunci %246 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %248 = shli %67#7, %93#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %249 = trunci %248 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %250 = addi %247, %249 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %251 = addi %245, %250 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %252 = addi %251, %195 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %253 = buffer %252, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %addressResult_22, %dataResult_23 = store[%253] %240 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %254 = shli %73#4, %102#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %255 = trunci %254 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %256 = shli %73#5, %99#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %257 = trunci %256 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %258 = addi %255, %257 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %259 = shli %73#6, %96#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %260 = trunci %259 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %261 = shli %73#7, %93#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %262 = trunci %261 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %263 = addi %260, %262 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %264 = addi %258, %263 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %265 = addi %264, %196 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%265] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %266 = subi %dataResult_25, %37#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %267 = muli %266, %42#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %268 = shrsi %267, %90#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %269 = shli %79#4, %102#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %270 = trunci %269 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %271 = shli %79#5, %99#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %272 = trunci %271 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %273 = addi %270, %272 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %274 = shli %79#6, %96#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %275 = trunci %274 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %276 = shli %79#7, %93#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %277 = trunci %276 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %278 = addi %275, %277 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %279 = addi %273, %278 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %280 = addi %279, %197 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %281 = buffer %280, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i10>
    %addressResult_26, %dataResult_27 = store[%281] %268 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %282 = addi %28, %29 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %283:2 = fork [2] %282 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %284 = trunci %283#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %285 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %286 = cmpi ult, %283#1, %285 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %288:11 = fork [11] %287 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %289 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i5>
    %trueResult, %falseResult = cond_br %288#0, %289 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %290 = buffer %288#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %290, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %291 = buffer %288#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %291, %42#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %292 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %293 = buffer %292, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %288#3, %293 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %288#10, %47#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %288#9, %53#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %288#8, %59#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %288#7, %65#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %294 = buffer %70#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %288#6, %294 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %288#5, %77#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %295 = buffer %81#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <>
    %trueResult_46, %falseResult_47 = cond_br %288#4, %295 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %296 = buffer %falseResult_47, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <>
    %297 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %298 = constant %297 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %299 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %300 = constant %299 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %301 = addi %falseResult_33, %300 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %302:2 = fork [2] %301 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %303 = cmpi ne, %302#1, %298 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i1>
    %305:4 = fork [4] %304 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %306 = buffer %302#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %305#3, %306 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %305#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %305#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %305#0, %296 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %307:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

