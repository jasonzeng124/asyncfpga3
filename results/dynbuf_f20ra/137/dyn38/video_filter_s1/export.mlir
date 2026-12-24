module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%80, %addressResult_8, %addressResult_10, %dataResult_11) %210#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%81, %addressResult_12, %addressResult_14, %dataResult_15) %210#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%82, %addressResult, %addressResult_6, %dataResult_7) %210#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %9#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i5>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %7 = mux %9#1 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %9#2 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %12 = extui %11 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %13 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %15 = mux %77#7 [%12, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %17:7 = fork [7] %16 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %18 = extui %17#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %19 = extui %17#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %20 = buffer %17#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %21 = extui %20 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %22 = buffer %17#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %23 = extui %22 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %24 = buffer %17#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %25 = extui %24 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %26 = buffer %17#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %27 = extui %26 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %28 = extui %17#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %29 = constant %84 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %30 = buffer %77#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %31 = mux %30 [%13, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %35 = buffer %77#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i1>
    %36 = mux %35 [%14, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %40 = mux %77#6 [%6#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %41 = mux %77#0 [%6#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %45 = extui %44#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %46:4 = fork [4] %45 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %47 = mux %77#1 [%6#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %51 = extui %50#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %52:4 = fork [4] %51 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %53 = mux %77#2 [%6#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %57 = extui %56#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %58:4 = fork [4] %57 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %59 = mux %77#3 [%6#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %63 = extui %62#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %64:4 = fork [4] %63 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %65 = mux %77#4 [%6#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %68:2 = fork [2] %67 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %69 = extui %68#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %70:4 = fork [4] %69 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %71 = mux %77#5 [%6#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %75 = extui %74#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %76:4 = fork [4] %75 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%10#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %77:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %78 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %79:4 = fork [4] %78 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %80 = constant %79#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %81 = constant %79#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %82 = constant %79#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %83 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %84 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %85 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %86 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %87:3 = fork [3] %86 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %88 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %89 = constant %88 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %90:6 = fork [6] %89 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %91 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %92 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %93:6 = fork [6] %92 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %94 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %95 = constant %94 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %96:6 = fork [6] %95 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %98 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %99:6 = fork [6] %98 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %100 = shli %46#0, %99#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %101 = trunci %100 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %102 = shli %46#1, %96#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %103 = trunci %102 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %104 = addi %101, %103 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %105 = shli %46#2, %93#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %107 = shli %46#3, %90#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %108 = trunci %107 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %109 = addi %106, %108 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %110 = addi %104, %109 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %111 = buffer %18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i10>
    %112 = addi %110, %111 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%112] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %113 = subi %dataResult, %34#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %114 = muli %113, %39#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %115 = shrsi %114, %87#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %116 = shli %52#0, %99#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %118 = shli %52#1, %96#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %120 = addi %117, %119 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %121 = shli %52#2, %93#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %122 = trunci %121 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %123 = shli %52#3, %90#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %124 = trunci %123 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %125 = addi %122, %124 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %126 = addi %120, %125 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %127 = buffer %19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i10>
    %128 = addi %126, %127 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %129 = buffer %128, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %addressResult_6, %dataResult_7 = store[%129] %115 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %130 = shli %58#0, %99#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %131 = trunci %130 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %132 = shli %58#1, %96#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %134 = addi %131, %133 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %135 = shli %58#2, %93#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %137 = shli %58#3, %90#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %139 = addi %136, %138 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %140 = addi %134, %139 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %141 = addi %140, %21 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%141] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %142 = subi %dataResult_9, %34#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %143 = muli %142, %39#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %144 = shrsi %143, %87#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %145 = shli %64#0, %99#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %147 = shli %64#1, %96#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %149 = addi %146, %148 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %150 = shli %64#2, %93#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %151 = trunci %150 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %152 = shli %64#3, %90#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %153 = trunci %152 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %154 = addi %151, %153 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %155 = addi %149, %154 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %156 = addi %155, %23 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %157 = buffer %156, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i10>
    %addressResult_10, %dataResult_11 = store[%157] %144 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %158 = shli %70#0, %99#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %159 = trunci %158 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %160 = shli %70#1, %96#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %161 = trunci %160 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %162 = addi %159, %161 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %163 = shli %70#2, %93#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %164 = trunci %163 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %165 = shli %70#3, %90#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %166 = trunci %165 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %167 = addi %164, %166 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %168 = addi %162, %167 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %169 = addi %168, %25 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%169] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %170 = subi %dataResult_13, %34#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %171 = muli %170, %39#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %172 = shrsi %171, %87#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %173 = shli %76#0, %99#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %174 = trunci %173 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %175 = shli %76#1, %96#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %176 = trunci %175 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %177 = addi %174, %176 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %178 = shli %76#2, %93#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %179 = trunci %178 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %180 = shli %76#3, %90#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %181 = trunci %180 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %182 = addi %179, %181 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %183 = addi %177, %182 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %184 = addi %183, %27 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %185 = buffer %184, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %addressResult_14, %dataResult_15 = store[%185] %172 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %186 = addi %28, %29 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i6>
    %188:2 = fork [2] %187 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %189 = trunci %188#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %190 = constant %83 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %191 = cmpi ult, %188#1, %190 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %192:11 = fork [11] %191 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %192#0, %189 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %193 = buffer %192#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %193, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %194 = buffer %192#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %194, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %195 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %192#7, %196 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_22, %falseResult_23 = cond_br %192#1, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %192#2, %50#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %192#3, %56#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %192#4, %62#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %192#5, %68#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %192#6, %74#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %trueResult_34, %falseResult_35 = cond_br %192#10, %79#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %197 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i5>
    %198 = extui %197 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %199 = constant %201 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %200 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %201 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %202 = addi %198, %199 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %203:2 = fork [2] %202 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %204 = trunci %203#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %205 = constant %200 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %206 = buffer %203#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i6>
    %207 = cmpi ult, %206, %205 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i1>
    %209:4 = fork [4] %208 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %209#0, %204 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %trueResult_38, %falseResult_39 = cond_br %209#1, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %209#2, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %209#3, %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %210:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

