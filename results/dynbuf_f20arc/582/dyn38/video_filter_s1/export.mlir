module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%77, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %299#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%78, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %299#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%79, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %299#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %14 = mux %75#0 [%11, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %17:8 = fork [8] %16 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %18 = extui %17#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %19 = extui %17#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %20 = extui %17#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %21 = extui %17#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %22 = extui %17#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %23 = extui %17#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %24 = extui %17#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %25 = constant %81 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %26 = extui %17#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %27 = constant %82 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %28 = buffer %75#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %29 = mux %28 [%12, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %32:7 = fork [7] %31 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %33 = buffer %75#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %34 = mux %33 [%13, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %37:7 = fork [7] %36 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %38 = mux %75#9 [%5#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = mux %75#1 [%5#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %43 = extui %42#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %44:8 = fork [8] %43 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %45 = mux %75#2 [%5#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %49 = extui %48#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %50:8 = fork [8] %49 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %51 = mux %75#3 [%5#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %55 = extui %54#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %56:8 = fork [8] %55 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %57 = mux %75#4 [%5#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %61 = extui %60#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %62:8 = fork [8] %61 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %63 = mux %75#5 [%5#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %67 = extui %66#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %68:8 = fork [8] %67 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %69 = mux %75#6 [%5#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %70 = buffer %69, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %72:2 = fork [2] %71 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %73 = extui %72#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %74:8 = fork [8] %73 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%9#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %75:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %76:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %77 = constant %76#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %78 = constant %76#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %79 = constant %76#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %80 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %81 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %82 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %83 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %84 = constant %83 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %85:6 = fork [6] %84 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %86 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %87 = constant %86 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %88:12 = fork [12] %87 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %89 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %90 = constant %89 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %91:12 = fork [12] %90 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %92 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %93 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %94:12 = fork [12] %93 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %95 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %96 = constant %95 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %97:12 = fork [12] %96 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %98 = shli %44#0, %97#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %99 = trunci %98 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %100 = shli %44#1, %94#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %101 = trunci %100 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %102 = addi %99, %101 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %103 = shli %44#2, %91#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %105 = shli %44#3, %88#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %108 = addi %102, %107 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %109 = addi %108, %18 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%109] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %110 = subi %dataResult, %32#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %111 = muli %110, %37#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %112 = shrsi %111, %85#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %113 = shli %50#0, %97#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %115 = shli %50#1, %94#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %118 = shli %50#2, %91#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %120 = shli %50#3, %88#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %123 = addi %117, %122 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %124 = addi %123, %19 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %125 = buffer %124, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %addressResult_6, %dataResult_7 = store[%125] %112 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %126 = shli %56#0, %97#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %127 = trunci %126 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %128 = shli %56#1, %94#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %129 = trunci %128 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %130 = addi %127, %129 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %131 = shli %56#2, %91#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %132 = trunci %131 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %133 = shli %56#3, %88#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %134 = trunci %133 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %135 = addi %132, %134 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %136 = addi %130, %135 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %137 = addi %136, %20 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%137] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %138 = subi %dataResult_9, %32#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %139 = muli %138, %37#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %140 = shrsi %139, %85#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %141 = shli %62#0, %97#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %142 = trunci %141 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %143 = shli %62#1, %94#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %144 = trunci %143 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %145 = addi %142, %144 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %146 = shli %62#2, %91#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %148 = shli %62#3, %88#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %150 = addi %147, %149 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %151 = addi %145, %150 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %152 = addi %151, %21 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %153 = buffer %152, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %addressResult_10, %dataResult_11 = store[%153] %140 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %154 = shli %68#0, %97#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %155 = trunci %154 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %156 = shli %68#1, %94#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %157 = trunci %156 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %158 = addi %155, %157 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %159 = shli %68#2, %91#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %161 = shli %68#3, %88#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %163 = addi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %164 = addi %158, %163 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %165 = addi %164, %22 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%165] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %166 = subi %dataResult_13, %32#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %167 = muli %166, %37#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %168 = shrsi %167, %85#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %169 = shli %74#0, %97#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %170 = trunci %169 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %171 = shli %74#1, %94#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %173 = addi %170, %172 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %174 = shli %74#2, %91#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %175 = trunci %174 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %176 = shli %74#3, %88#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %178 = addi %175, %177 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %179 = addi %173, %178 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %180 = buffer %23, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i10>
    %181 = buffer %179, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i10>
    %182 = addi %181, %180 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%182] %168 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %183 = addi %26, %27 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %184:6 = fork [6] %183 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %185 = extui %184#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %186 = buffer %184#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i6>
    %187 = extui %186 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %188 = extui %184#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %189 = extui %184#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %190 = extui %184#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %191 = extui %184#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %192 = shli %44#4, %97#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %194 = shli %44#5, %94#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %195 = trunci %194 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %196 = addi %193, %195 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %197 = shli %44#6, %91#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %198 = trunci %197 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %199 = shli %44#7, %88#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %200 = trunci %199 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %201 = addi %198, %200 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %202 = addi %196, %201 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %203 = addi %202, %185 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%203] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %204 = subi %dataResult_17, %32#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %205 = muli %204, %37#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %206 = shrsi %205, %85#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %207 = shli %50#4, %97#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %208 = trunci %207 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %209 = shli %50#5, %94#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %210 = trunci %209 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %211 = addi %208, %210 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %212 = shli %50#6, %91#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %213 = trunci %212 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %214 = shli %50#7, %88#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %215 = trunci %214 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %216 = addi %213, %215 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %217 = addi %211, %216 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %218 = buffer %187, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %219 = buffer %217, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %220 = addi %219, %218 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_18, %dataResult_19 = store[%220] %206 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %221 = shli %56#4, %97#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %222 = trunci %221 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %223 = shli %56#5, %94#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %224 = trunci %223 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %225 = addi %222, %224 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %226 = shli %56#6, %91#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %227 = trunci %226 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %228 = shli %56#7, %88#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %229 = trunci %228 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %230 = addi %227, %229 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %231 = addi %225, %230 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %232 = addi %231, %188 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%232] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %233 = subi %dataResult_21, %32#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %234 = muli %233, %37#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %235 = shrsi %234, %85#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %236 = shli %62#4, %97#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %237 = trunci %236 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %238 = shli %62#5, %94#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %239 = trunci %238 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %240 = addi %237, %239 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %241 = shli %62#6, %91#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %242 = trunci %241 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %243 = shli %62#7, %88#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %244 = trunci %243 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %245 = addi %242, %244 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %246 = addi %240, %245 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %247 = addi %246, %189 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %248 = buffer %247, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i10>
    %addressResult_22, %dataResult_23 = store[%248] %235 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %249 = shli %68#4, %97#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %250 = trunci %249 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %251 = shli %68#5, %94#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %252 = trunci %251 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %253 = addi %250, %252 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %254 = shli %68#6, %91#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %255 = trunci %254 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %256 = shli %68#7, %88#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %257 = trunci %256 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %258 = addi %255, %257 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %259 = addi %253, %258 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %260 = addi %259, %190 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%260] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %261 = subi %dataResult_25, %32#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %262 = muli %261, %37#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %263 = shrsi %262, %85#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %264 = shli %74#4, %97#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %265 = trunci %264 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %266 = shli %74#5, %94#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %267 = trunci %266 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %268 = addi %265, %267 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %269 = shli %74#6, %91#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %270 = trunci %269 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %271 = shli %74#7, %88#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %272 = trunci %271 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %273 = addi %270, %272 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %274 = addi %268, %273 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %275 = addi %274, %191 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %276 = buffer %275, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %addressResult_26, %dataResult_27 = store[%276] %263 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %277 = addi %24, %25 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %278:2 = fork [2] %277 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %279 = trunci %278#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %280 = constant %80 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %281 = cmpi ult, %278#1, %280 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %282:11 = fork [11] %281 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %282#0, %279 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %283 = buffer %282#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %283, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %284 = buffer %282#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %284, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %285 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %282#3, %286 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %282#10, %42#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %282#9, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %282#8, %54#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %282#7, %60#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %282#6, %66#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %282#5, %72#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %287 = buffer %76#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <>
    %288 = buffer %282#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %288, %287 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %289 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %290 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %291 = constant %290 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %292 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %293 = constant %292 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %294 = addi %289, %293 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %295:2 = fork [2] %294 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %296 = cmpi ne, %295#1, %291 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %297:4 = fork [4] %296 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %298 = buffer %295#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %trueResult_48, %falseResult_49 = cond_br %297#3, %298 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %297#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %297#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %297#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %299:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

