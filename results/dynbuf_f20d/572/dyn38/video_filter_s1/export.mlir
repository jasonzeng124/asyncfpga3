module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%76, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %296#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%77, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %296#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%78, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %296#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %14 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i5>
    %15 = mux %74#0 [%11, %14] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %17:8 = fork [8] %16 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %18 = extui %17#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %19 = extui %17#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %20 = extui %17#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %21 = buffer %17#3, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %22 = extui %21 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %23 = extui %17#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %24 = extui %17#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %25 = extui %17#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %26 = constant %80 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %27 = extui %17#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %28 = constant %81 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %29 = mux %74#7 [%12, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %32:7 = fork [7] %31 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %33 = mux %74#8 [%13, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %36:7 = fork [7] %35 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %37 = mux %74#9 [%5#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %74#1 [%5#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %41 = extui %40#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %42:8 = fork [8] %41 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %43 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %44 = mux %74#2 [%5#1, %43] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %47 = extui %46#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %48:8 = fork [8] %47 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %49 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i32>
    %50 = mux %74#3 [%5#2, %49] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %53 = extui %52#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %54:8 = fork [8] %53 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %55 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i32>
    %56 = mux %74#4 [%5#3, %55] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %59 = extui %58#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %60:8 = fork [8] %59 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %61 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %62 = mux %74#5 [%5#4, %61] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %65 = extui %64#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %66:8 = fork [8] %65 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %67 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %68 = mux %74#6 [%5#5, %67] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %71 = extui %70#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %72:8 = fork [8] %71 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %73 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <>
    %result_4, %index_5 = control_merge [%9#1, %73]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %74:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %75:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %76 = constant %75#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %77 = constant %75#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %78 = constant %75#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %79 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %80 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %81 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %82 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %83 = constant %82 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %84:6 = fork [6] %83 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %85 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %86 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %87:12 = fork [12] %86 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %88 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %89 = constant %88 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %90:12 = fork [12] %89 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %91 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %92 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %93:12 = fork [12] %92 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %94 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %95 = constant %94 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %96:12 = fork [12] %95 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %97 = shli %42#0, %96#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %98 = trunci %97 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %99 = shli %42#1, %93#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %100 = trunci %99 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %101 = addi %98, %100 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %102 = shli %42#2, %90#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %103 = trunci %102 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %104 = shli %42#3, %87#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %105 = trunci %104 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %106 = addi %103, %105 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %107 = addi %101, %106 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %108 = addi %107, %18 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%108] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %109 = subi %dataResult, %32#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %110 = muli %109, %36#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %111 = shrsi %110, %84#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %112 = shli %48#0, %96#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %113 = trunci %112 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %114 = shli %48#1, %93#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %115 = trunci %114 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %116 = addi %113, %115 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %117 = shli %48#2, %90#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %118 = trunci %117 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %119 = shli %48#3, %87#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %120 = trunci %119 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %121 = addi %118, %120 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %122 = addi %116, %121 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %123 = addi %122, %19 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %124 = buffer %123, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i10>
    %addressResult_6, %dataResult_7 = store[%124] %111 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %125 = shli %54#0, %96#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %127 = shli %54#1, %93#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %129 = addi %126, %128 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %130 = shli %54#2, %90#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %131 = trunci %130 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %132 = shli %54#3, %87#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %134 = addi %131, %133 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %135 = addi %129, %134 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %136 = addi %135, %20 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%136] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %137 = subi %dataResult_9, %32#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %138 = muli %137, %36#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %139 = shrsi %138, %84#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %140 = shli %60#0, %96#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %142 = shli %60#1, %93#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %144 = addi %141, %143 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %145 = shli %60#2, %90#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %147 = shli %60#3, %87#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %149 = addi %146, %148 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %150 = addi %144, %149 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i10>
    %152 = buffer %151, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %153 = addi %152, %22 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%153] %139 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %154 = shli %66#0, %96#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %155 = trunci %154 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %156 = shli %66#1, %93#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %157 = trunci %156 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %158 = addi %155, %157 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %159 = shli %66#2, %90#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %161 = shli %66#3, %87#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %163 = addi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %164 = addi %158, %163 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %165 = addi %164, %23 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%165] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %166 = subi %dataResult_13, %32#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %167 = muli %166, %36#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %168 = shrsi %167, %84#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %169 = shli %72#0, %96#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %170 = trunci %169 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %171 = shli %72#1, %93#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %173 = addi %170, %172 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %174 = shli %72#2, %90#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %175 = trunci %174 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %176 = shli %72#3, %87#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %178 = addi %175, %177 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %179 = addi %173, %178 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %180 = addi %179, %24 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %181 = buffer %180, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i10>
    %addressResult_14, %dataResult_15 = store[%181] %168 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %182 = addi %27, %28 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %183:6 = fork [6] %182 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %184 = extui %183#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %185 = extui %183#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %186 = extui %183#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %187 = extui %183#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %188 = extui %183#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %189 = extui %183#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %190 = shli %42#4, %96#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %191 = trunci %190 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %192 = shli %42#5, %93#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %194 = addi %191, %193 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %195 = shli %42#6, %90#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %196 = trunci %195 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %197 = shli %42#7, %87#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %198 = trunci %197 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %199 = addi %196, %198 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %200 = addi %194, %199 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %201 = addi %200, %184 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%201] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %202 = subi %dataResult_17, %32#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %203 = muli %202, %36#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %204 = shrsi %203, %84#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %205 = shli %48#4, %96#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %206 = trunci %205 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %207 = shli %48#5, %93#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %208 = trunci %207 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %209 = addi %206, %208 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %210 = shli %48#6, %90#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %211 = trunci %210 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %212 = shli %48#7, %87#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %213 = trunci %212 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %214 = addi %211, %213 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %215 = addi %209, %214 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %216 = addi %215, %185 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %217 = buffer %216, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i10>
    %addressResult_18, %dataResult_19 = store[%217] %204 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %218 = shli %54#4, %96#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %219 = trunci %218 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %220 = shli %54#5, %93#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %221 = trunci %220 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %222 = addi %219, %221 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %223 = shli %54#6, %90#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %224 = trunci %223 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %225 = shli %54#7, %87#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %226 = trunci %225 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %227 = addi %224, %226 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %228 = addi %222, %227 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %229 = addi %228, %186 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%229] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %230 = subi %dataResult_21, %32#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %231 = muli %230, %36#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %232 = shrsi %231, %84#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %233 = shli %60#4, %96#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %234 = trunci %233 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %235 = shli %60#5, %93#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %236 = trunci %235 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %237 = addi %234, %236 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %238 = shli %60#6, %90#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %239 = trunci %238 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %240 = shli %60#7, %87#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %241 = trunci %240 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %242 = addi %239, %241 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %243 = addi %237, %242 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %244 = addi %243, %187 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %245 = buffer %244, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i10>
    %addressResult_22, %dataResult_23 = store[%245] %232 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %246 = shli %66#4, %96#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %247 = trunci %246 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %248 = shli %66#5, %93#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %249 = trunci %248 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %250 = addi %247, %249 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %251 = shli %66#6, %90#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %252 = trunci %251 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %253 = shli %66#7, %87#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %254 = trunci %253 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %255 = addi %252, %254 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %256 = addi %250, %255 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %257 = addi %256, %188 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%257] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %258 = subi %dataResult_25, %32#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %259 = muli %258, %36#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %260 = shrsi %259, %84#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %261 = shli %72#4, %96#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %262 = trunci %261 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %263 = shli %72#5, %93#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %264 = trunci %263 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %265 = addi %262, %264 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %266 = shli %72#6, %90#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %267 = trunci %266 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %268 = shli %72#7, %87#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %269 = trunci %268 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %270 = addi %267, %269 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %271 = addi %265, %270 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %272 = addi %271, %189 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %273 = buffer %272, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i10>
    %addressResult_26, %dataResult_27 = store[%273] %260 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %274 = addi %25, %26 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %275:2 = fork [2] %274 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %276 = trunci %275#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %277 = constant %79 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %278 = cmpi ult, %275#1, %277 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %279:11 = fork [11] %278 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %279#0, %276 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %280 = buffer %279#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %280, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %281 = buffer %279#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %281, %36#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %282 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %284 = buffer %279#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %284, %283 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %285 = buffer %40#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %286 = buffer %279#10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %286, %285 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %279#9, %46#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %279#8, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %279#7, %58#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %279#6, %64#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %279#5, %70#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %279#4, %75#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %287 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %288 = constant %287 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %289 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %290 = constant %289 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %291 = addi %falseResult_33, %290 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %292:2 = fork [2] %291 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %293 = cmpi ne, %292#1, %288 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %294:4 = fork [4] %293 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %294#3, %292#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %294#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %294#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %295 = buffer %falseResult_47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <>
    %trueResult_54, %falseResult_55 = cond_br %294#0, %295 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %296:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

