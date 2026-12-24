module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%104, %addressResult_8, %addressResult_10, %dataResult_11) %330#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%105, %addressResult_12, %addressResult_14, %dataResult_15) %330#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%106, %addressResult, %addressResult_6, %dataResult_7) %330#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer153"} : <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer154"} : <i5>
    %5 = mux %18#0 [%2, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <i5>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i5>
    %8:7 = fork [7] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %9 = buffer %trueResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer155"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer156"} : <i32>
    %11 = mux %18#1 [%arg0, %10] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer157"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer158"} : <i32>
    %14 = mux %18#2 [%arg1, %13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer159"} : <>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer160"} : <>
    %result, %index = control_merge [%0#2, %16]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer142"} : <i1>
    %18:3 = fork [3] %17 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %19:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %20 = constant %19#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %21 = extui %20 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %22 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <i32>
    %23 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer129"} : <i5>
    %24 = mux %102#7 [%21, %23] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %27:7 = fork [7] %26 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %28 = buffer %27#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %30 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %31 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %32 = buffer %27#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %34 = extui %33 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %35 = extui %27#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %36 = buffer %27#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %37 = buffer %36, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %39 = buffer %27#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %40 = buffer %39, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %42 = extui %27#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %43 = constant %108 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %44 = buffer %102#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %45 = buffer %trueResult_16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer130"} : <i32>
    %46 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer143"} : <i32>
    %47 = mux %44 [%46, %45] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %50:4 = fork [4] %49 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %51 = buffer %trueResult_18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer131"} : <i32>
    %52 = mux %102#9 [%22, %51] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %56 = buffer %trueResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer132"} : <i5>
    %57 = mux %102#6 [%8#6, %56] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %58 = buffer %trueResult_22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer133"} : <i5>
    %59 = mux %102#0 [%8#0, %58] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %62:2 = fork [2] %61 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %63 = buffer %62#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %64 = extui %63 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %65:4 = fork [4] %64 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %66 = buffer %trueResult_24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer134"} : <i5>
    %67 = mux %102#1 [%8#1, %66] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %70:2 = fork [2] %69 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %71 = extui %70#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %72:4 = fork [4] %71 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %73 = buffer %trueResult_26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer135"} : <i5>
    %74 = mux %102#2 [%8#2, %73] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i5>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i5>
    %77:2 = fork [2] %76 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %78 = extui %77#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %79:4 = fork [4] %78 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %80 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer136"} : <i5>
    %81 = mux %102#3 [%8#3, %80] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i5>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i5>
    %84:2 = fork [2] %83 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %85 = extui %84#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %86:4 = fork [4] %85 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %87 = buffer %trueResult_30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer137"} : <i5>
    %88 = mux %102#4 [%8#4, %87] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i5>
    %90:2 = fork [2] %89 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %91 = extui %90#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %92:4 = fork [4] %91 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %93 = buffer %trueResult_32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer138"} : <i5>
    %94 = mux %102#5 [%8#5, %93] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i5>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i5>
    %97:2 = fork [2] %96 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %98 = extui %97#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %99:4 = fork [4] %98 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%19#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %100 = buffer %index_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %102:10 = fork [10] %101 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %103:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %104 = constant %103#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %105 = constant %103#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %106 = constant %103#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %107 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %108 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %109 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %110 = constant %109 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %111:3 = fork [3] %110 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %112 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %113 = constant %112 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %114:6 = fork [6] %113 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %115 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %116 = constant %115 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %117:6 = fork [6] %116 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %118 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %119 = constant %118 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %120:6 = fork [6] %119 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %121 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %122 = constant %121 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %123:6 = fork [6] %122 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %124 = shli %65#0, %123#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %126 = shli %65#1, %120#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %129 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i10>
    %130 = addi %129, %128 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %131 = shli %65#2, %117#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %132 = trunci %131 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %133 = shli %65#3, %114#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i64>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %137 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i10>
    %138 = addi %137, %136 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %139 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i10>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i10>
    %141 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i10>
    %142 = addi %140, %141 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <i10>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer52"} : <i10>
    %145 = addi %144, %30 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%145] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %146 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <i32>
    %147 = subi %146, %50#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %148 = buffer %55#3, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %149 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer54"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer55"} : <i32>
    %151 = muli %150, %148 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer56"} : <i32>
    %153 = shrsi %152, %111#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %154 = shli %72#0, %123#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer57"} : <i64>
    %156 = trunci %155 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %157 = shli %72#1, %120#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %158 = buffer %157, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer58"} : <i64>
    %159 = trunci %158 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %160 = addi %156, %159 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %161 = shli %72#2, %117#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i64>
    %163 = trunci %162 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %164 = shli %72#3, %114#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i64>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %168 = addi %163, %167 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %169 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i10>
    %170 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i10>
    %171 = addi %169, %170 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %172 = buffer %31, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i10>
    %173 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i10>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i10>
    %175 = addi %174, %172 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i10>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <i10>
    %addressResult_6, %dataResult_7 = store[%177] %153 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %178 = shli %79#0, %123#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %179 = trunci %178 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %180 = shli %79#1, %120#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %181 = trunci %180 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %182 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i10>
    %183 = buffer %181, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i10>
    %184 = addi %182, %183 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %185 = shli %79#2, %117#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %186 = trunci %185 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %187 = shli %79#3, %114#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i64>
    %189 = trunci %188 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %190 = buffer %186, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer72"} : <i10>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i10>
    %192 = addi %191, %189 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %193 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer70"} : <i10>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer71"} : <i10>
    %195 = buffer %192, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i10>
    %196 = buffer %195, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i10>
    %197 = addi %194, %196 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %198 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <i10>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <i10>
    %200 = addi %199, %34 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%200] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %201 = buffer %dataResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer80"} : <i32>
    %203 = subi %202, %50#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %204 = buffer %55#2, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %205 = muli %203, %204 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer81"} : <i32>
    %207 = shrsi %206, %111#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %208 = shli %86#0, %123#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %209 = trunci %208 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %210 = shli %86#1, %120#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %211 = buffer %210, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer86"} : <i64>
    %212 = trunci %211 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %213 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer84"} : <i10>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i10>
    %215 = addi %214, %212 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %216 = shli %86#2, %117#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer88"} : <i64>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer89"} : <i64>
    %219 = trunci %218 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %220 = shli %86#3, %114#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer90"} : <i64>
    %222 = trunci %221 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %223 = addi %219, %222 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %224 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i10>
    %225 = buffer %223, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer91"} : <i10>
    %226 = buffer %225, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer92"} : <i10>
    %227 = addi %224, %226 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %228 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i10>
    %229 = buffer %228, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i10>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i10>
    %231 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer93"} : <i10>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i10>
    %233 = addi %232, %230 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %234 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i32>
    %235 = buffer %234, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i32>
    %addressResult_10, %dataResult_11 = store[%233] %235 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %236 = shli %92#0, %123#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %237 = trunci %236 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %238 = shli %92#1, %120#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer96"} : <i64>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i64>
    %241 = trunci %240 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %242 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i10>
    %243 = addi %242, %241 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %244 = shli %92#2, %117#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %245 = trunci %244 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %246 = shli %92#3, %114#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %247 = buffer %246, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer101"} : <i64>
    %248 = buffer %247, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer102"} : <i64>
    %249 = trunci %248 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %250 = buffer %245, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer100"} : <i10>
    %251 = addi %250, %249 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %252 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i10>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer99"} : <i10>
    %254 = buffer %251, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer103"} : <i10>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer104"} : <i10>
    %256 = addi %253, %255 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer105"} : <i10>
    %258 = buffer %257, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer106"} : <i10>
    %259 = addi %258, %38 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer107"} : <i10>
    %addressResult_12, %dataResult_13 = load[%260] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %261 = subi %dataResult_13, %50#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %262 = buffer %55#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %264 = buffer %261, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer108"} : <i32>
    %265 = buffer %264, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer109"} : <i32>
    %266 = muli %265, %263 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %267 = shrsi %266, %111#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %268 = shli %99#0, %123#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %269 = trunci %268 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %270 = shli %99#1, %120#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %271 = trunci %270 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %272 = buffer %269, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer112"} : <i10>
    %273 = buffer %271, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer113"} : <i10>
    %274 = addi %272, %273 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %275 = shli %99#2, %117#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %276 = trunci %275 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %277 = shli %99#3, %114#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %278 = trunci %277 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %279 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer115"} : <i10>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer116"} : <i10>
    %281 = buffer %278, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer117"} : <i10>
    %282 = addi %280, %281 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %283 = buffer %274, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer114"} : <i10>
    %284 = buffer %282, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer118"} : <i10>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer119"} : <i10>
    %286 = addi %283, %285 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer120"} : <i10>
    %288 = buffer %287, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer121"} : <i10>
    %289 = addi %288, %41 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %290 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer110"} : <i32>
    %291 = buffer %290, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer111"} : <i32>
    %292 = buffer %289, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer122"} : <i10>
    %addressResult_14, %dataResult_15 = store[%292] %291 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %293 = addi %42, %43 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer123"} : <i6>
    %295:2 = fork [2] %294 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %296 = buffer %295#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer124"} : <i6>
    %297 = trunci %296 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %298 = constant %107 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %299 = cmpi ult, %295#1, %298 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %300 = buffer %299, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer125"} : <i1>
    %301 = buffer %300, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer126"} : <i1>
    %302:11 = fork [11] %301 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %302#0, %297 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %303 = buffer %302#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer127"} : <i1>
    %304 = buffer %303, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer128"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %304, %50#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %302#9, %55#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %305 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %302#7, %305 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_22, %falseResult_23 = cond_br %302#1, %62#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %306 = buffer %70#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %302#2, %306 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %302#3, %77#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %307 = buffer %84#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %302#4, %307 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %302#5, %90#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %308 = buffer %97#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %302#6, %308 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %309 = buffer %103#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <>
    %310 = buffer %309, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <>
    %trueResult_34, %falseResult_35 = cond_br %302#10, %310 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %311 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer144"} : <i32>
    %312 = buffer %311, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer145"} : <i32>
    %313 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer146"} : <i5>
    %314 = buffer %313, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer147"} : <i5>
    %315 = extui %314 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %316 = constant %318 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %317 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %318 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %319 = addi %315, %316 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer151"} : <i6>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer152"} : <i6>
    %322:2 = fork [2] %321 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %323 = trunci %322#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %324 = constant %317 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %325 = cmpi ult, %322#1, %324 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %326:4 = fork [4] %325 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %326#0, %323 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %327 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer148"} : <i32>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer149"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %326#1, %328 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %326#2, %312 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %329 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer150"} : <>
    %trueResult_42, %falseResult_43 = cond_br %326#3, %329 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %330:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

