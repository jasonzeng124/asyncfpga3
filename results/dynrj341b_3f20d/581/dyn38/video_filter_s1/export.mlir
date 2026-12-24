module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%75, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %298#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%76, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %298#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%77, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %298#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %14 = mux %73#0 [%11, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %16:8 = fork [8] %15 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %17 = extui %16#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %18 = buffer %16#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %19 = buffer %18, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %20 = extui %19 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %21 = extui %16#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %22 = buffer %16#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %23 = buffer %22, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %24 = extui %23 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %25 = extui %16#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %26 = buffer %16#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %27 = buffer %26, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %28 = extui %27 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %29 = buffer %16#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %30 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %31 = constant %79 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %32 = extui %16#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %33 = constant %80 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %34 = mux %73#7 [%12, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %37:7 = fork [7] %36 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %38 = mux %73#8 [%13, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %41:7 = fork [7] %40 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %42 = mux %73#9 [%5#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %73#1 [%5#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %46 = extui %45#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %47:8 = fork [8] %46 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %48 = mux %73#2 [%5#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %50:2 = fork [2] %49 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %51 = extui %50#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %52:8 = fork [8] %51 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %53 = mux %73#3 [%5#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %56 = extui %55#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %57:8 = fork [8] %56 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %58 = mux %73#4 [%5#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %61 = extui %60#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %62:8 = fork [8] %61 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %63 = mux %73#5 [%5#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = buffer %63, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %66 = extui %65#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %67:8 = fork [8] %66 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %68 = mux %73#6 [%5#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %71 = extui %70#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %72:8 = fork [8] %71 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%9#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %73:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %74:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %75 = constant %74#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %76 = constant %74#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %77 = constant %74#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %78 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %79 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %80 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %81 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %82 = constant %81 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %83:6 = fork [6] %82 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %84 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %85 = constant %84 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %86:12 = fork [12] %85 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %87 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %88 = constant %87 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %89:12 = fork [12] %88 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %90 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %91 = constant %90 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %92:12 = fork [12] %91 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %93 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %94 = constant %93 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %95:12 = fork [12] %94 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %96 = shli %47#0, %95#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %97 = trunci %96 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %98 = shli %47#1, %92#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %99 = trunci %98 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %100 = addi %97, %99 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %101 = shli %47#2, %89#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %103 = shli %47#3, %86#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %105 = addi %102, %104 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %106 = addi %100, %105 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %107 = addi %106, %17 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%107] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %108 = subi %dataResult, %37#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %109 = muli %108, %41#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %110 = shrsi %109, %83#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %111 = shli %52#0, %95#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %113 = shli %52#1, %92#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %115 = addi %112, %114 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %116 = shli %52#2, %89#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %118 = shli %52#3, %86#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %120 = addi %117, %119 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %121 = buffer %115, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %122 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %123 = addi %121, %122 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %124 = addi %123, %20 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_6, %dataResult_7 = store[%124] %110 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %125 = shli %57#0, %95#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %127 = shli %57#1, %92#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %129 = addi %126, %128 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %130 = shli %57#2, %89#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %131 = trunci %130 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %132 = shli %57#3, %86#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %134 = addi %131, %133 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %135 = addi %129, %134 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %136 = addi %135, %21 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%136] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %137 = subi %dataResult_9, %37#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %138 = muli %137, %41#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %139 = shrsi %138, %83#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %140 = shli %62#0, %95#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %142 = shli %62#1, %92#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %144 = addi %141, %143 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %145 = shli %62#2, %89#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %147 = shli %62#3, %86#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %149 = addi %146, %148 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %150 = buffer %144, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %151 = buffer %149, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i10>
    %152 = addi %150, %151 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %153 = addi %152, %24 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%153] %139 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %154 = shli %67#0, %95#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %155 = trunci %154 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %156 = shli %67#1, %92#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %157 = trunci %156 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %158 = addi %155, %157 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %159 = shli %67#2, %89#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %161 = shli %67#3, %86#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %163 = addi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %164 = addi %158, %163 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %165 = addi %164, %25 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%165] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %166 = subi %dataResult_13, %37#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %167 = muli %166, %41#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %168 = shrsi %167, %83#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %169 = shli %72#0, %95#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %170 = trunci %169 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %171 = shli %72#1, %92#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %173 = addi %170, %172 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %174 = shli %72#2, %89#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %175 = trunci %174 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %176 = shli %72#3, %86#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %178 = addi %175, %177 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %179 = addi %173, %178 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %181 = buffer %180, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %182 = addi %181, %28 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%182] %168 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %183 = addi %32, %33 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %184:6 = fork [6] %183 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %185 = extui %184#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %186 = extui %184#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %187 = extui %184#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %188 = extui %184#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %189 = extui %184#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %190 = extui %184#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %191 = shli %47#4, %95#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %192 = trunci %191 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %193 = shli %47#5, %92#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %194 = trunci %193 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %195 = addi %192, %194 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %196 = shli %47#6, %89#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %197 = trunci %196 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %198 = shli %47#7, %86#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %199 = trunci %198 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %200 = addi %197, %199 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %201 = addi %195, %200 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %202 = addi %201, %185 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%202] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %203 = subi %dataResult_17, %37#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %204 = muli %203, %41#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %205 = shrsi %204, %83#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %206 = shli %52#4, %95#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %207 = trunci %206 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %208 = shli %52#5, %92#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %209 = trunci %208 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %210 = addi %207, %209 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %211 = shli %52#6, %89#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %212 = trunci %211 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %213 = shli %52#7, %86#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %214 = trunci %213 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %215 = addi %212, %214 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %216 = addi %210, %215 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %217 = addi %216, %186 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %218 = buffer %217, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %addressResult_18, %dataResult_19 = store[%218] %205 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %219 = shli %57#4, %95#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %220 = trunci %219 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %221 = shli %57#5, %92#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %222 = trunci %221 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %223 = addi %220, %222 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %224 = shli %57#6, %89#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %225 = trunci %224 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %226 = shli %57#7, %86#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %227 = trunci %226 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %228 = addi %225, %227 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %229 = addi %223, %228 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %230 = addi %229, %187 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%230] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %231 = subi %dataResult_21, %37#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %232 = muli %231, %41#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %233 = shrsi %232, %83#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %234 = shli %62#4, %95#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %235 = trunci %234 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %236 = shli %62#5, %92#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %237 = trunci %236 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %238 = addi %235, %237 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %239 = shli %62#6, %89#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %240 = trunci %239 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %241 = shli %62#7, %86#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %242 = trunci %241 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %243 = addi %240, %242 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %244 = addi %238, %243 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %245 = addi %244, %188 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %246 = buffer %245, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %addressResult_22, %dataResult_23 = store[%246] %233 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %247 = shli %67#4, %95#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %248 = trunci %247 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %249 = shli %67#5, %92#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %250 = trunci %249 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %251 = addi %248, %250 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %252 = shli %67#6, %89#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %253 = trunci %252 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %254 = shli %67#7, %86#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %255 = trunci %254 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %256 = addi %253, %255 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %257 = addi %251, %256 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %258 = addi %257, %189 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%258] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %259 = subi %dataResult_25, %37#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %260 = muli %259, %41#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %261 = shrsi %260, %83#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %262 = shli %72#4, %95#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %263 = trunci %262 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %264 = shli %72#5, %92#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %265 = trunci %264 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %266 = addi %263, %265 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %267 = shli %72#6, %89#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %268 = trunci %267 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %269 = shli %72#7, %86#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %270 = trunci %269 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %271 = addi %268, %270 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %272 = addi %266, %271 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %273 = addi %272, %190 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %274 = buffer %273, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %addressResult_26, %dataResult_27 = store[%274] %261 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %275 = addi %30, %31 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %276:2 = fork [2] %275 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %277 = trunci %276#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %278 = constant %78 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %279 = cmpi ult, %276#1, %278 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %280:11 = fork [11] %279 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %280#0, %277 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %280#1, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %280#2, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %281 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %282 = buffer %281, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %280#3, %282 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %283 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %280#10, %283 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %284 = buffer %50#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %280#9, %284 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %285 = buffer %55#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %280#8, %285 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %286 = buffer %60#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %280#7, %286 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %287 = buffer %65#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %280#6, %287 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %288 = buffer %70#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %280#5, %288 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %289 = buffer %74#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_46, %falseResult_47 = cond_br %280#4, %289 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %290 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %291 = constant %290 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %292 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %293 = constant %292 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %294 = addi %falseResult_33, %293 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %295:2 = fork [2] %294 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %296 = cmpi ne, %295#1, %291 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %297:4 = fork [4] %296 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %297#3, %295#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %297#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %297#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %297#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %298:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

