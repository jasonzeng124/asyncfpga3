module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%64, %addressResult_8, %addressResult_10, %dataResult_11) %210#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%65, %addressResult_12, %addressResult_14, %dataResult_15) %210#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%66, %addressResult, %addressResult_6, %dataResult_7) %210#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %7#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4:7 = fork [7] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %5 = mux %7#1 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %7#2 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %11 = mux %61#7 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %12:7 = fork [7] %11 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %13 = extui %12#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %14 = buffer %12#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %16 = extui %12#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %17 = buffer %12#3, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %18 = extui %17 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %19 = extui %12#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %20 = buffer %12#5, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %21 = extui %20 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %22 = extui %12#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %23 = constant %68 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %24 = mux %61#8 [%5, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = buffer %24, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %26:4 = fork [4] %25 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %27 = mux %61#9 [%6, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = buffer %27, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %29:4 = fork [4] %28 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %30 = buffer %61#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i1>
    %31 = buffer %trueResult_20, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i5>
    %32 = mux %30 [%4#6, %31] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %33 = mux %61#0 [%4#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %36 = extui %35#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %37:4 = fork [4] %36 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %38 = mux %61#1 [%4#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %41 = extui %40#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %42:4 = fork [4] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %43 = mux %61#2 [%4#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %46 = extui %45#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %47:4 = fork [4] %46 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %48 = mux %61#3 [%4#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %50 = extui %49#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %52 = mux %61#4 [%4#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %55 = extui %54#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %57 = mux %61#5 [%4#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %59 = extui %58#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %60:4 = fork [4] %59 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%8#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %61:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %62 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %63:4 = fork [4] %62 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %64 = constant %63#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %65 = constant %63#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %66 = constant %63#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %67 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %68 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %69 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %70 = constant %69 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %71:3 = fork [3] %70 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %72 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %73 = constant %72 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %74:6 = fork [6] %73 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %76 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %77:6 = fork [6] %76 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %78 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %79 = constant %78 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %80:6 = fork [6] %79 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %81 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %82 = constant %81 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %83:6 = fork [6] %82 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %84 = shli %37#0, %83#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %85 = trunci %84 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %86 = shli %37#1, %80#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %87 = trunci %86 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %88 = addi %85, %87 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %89 = shli %37#2, %77#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %90 = trunci %89 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %91 = shli %37#3, %74#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %92 = trunci %91 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %93 = addi %90, %92 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %94 = addi %88, %93 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %95 = addi %94, %13 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%95] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %96 = buffer %26#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %97 = subi %dataResult, %96 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %98 = buffer %29#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %99 = muli %97, %98 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %100 = shrsi %99, %71#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %101 = shli %42#0, %83#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %103 = shli %42#1, %80#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %105 = addi %102, %104 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %106 = shli %42#2, %77#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %107 = trunci %106 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %108 = shli %42#3, %74#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %110 = addi %107, %109 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %111 = addi %105, %110 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %112 = buffer %111, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %113 = addi %112, %15 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %114 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i10>
    %addressResult_6, %dataResult_7 = store[%114] %100 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %115 = shli %47#0, %83#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %117 = shli %47#1, %80#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %118 = trunci %117 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %119 = addi %116, %118 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %120 = shli %47#2, %77#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %122 = shli %47#3, %74#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %124 = addi %121, %123 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %125 = addi %119, %124 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %126 = addi %125, %16 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%126] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %127 = buffer %26#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %128 = subi %dataResult_9, %127 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %129 = buffer %29#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %130 = muli %128, %129 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %131 = shrsi %130, %71#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %132 = shli %51#0, %83#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %134 = shli %51#1, %80#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %135 = trunci %134 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %136 = addi %133, %135 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %137 = shli %51#2, %77#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %139 = shli %51#3, %74#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %140 = trunci %139 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %141 = addi %138, %140 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %142 = addi %136, %141 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %143 = buffer %142, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %144 = addi %143, %18 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %145 = buffer %144, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %addressResult_10, %dataResult_11 = store[%145] %131 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %146 = shli %56#0, %83#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %148 = shli %56#1, %80#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %150 = addi %147, %149 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %151 = shli %56#2, %77#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %153 = shli %56#3, %74#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %155 = addi %152, %154 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %156 = addi %150, %155 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %157 = addi %156, %19 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%157] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %158 = buffer %26#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %159 = subi %dataResult_13, %158 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %160 = buffer %29#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %161 = muli %159, %160 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %162 = shrsi %161, %71#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %163 = shli %60#0, %83#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %164 = trunci %163 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %165 = shli %60#1, %80#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %166 = trunci %165 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %167 = addi %164, %166 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %168 = shli %60#2, %77#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %169 = trunci %168 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %170 = shli %60#3, %74#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %171 = trunci %170 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %172 = addi %169, %171 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %173 = addi %167, %172 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %174 = buffer %173, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %175 = addi %174, %21 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %176 = buffer %175, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %addressResult_14, %dataResult_15 = store[%176] %162 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %177 = addi %22, %23 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i6>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i6>
    %180:2 = fork [2] %179 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %181 = trunci %180#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %182 = constant %67 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %183 = cmpi ult, %180#1, %182 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %184:11 = fork [11] %183 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %184#0, %181 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %185 = buffer %26#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %186 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %184#8, %186 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %187 = buffer %29#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %184#9, %188 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %189 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %184#7, %190 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %191 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %trueResult_22, %falseResult_23 = cond_br %184#1, %191 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %192 = buffer %40#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %184#2, %192 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %193 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %184#3, %193 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %194 = buffer %49#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %184#4, %195 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %196 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %184#5, %196 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %197 = buffer %58#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %184#6, %198 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %199 = buffer %63#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <>
    %trueResult_34, %falseResult_35 = cond_br %184#10, %199 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %200 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %201 = constant %203 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %202 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %203 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %204 = addi %200, %201 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %205:2 = fork [2] %204 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %206 = trunci %205#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %207 = constant %202 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %208 = cmpi ult, %205#1, %207 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %209:4 = fork [4] %208 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %209#0, %206 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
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

