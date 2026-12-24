module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%70, %addressResult_8, %addressResult_10, %dataResult_11) %200#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%71, %addressResult_12, %addressResult_14, %dataResult_15) %200#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%72, %addressResult, %addressResult_6, %dataResult_7) %200#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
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
    %12 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %15 = mux %67#7 [%11, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %17:7 = fork [7] %16 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %18 = extui %17#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %19 = extui %17#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %20 = extui %17#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %21 = extui %17#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %22 = extui %17#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %23 = extui %17#5 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %24 = extui %17#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %25 = constant %74 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %26 = buffer %67#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %27 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i32>
    %28 = mux %26 [%13, %27] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %30:4 = fork [4] %29 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %31 = mux %67#9 [%14, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %35 = mux %67#6 [%5#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %36 = buffer %67#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %37 = mux %36 [%5#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %40 = extui %39#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %41:4 = fork [4] %40 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %42 = mux %67#1 [%5#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %45 = extui %44#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %46:4 = fork [4] %45 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %47 = mux %67#2 [%5#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %50 = extui %49#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %52 = mux %67#3 [%5#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %55 = extui %54#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %57 = mux %67#4 [%5#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %60 = extui %59#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %61:4 = fork [4] %60 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %62 = mux %67#5 [%5#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %64:2 = fork [2] %63 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %65 = extui %64#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %66:4 = fork [4] %65 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%9#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %67:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %68 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <>
    %69:4 = fork [4] %68 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %70 = constant %69#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %71 = constant %69#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %72 = constant %69#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %73 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %74 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %76 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %77:3 = fork [3] %76 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %78 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %79 = constant %78 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %80:6 = fork [6] %79 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %81 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %82 = constant %81 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %83:6 = fork [6] %82 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %84 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %85 = constant %84 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %86:6 = fork [6] %85 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %87 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %88 = constant %87 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %89:6 = fork [6] %88 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %90 = shli %41#0, %89#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %91 = trunci %90 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %92 = shli %41#1, %86#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %93 = trunci %92 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %94 = addi %91, %93 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %95 = shli %41#2, %83#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %97 = shli %41#3, %80#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %98 = trunci %97 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %99 = addi %96, %98 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %100 = addi %94, %99 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %101 = addi %100, %18 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%101] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %102 = subi %dataResult, %30#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %103 = muli %102, %34#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %104 = shrsi %103, %77#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %105 = shli %46#0, %89#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %107 = shli %46#1, %86#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %108 = trunci %107 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %109 = addi %106, %108 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %110 = shli %46#2, %83#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %112 = shli %46#3, %80#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %113 = trunci %112 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %114 = addi %111, %113 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %115 = addi %109, %114 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %116 = addi %115, %19 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %117 = buffer %116, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i10>
    %addressResult_6, %dataResult_7 = store[%117] %104 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %118 = shli %51#0, %89#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %120 = shli %51#1, %86#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %123 = shli %51#2, %83#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %124 = trunci %123 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %125 = shli %51#3, %80#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %127 = addi %124, %126 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %128 = addi %122, %127 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %129 = addi %128, %20 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%129] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %130 = subi %dataResult_9, %30#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %131 = muli %130, %34#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %132 = shrsi %131, %77#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %133 = shli %56#0, %89#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %134 = trunci %133 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %135 = shli %56#1, %86#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %137 = addi %134, %136 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %138 = shli %56#2, %83#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %140 = shli %56#3, %80#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %142 = addi %139, %141 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %143 = addi %137, %142 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %144 = addi %143, %21 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %145 = buffer %144, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %addressResult_10, %dataResult_11 = store[%145] %132 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %146 = shli %61#0, %89#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %148 = shli %61#1, %86#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %150 = addi %147, %149 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %151 = shli %61#2, %83#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %153 = shli %61#3, %80#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %155 = addi %152, %154 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %156 = addi %150, %155 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %157 = addi %156, %22 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%157] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %158 = subi %dataResult_13, %30#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %159 = muli %158, %34#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %160 = shrsi %159, %77#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %161 = shli %66#0, %89#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %163 = shli %66#1, %86#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %164 = trunci %163 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %165 = addi %162, %164 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %166 = shli %66#2, %83#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %168 = shli %66#3, %80#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %169 = trunci %168 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %170 = addi %167, %169 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %171 = addi %165, %170 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %172 = addi %171, %23 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %173 = buffer %172, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %addressResult_14, %dataResult_15 = store[%173] %160 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %174 = addi %24, %25 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %175 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i6>
    %176:2 = fork [2] %175 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %177 = trunci %176#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %178 = constant %73 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %179 = cmpi ult, %176#1, %178 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %180:11 = fork [11] %179 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %180#0, %177 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %180#8, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %180#9, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %181 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %182 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %180#7, %182 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %183 = buffer %39#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %trueResult_22, %falseResult_23 = cond_br %180#1, %183 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %184 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %180#2, %184 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %185 = buffer %49#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %180#3, %185 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %186 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %187 = buffer %186, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %180#4, %187 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %188 = buffer %59#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %180#5, %188 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %189 = buffer %64#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %180#6, %189 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %trueResult_34, %falseResult_35 = cond_br %180#10, %69#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %190 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %191 = constant %193 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %192 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %193 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %194 = addi %190, %191 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %195:2 = fork [2] %194 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %196 = trunci %195#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %197 = constant %192 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %198 = cmpi ult, %195#1, %197 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %199:4 = fork [4] %198 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %199#0, %196 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %trueResult_38, %falseResult_39 = cond_br %199#1, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %199#2, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %199#3, %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %200:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

