module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%81, %addressResult_8, %addressResult_10, %dataResult_11) %215#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%82, %addressResult_12, %addressResult_14, %dataResult_15) %215#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%83, %addressResult, %addressResult_6, %dataResult_7) %215#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %11#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i5>
    %5:7 = fork [7] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %6 = buffer %11#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %7 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %8 = mux %6 [%arg0, %7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %11#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %10 = mux %9 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %12:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %13 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %14 = extui %13 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %15 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i5>
    %16 = mux %77#7 [%14, %15] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %19:7 = fork [7] %18 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %20 = extui %19#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %21 = buffer %19#1, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %22 = extui %21 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %23 = extui %19#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %24 = extui %19#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %25 = extui %19#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %26 = buffer %19#5, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %27 = extui %26 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %28 = extui %19#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %29 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %30 = buffer %77#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %31 = mux %30 [%8, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %35 = buffer %77#9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i1>
    %36 = mux %35 [%10, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %40 = mux %77#6 [%5#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %41 = mux %77#0 [%5#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %45 = extui %44#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %46:4 = fork [4] %45 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %47 = mux %77#1 [%5#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %51 = extui %50#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %52:4 = fork [4] %51 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %53 = mux %77#2 [%5#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %57 = extui %56#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %58:4 = fork [4] %57 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %59 = mux %77#3 [%5#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %63 = extui %62#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %64:4 = fork [4] %63 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %65 = mux %77#4 [%5#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %68:2 = fork [2] %67 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %69 = extui %68#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %70:4 = fork [4] %69 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %71 = mux %77#5 [%5#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %75 = extui %74#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %76:4 = fork [4] %75 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%12#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %77:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %78 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <>
    %80:4 = fork [4] %79 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %81 = constant %80#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %82 = constant %80#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %83 = constant %80#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %84 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %85 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %86 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %87 = constant %86 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %88:3 = fork [3] %87 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %89 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %90 = constant %89 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %91:6 = fork [6] %90 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %92 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %93 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %94:6 = fork [6] %93 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %95 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %96 = constant %95 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %97:6 = fork [6] %96 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %98 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %99 = constant %98 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %100:6 = fork [6] %99 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %101 = shli %46#0, %100#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %103 = shli %46#1, %97#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %105 = addi %102, %104 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %106 = shli %46#2, %94#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %107 = trunci %106 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %108 = shli %46#3, %91#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %110 = addi %107, %109 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %111 = addi %105, %110 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %112 = addi %111, %20 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%112] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %113 = subi %dataResult, %34#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %114 = muli %113, %39#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %115 = shrsi %114, %88#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %116 = shli %52#0, %100#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %118 = shli %52#1, %97#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %120 = addi %117, %119 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %121 = shli %52#2, %94#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %122 = trunci %121 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %123 = shli %52#3, %91#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %124 = trunci %123 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %125 = addi %122, %124 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %126 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %127 = buffer %126, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i10>
    %129 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %130 = buffer %129, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %131 = addi %128, %130 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %132 = addi %131, %22 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_6, %dataResult_7 = store[%132] %115 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %133 = shli %58#0, %100#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %134 = trunci %133 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %135 = shli %58#1, %97#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %137 = addi %134, %136 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %138 = shli %58#2, %94#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %140 = shli %58#3, %91#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %142 = addi %139, %141 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %143 = addi %137, %142 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %144 = addi %143, %23 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%144] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %145 = subi %dataResult_9, %34#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %146 = muli %145, %39#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %147 = shrsi %146, %88#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %148 = shli %64#0, %100#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %150 = shli %64#1, %97#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %151 = trunci %150 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %152 = addi %149, %151 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %153 = shli %64#2, %94#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %155 = shli %64#3, %91#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %156 = trunci %155 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %157 = addi %154, %156 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %158 = addi %152, %157 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %159 = buffer %24, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i10>
    %160 = buffer %158, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %161 = addi %160, %159 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%161] %147 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %162 = shli %70#0, %100#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %163 = trunci %162 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %164 = shli %70#1, %97#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %166 = addi %163, %165 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %167 = shli %70#2, %94#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %168 = trunci %167 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %169 = shli %70#3, %91#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %170 = trunci %169 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %171 = addi %168, %170 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %172 = addi %166, %171 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %173 = addi %172, %25 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%173] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %174 = subi %dataResult_13, %34#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %175 = muli %174, %39#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %176 = shrsi %175, %88#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %177 = shli %76#0, %100#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %178 = trunci %177 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %179 = shli %76#1, %97#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %180 = trunci %179 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %181 = addi %178, %180 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %182 = shli %76#2, %94#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %183 = trunci %182 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %184 = shli %76#3, %91#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %185 = trunci %184 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %186 = addi %183, %185 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %187 = addi %181, %186 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i10>
    %189 = buffer %188, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %190 = addi %189, %27 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%190] %176 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %191 = addi %28, %29 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %192:2 = fork [2] %191 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %193 = trunci %192#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %194 = constant %84 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %195 = cmpi ult, %192#1, %194 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %197:11 = fork [11] %196 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %197#0, %193 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %198 = buffer %197#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %198, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %199 = buffer %197#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %199, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %200 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %197#7, %201 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_22, %falseResult_23 = cond_br %197#1, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %197#2, %50#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %197#3, %56#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %197#4, %62#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %197#5, %68#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %197#6, %74#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %trueResult_34, %falseResult_35 = cond_br %197#10, %80#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %202 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %203 = constant %205 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %204 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %205 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %206 = addi %202, %203 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i6>
    %208:2 = fork [2] %207 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %209 = trunci %208#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %210 = constant %204 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %211 = cmpi ult, %208#1, %210 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %212:4 = fork [4] %211 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %212#0, %209 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %213 = buffer %212#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %213, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %214 = buffer %212#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %214, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %212#3, %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %215:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

