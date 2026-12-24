module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%67, %addressResult_8, %addressResult_10, %dataResult_11) %196#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%68, %addressResult_12, %addressResult_14, %dataResult_15) %196#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%69, %addressResult, %addressResult_6, %dataResult_7) %196#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %8#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5:7 = fork [7] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %6 = mux %8#1 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %8#2 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %12 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = mux %64#7 [%11, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %16:7 = fork [7] %15 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %17 = extui %16#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %18 = extui %16#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %19 = extui %16#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %20 = extui %16#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %21 = extui %16#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %22 = extui %16#5 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %23 = extui %16#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %24 = constant %71 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %25 = mux %64#8 [%12, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %28:4 = fork [4] %27 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %29 = mux %64#9 [%13, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %32:4 = fork [4] %31 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %33 = mux %64#6 [%5#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %34 = mux %64#0 [%5#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %37 = extui %36#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %38:4 = fork [4] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %39 = mux %64#1 [%5#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %42 = extui %41#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %43:4 = fork [4] %42 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %44 = mux %64#2 [%5#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %47 = extui %46#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %48:4 = fork [4] %47 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %49 = mux %64#3 [%5#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %52 = extui %51#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %53:4 = fork [4] %52 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %54 = mux %64#4 [%5#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %57 = extui %56#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %58:4 = fork [4] %57 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %59 = mux %64#5 [%5#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %61:2 = fork [2] %60 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %62 = extui %61#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %63:4 = fork [4] %62 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%9#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %64:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %65 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <>
    %66:4 = fork [4] %65 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %67 = constant %66#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %68 = constant %66#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %69 = constant %66#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %70 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %71 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %72 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %73 = constant %72 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %74:3 = fork [3] %73 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %76 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %77:6 = fork [6] %76 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %78 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %79 = constant %78 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %80:6 = fork [6] %79 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %81 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %82 = constant %81 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %83:6 = fork [6] %82 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %84 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %85 = constant %84 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %86:6 = fork [6] %85 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %87 = shli %38#0, %86#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %88 = trunci %87 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %89 = shli %38#1, %83#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %90 = trunci %89 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %91 = addi %88, %90 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %92 = shli %38#2, %80#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %93 = trunci %92 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %94 = shli %38#3, %77#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %95 = trunci %94 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %96 = addi %93, %95 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %97 = addi %91, %96 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %98 = addi %97, %17 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%98] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %99 = subi %dataResult, %28#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %100 = muli %99, %32#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %101 = shrsi %100, %74#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %102 = shli %43#0, %86#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %103 = trunci %102 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %104 = shli %43#1, %83#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %105 = trunci %104 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %106 = addi %103, %105 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %107 = shli %43#2, %80#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %108 = trunci %107 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %109 = shli %43#3, %77#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %111 = addi %108, %110 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %112 = addi %106, %111 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %113 = addi %112, %18 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %114 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i10>
    %addressResult_6, %dataResult_7 = store[%114] %101 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %115 = shli %48#0, %86#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %117 = shli %48#1, %83#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %118 = trunci %117 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %119 = addi %116, %118 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %120 = shli %48#2, %80#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %122 = shli %48#3, %77#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %124 = addi %121, %123 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %125 = addi %119, %124 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %126 = addi %125, %19 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%126] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %127 = subi %dataResult_9, %28#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %128 = muli %127, %32#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %129 = shrsi %128, %74#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %130 = shli %53#0, %86#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %131 = trunci %130 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %132 = shli %53#1, %83#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %134 = addi %131, %133 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %135 = shli %53#2, %80#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %137 = shli %53#3, %77#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %139 = addi %136, %138 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %140 = addi %134, %139 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %141 = addi %140, %20 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %142 = buffer %141, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i10>
    %addressResult_10, %dataResult_11 = store[%142] %129 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %143 = shli %58#0, %86#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %144 = trunci %143 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %145 = shli %58#1, %83#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %147 = addi %144, %146 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %148 = shli %58#2, %80#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %150 = shli %58#3, %77#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %151 = trunci %150 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %152 = addi %149, %151 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %153 = addi %147, %152 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %154 = addi %153, %21 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%154] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %155 = subi %dataResult_13, %28#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %156 = muli %155, %32#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %157 = shrsi %156, %74#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %158 = shli %63#0, %86#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %159 = trunci %158 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %160 = shli %63#1, %83#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %161 = trunci %160 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %162 = addi %159, %161 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %163 = shli %63#2, %80#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %164 = trunci %163 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %165 = shli %63#3, %77#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %166 = trunci %165 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %167 = addi %164, %166 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %168 = addi %162, %167 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %169 = addi %168, %22 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %170 = buffer %169, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i10>
    %addressResult_14, %dataResult_15 = store[%170] %157 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %171 = addi %23, %24 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i6>
    %173:2 = fork [2] %172 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %174 = trunci %173#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %175 = constant %70 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %176 = cmpi ult, %173#1, %175 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %177:11 = fork [11] %176 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %177#0, %174 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %177#8, %28#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %177#9, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %178 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %177#7, %179 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %180 = buffer %36#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %trueResult_22, %falseResult_23 = cond_br %177#1, %180 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %181 = buffer %41#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %177#2, %181 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %182 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %177#3, %182 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %183 = buffer %51#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %177#4, %183 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %184 = buffer %56#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %177#5, %184 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %185 = buffer %61#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %177#6, %185 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %trueResult_34, %falseResult_35 = cond_br %177#10, %66#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %186 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %187 = constant %189 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %188 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %189 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %190 = addi %186, %187 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %191:2 = fork [2] %190 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %192 = trunci %191#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %193 = constant %188 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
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

