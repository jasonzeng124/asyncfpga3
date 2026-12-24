module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%82, %addressResult_8, %addressResult_10, %dataResult_11) %240#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%83, %addressResult_12, %addressResult_14, %dataResult_15) %240#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%84, %addressResult, %addressResult_6, %dataResult_7) %240#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %10#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i5>
    %5:7 = fork [7] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %6 = mux %10#1 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = buffer %10#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i1>
    %8 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i32>
    %9 = mux %7 [%arg1, %8] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %12 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %15 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i5>
    %16 = mux %79#7 [%14, %15] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %18:7 = fork [7] %17 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %19 = extui %18#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %20 = extui %18#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %21 = extui %18#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %22 = extui %18#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %23 = extui %18#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %24 = extui %18#5 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %25 = extui %18#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %26 = constant %86 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %27 = buffer %79#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %28 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i32>
    %29 = mux %27 [%28, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %32:4 = fork [4] %31 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %33 = buffer %79#9, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %34 = mux %33 [%9, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %37:4 = fork [4] %36 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %38 = mux %79#6 [%5#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %39 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i5>
    %40 = mux %79#0 [%5#0, %39] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %42 = buffer %41#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %44 = extui %43 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %45:4 = fork [4] %44 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %46 = mux %79#1 [%5#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %48 = buffer %47#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %50 = extui %49 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %52 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i5>
    %53 = mux %79#2 [%5#2, %52] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %55 = buffer %54#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %57 = extui %56 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %58:4 = fork [4] %57 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %59 = mux %79#3 [%5#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %63 = extui %62#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %64:4 = fork [4] %63 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %65 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i5>
    %66 = mux %79#4 [%5#4, %65] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %67:2 = fork [2] %66 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %68 = buffer %67#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %69 = extui %68 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %70:4 = fork [4] %69 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %71 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i5>
    %72 = mux %79#5 [%5#5, %71] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %75 = extui %74#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %76:4 = fork [4] %75 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %77 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <>
    %78 = buffer %11#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <>
    %result_4, %index_5 = control_merge [%78, %77]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %79:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %80 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <>
    %81:4 = fork [4] %80 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %82 = constant %81#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %83 = constant %81#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %84 = constant %81#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %85 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %86 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %87 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %88 = constant %87 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %89:3 = fork [3] %88 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %90 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %91 = constant %90 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %92:6 = fork [6] %91 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %93 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %94 = constant %93 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %95:6 = fork [6] %94 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %96 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %97 = constant %96 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %98:6 = fork [6] %97 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %99 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %100 = constant %99 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %101:6 = fork [6] %100 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %102 = shli %45#0, %101#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %105 = shli %45#1, %98#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %108 = shli %45#2, %95#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %110 = shli %45#3, %92#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %114 = addi %107, %113 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %115 = addi %114, %19 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %116 = buffer %115, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %addressResult, %dataResult = load[%116] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %117 = subi %dataResult, %32#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i32>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i32>
    %120 = muli %119, %37#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %121 = buffer %89#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i32>
    %122 = shrsi %120, %121 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %123 = shli %51#0, %101#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %126 = shli %51#1, %98#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %127 = trunci %126 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %128 = addi %125, %127 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %129 = shli %51#2, %95#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i64>
    %131 = trunci %130 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %132 = shli %51#3, %92#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %134 = addi %131, %133 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %135 = addi %128, %134 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %136 = addi %135, %20 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %138 = buffer %137, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %addressResult_6, %dataResult_7 = store[%138] %122 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %139 = shli %58#0, %101#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %140 = buffer %139, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %142 = shli %58#1, %98#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %144 = addi %141, %143 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %145 = shli %58#2, %95#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %147 = shli %58#3, %92#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %149 = addi %146, %148 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %150 = addi %144, %149 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %151 = addi %150, %21 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i10>
    %addressResult_8, %dataResult_9 = load[%152] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %153 = subi %dataResult_9, %32#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %154 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %155 = muli %154, %37#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %156 = buffer %89#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %157 = shrsi %155, %156 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %158 = shli %64#0, %101#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %159 = trunci %158 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %160 = shli %64#1, %98#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %161 = trunci %160 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %162 = addi %159, %161 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %163 = shli %64#2, %95#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %164 = trunci %163 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %165 = shli %64#3, %92#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %166 = trunci %165 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %167 = addi %164, %166 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %168 = addi %162, %167 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %169 = addi %168, %22 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i10>
    %171 = buffer %170, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %addressResult_10, %dataResult_11 = store[%171] %157 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %172 = shli %70#0, %101#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %173 = trunci %172 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %174 = shli %70#1, %98#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %175 = trunci %174 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %176 = addi %173, %175 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %177 = shli %70#2, %95#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %178 = trunci %177 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %179 = shli %70#3, %92#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %180 = trunci %179 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %181 = addi %178, %180 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %182 = addi %176, %181 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %183 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i10>
    %184 = buffer %182, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i10>
    %185 = addi %184, %183 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%185] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %186 = subi %dataResult_13, %32#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %188 = muli %187, %37#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %189 = buffer %89#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %190 = shrsi %188, %189 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %191 = shli %76#0, %101#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %192 = trunci %191 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %193 = shli %76#1, %98#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %194 = trunci %193 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %195 = addi %192, %194 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %196 = shli %76#2, %95#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %197 = trunci %196 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %198 = shli %76#3, %92#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %199 = trunci %198 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %200 = addi %197, %199 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %201 = addi %195, %200 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %202 = addi %201, %24 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i10>
    %204 = buffer %203, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i10>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i10>
    %addressResult_14, %dataResult_15 = store[%205] %190 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %206 = addi %25, %26 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %207:2 = fork [2] %206 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %208 = trunci %207#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %209 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %210 = cmpi ult, %207#1, %209 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i1>
    %212:11 = fork [11] %211 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %212#0, %208 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %213 = buffer %212#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %213, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %214 = buffer %212#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i1>
    %215 = buffer %214, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %215, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %216 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %212#7, %217 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %218 = buffer %41#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %trueResult_22, %falseResult_23 = cond_br %212#1, %218 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %219 = buffer %47#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %212#2, %220 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %221 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %212#3, %221 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %212#4, %62#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %222 = buffer %67#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %212#5, %222 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %212#6, %74#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %trueResult_34, %falseResult_35 = cond_br %212#10, %81#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %223 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %224 = constant %226 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %225 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %226 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %227 = addi %223, %224 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %228:2 = fork [2] %227 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %229 = trunci %228#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %230 = constant %225 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %231 = cmpi ult, %228#1, %230 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i1>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i1>
    %234:4 = fork [4] %233 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %235 = buffer %229, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i5>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i5>
    %trueResult_36, %falseResult_37 = cond_br %234#0, %236 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %trueResult_38, %falseResult_39 = cond_br %234#1, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %237 = buffer %234#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %237, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %238 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <>
    %trueResult_42, %falseResult_43 = cond_br %234#3, %239 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %240:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

