module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%59, %addressResult_8, %addressResult_10, %dataResult_11) %196#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%60, %addressResult_12, %addressResult_14, %dataResult_15) %196#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%61, %addressResult, %addressResult_6, %dataResult_7) %196#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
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
    %11 = mux %55#7 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %12:7 = fork [7] %11 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %13 = extui %12#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %14 = extui %12#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %15 = extui %12#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %16 = extui %12#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %17 = extui %12#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %18 = extui %12#5 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %19 = extui %12#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %20 = constant %63 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %21 = mux %55#8 [%5, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i32>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %24:4 = fork [4] %23 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %25 = mux %55#9 [%6, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %28:4 = fork [4] %27 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %29 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %30 = mux %55#6 [%4#6, %29] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %31 = mux %55#0 [%4#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %32:2 = fork [2] %31 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %33 = extui %32#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %34:4 = fork [4] %33 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %35 = mux %55#1 [%4#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %37 = extui %36#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %38:4 = fork [4] %37 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %39 = mux %55#2 [%4#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %41 = extui %40#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %42:4 = fork [4] %41 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %43 = mux %55#3 [%4#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %45 = extui %44#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %46:4 = fork [4] %45 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %47 = mux %55#4 [%4#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %49 = extui %48#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %50:4 = fork [4] %49 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %51 = mux %55#5 [%4#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %53 = extui %52#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %54:4 = fork [4] %53 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%8#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %55:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %56 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <>
    %58:4 = fork [4] %57 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %59 = constant %58#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %60 = constant %58#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %61 = constant %58#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %62 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %63 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %64 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %65 = constant %64 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %66:3 = fork [3] %65 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %67 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %68 = constant %67 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %69:6 = fork [6] %68 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %70 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %71 = constant %70 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %72:6 = fork [6] %71 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %73 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %74 = constant %73 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %75:6 = fork [6] %74 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %76 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %77 = constant %76 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %78:6 = fork [6] %77 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %79 = shli %34#0, %78#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %80 = trunci %79 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %81 = shli %34#1, %75#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %82 = trunci %81 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %83 = addi %80, %82 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %84 = shli %34#2, %72#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %85 = trunci %84 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %86 = shli %34#3, %69#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %87 = trunci %86 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %88 = addi %85, %87 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %89 = addi %83, %88 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %90 = addi %89, %13 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%90] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %91 = subi %dataResult, %24#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %92 = muli %91, %28#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %93 = shrsi %92, %66#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %94 = shli %38#0, %78#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %95 = trunci %94 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %96 = shli %38#1, %75#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %97 = trunci %96 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %98 = addi %95, %97 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %99 = shli %38#2, %72#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %100 = trunci %99 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %101 = shli %38#3, %69#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %103 = addi %100, %102 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %104 = addi %98, %103 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %105 = addi %104, %14 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %106 = buffer %105, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i10>
    %addressResult_6, %dataResult_7 = store[%106] %93 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %107 = shli %42#0, %78#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %108 = trunci %107 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %109 = shli %42#1, %75#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %111 = addi %108, %110 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %112 = shli %42#2, %72#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %113 = trunci %112 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %114 = shli %42#3, %69#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %115 = trunci %114 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %116 = addi %113, %115 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %117 = addi %111, %116 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %118 = addi %117, %15 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%118] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %119 = subi %dataResult_9, %24#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %120 = muli %119, %28#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %121 = shrsi %120, %66#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %122 = shli %46#0, %78#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %124 = shli %46#1, %75#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %127 = shli %46#2, %72#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %129 = shli %46#3, %69#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %131 = addi %128, %130 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %132 = addi %126, %131 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %133 = addi %132, %16 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %134 = buffer %133, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %addressResult_10, %dataResult_11 = store[%134] %121 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %135 = shli %50#0, %78#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %137 = shli %50#1, %75#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %139 = addi %136, %138 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %140 = shli %50#2, %72#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %142 = shli %50#3, %69#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %144 = addi %141, %143 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %145 = addi %139, %144 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %146 = addi %145, %17 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%146] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %147 = subi %dataResult_13, %24#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %148 = muli %147, %28#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %149 = shrsi %148, %66#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %150 = shli %54#0, %78#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %151 = trunci %150 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %152 = shli %54#1, %75#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %153 = trunci %152 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %154 = addi %151, %153 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %155 = shli %54#2, %72#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %156 = trunci %155 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %157 = shli %54#3, %69#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %158 = trunci %157 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %159 = addi %156, %158 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %160 = addi %154, %159 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i10>
    %162 = addi %161, %18 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %163 = buffer %162, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i10>
    %addressResult_14, %dataResult_15 = store[%163] %149 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %164 = addi %19, %20 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i6>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i6>
    %167:2 = fork [2] %166 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %168 = trunci %167#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %169 = constant %62 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %170 = cmpi ult, %167#1, %169 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %171:11 = fork [11] %170 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %171#0, %168 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %171#8, %24#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %171#9, %28#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %172 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %171#7, %172 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %173 = buffer %32#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %trueResult_22, %falseResult_23 = cond_br %171#1, %174 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %175 = buffer %36#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %171#2, %176 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %177 = buffer %40#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %171#3, %178 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %179 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %171#4, %180 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %181 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %171#5, %182 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %183 = buffer %52#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %184 = buffer %183, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %171#6, %184 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %trueResult_34, %falseResult_35 = cond_br %171#10, %58#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %185 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %186 = constant %188 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %187 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %188 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %189 = buffer %185, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i6>
    %190 = addi %189, %186 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %191:2 = fork [2] %190 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %192 = trunci %191#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %193 = constant %187 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %194 = cmpi ult, %191#1, %193 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %195:4 = fork [4] %194 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %195#0, %192 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %trueResult_38, %falseResult_39 = cond_br %195#1, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %195#2, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %195#3, %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %196:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

