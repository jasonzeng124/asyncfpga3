module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%72, %addressResult_8, %addressResult_10, %dataResult_11) %208#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%73, %addressResult_12, %addressResult_14, %dataResult_15) %208#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%74, %addressResult, %addressResult_6, %dataResult_7) %208#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %8#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4:7 = fork [7] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %5 = mux %8#1 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %8#2 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <>
    %result, %index = control_merge [%0#2, %7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %12 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %14 = mux %69#7 [%11, %13] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %15:7 = fork [7] %14 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %16 = extui %15#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %17 = extui %15#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %18 = extui %15#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %19 = extui %15#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %20 = extui %15#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %21 = buffer %15#5, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %22 = extui %21 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %23 = extui %15#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %24 = constant %76 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %25 = buffer %69#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i1>
    %26 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %28 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %30 = mux %25 [%29, %27] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %31:4 = fork [4] %30 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %32 = mux %69#9 [%6, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %36 = mux %69#6 [%4#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %37 = mux %69#0 [%4#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %39 = extui %38#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %40:4 = fork [4] %39 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %41 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i5>
    %43 = mux %69#1 [%4#1, %42] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %45 = extui %44#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %46:4 = fork [4] %45 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %47 = mux %69#2 [%4#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %49 = extui %48#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %50:4 = fork [4] %49 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %51 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i5>
    %52 = mux %69#3 [%4#3, %51] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %55 = extui %54#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %57 = mux %69#4 [%4#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %59 = extui %58#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %60:4 = fork [4] %59 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %61 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i5>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i5>
    %63 = mux %69#5 [%4#5, %62] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %64:2 = fork [2] %63 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %65 = extui %64#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %66:4 = fork [4] %65 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %67 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <>
    %result_4, %index_5 = control_merge [%9#1, %68]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %69:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %70 = buffer %result_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %71:4 = fork [4] %70 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %72 = constant %71#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %73 = constant %71#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %74 = constant %71#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %76 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %77 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %78 = constant %77 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %79:3 = fork [3] %78 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %80 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %81 = constant %80 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %82:6 = fork [6] %81 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %83 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %84 = constant %83 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %85:6 = fork [6] %84 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %86 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %87 = constant %86 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %88:6 = fork [6] %87 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %89 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %90 = constant %89 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %91:6 = fork [6] %90 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %92 = shli %40#0, %91#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %93 = trunci %92 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %94 = shli %40#1, %88#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %95 = trunci %94 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %96 = addi %93, %95 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %97 = shli %40#2, %85#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %98 = trunci %97 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %99 = shli %40#3, %82#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %100 = trunci %99 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %101 = addi %98, %100 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %102 = addi %96, %101 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %103 = addi %102, %16 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%103] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %104 = subi %dataResult, %31#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %105 = muli %104, %35#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %106 = shrsi %105, %79#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %107 = shli %46#0, %91#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %108 = trunci %107 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %109 = shli %46#1, %88#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %111 = addi %108, %110 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %112 = shli %46#2, %85#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %113 = trunci %112 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %114 = shli %46#3, %82#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %115 = trunci %114 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %116 = addi %113, %115 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %117 = addi %111, %116 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %118 = addi %117, %17 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %119 = buffer %118, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i10>
    %addressResult_6, %dataResult_7 = store[%119] %106 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %120 = shli %50#0, %91#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %122 = shli %50#1, %88#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %124 = addi %121, %123 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %125 = shli %50#2, %85#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %127 = shli %50#3, %82#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %129 = addi %126, %128 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %130 = addi %124, %129 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %131 = addi %130, %18 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%131] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %132 = subi %dataResult_9, %31#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %133 = muli %132, %35#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %134 = shrsi %133, %79#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %135 = shli %56#0, %91#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %137 = shli %56#1, %88#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %139 = addi %136, %138 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %140 = shli %56#2, %85#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %142 = shli %56#3, %82#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %144 = addi %141, %143 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %145 = addi %139, %144 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %146 = addi %145, %19 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i10>
    %148 = buffer %147, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i10>
    %addressResult_10, %dataResult_11 = store[%148] %134 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %149 = shli %60#0, %91#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %150 = trunci %149 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %151 = shli %60#1, %88#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %153 = addi %150, %152 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %154 = shli %60#2, %85#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %155 = trunci %154 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %156 = shli %60#3, %82#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %157 = trunci %156 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %158 = addi %155, %157 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %159 = addi %153, %158 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %160 = addi %159, %20 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%160] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %161 = subi %dataResult_13, %31#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %162 = muli %161, %35#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %163 = shrsi %162, %79#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %164 = shli %66#0, %91#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %166 = shli %66#1, %88#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %168 = addi %165, %167 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %169 = shli %66#2, %85#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %170 = trunci %169 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %171 = shli %66#3, %82#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %173 = addi %170, %172 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %174 = addi %168, %173 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %175 = buffer %174, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i10>
    %176 = addi %175, %22 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%176] %163 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %177 = addi %23, %24 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %178:2 = fork [2] %177 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %179 = trunci %178#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %180 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %181 = cmpi ult, %178#1, %180 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %182:11 = fork [11] %181 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %182#0, %179 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %183 = buffer %182#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %183, %31#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %184 = buffer %182#9, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %184, %35#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %185 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %187 = buffer %182#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %187, %186 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %188 = buffer %38#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %190 = buffer %182#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %190, %189 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %182#2, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %191 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %193 = buffer %182#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %193, %192 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %182#4, %54#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %194 = buffer %58#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %196 = buffer %182#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %196, %195 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %182#6, %64#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %trueResult_34, %falseResult_35 = cond_br %182#10, %71#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %197 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %198 = constant %201 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %199 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <>
    %200 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %201 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %202 = addi %197, %198 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %203:2 = fork [2] %202 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %204 = trunci %203#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %205 = constant %200 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %206 = cmpi ult, %203#1, %205 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %207:4 = fork [4] %206 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %207#0, %204 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %trueResult_38, %falseResult_39 = cond_br %207#1, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %207#2, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %207#3, %199 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %208:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

