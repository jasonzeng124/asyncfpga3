module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%68, %addressResult_8, %addressResult_10, %dataResult_11) %198#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%69, %addressResult_12, %addressResult_14, %dataResult_15) %198#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%70, %addressResult, %addressResult_6, %dataResult_7) %198#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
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
    %14 = mux %66#7 [%11, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %16:7 = fork [7] %15 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %17 = extui %16#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %18 = extui %16#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %19 = extui %16#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %20 = extui %16#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %21 = extui %16#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %22 = buffer %16#5, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %23 = extui %22 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %24 = buffer %16#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %25 = extui %24 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %26 = constant %72 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %27 = mux %66#8 [%12, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %30:4 = fork [4] %29 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %31 = mux %66#9 [%13, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %35 = mux %66#6 [%5#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %36 = mux %66#0 [%5#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i5>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %39 = extui %38#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %40:4 = fork [4] %39 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %41 = mux %66#1 [%5#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %44 = extui %43#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %45:4 = fork [4] %44 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %46 = mux %66#2 [%5#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %49 = extui %48#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %50:4 = fork [4] %49 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %51 = mux %66#3 [%5#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %54 = extui %53#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %56 = mux %66#4 [%5#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %59 = extui %58#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %60:4 = fork [4] %59 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %61 = mux %66#5 [%5#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %64 = extui %63#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %65:4 = fork [4] %64 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%9#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %66:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %67:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %68 = constant %67#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %69 = constant %67#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %70 = constant %67#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %71 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %72 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %73 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %74 = constant %73 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %75:3 = fork [3] %74 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %76 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %77 = constant %76 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %78:6 = fork [6] %77 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %79 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %80 = constant %79 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %81:6 = fork [6] %80 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %82 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %83 = constant %82 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %84:6 = fork [6] %83 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %85 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %86 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %87:6 = fork [6] %86 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %88 = shli %40#0, %87#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %89 = trunci %88 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %90 = shli %40#1, %84#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %91 = trunci %90 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %92 = addi %89, %91 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %93 = shli %40#2, %81#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %94 = trunci %93 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %95 = shli %40#3, %78#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %97 = addi %94, %96 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %98 = addi %92, %97 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %99 = addi %98, %17 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%99] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %100 = subi %dataResult, %30#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %101 = muli %100, %34#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %102 = shrsi %101, %75#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %103 = shli %45#0, %87#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %105 = shli %45#1, %84#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %108 = shli %45#2, %81#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %110 = shli %45#3, %78#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %113 = addi %107, %112 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %114 = addi %113, %18 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %115 = buffer %114, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i10>
    %addressResult_6, %dataResult_7 = store[%115] %102 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %116 = shli %50#0, %87#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %118 = shli %50#1, %84#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %120 = addi %117, %119 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %121 = shli %50#2, %81#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %122 = trunci %121 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %123 = shli %50#3, %78#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %124 = trunci %123 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %125 = addi %122, %124 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %126 = addi %120, %125 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %127 = addi %126, %19 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%127] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %128 = subi %dataResult_9, %30#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %129 = muli %128, %34#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %130 = shrsi %129, %75#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %131 = shli %55#0, %87#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %132 = trunci %131 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %133 = shli %55#1, %84#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %134 = trunci %133 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %135 = addi %132, %134 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %136 = shli %55#2, %81#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %137 = trunci %136 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %138 = shli %55#3, %78#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %140 = addi %137, %139 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %141 = addi %135, %140 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %142 = addi %141, %20 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %143 = buffer %142, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i10>
    %addressResult_10, %dataResult_11 = store[%143] %130 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %144 = shli %60#0, %87#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %145 = trunci %144 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %146 = shli %60#1, %84#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %148 = addi %145, %147 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %149 = shli %60#2, %81#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %150 = trunci %149 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %151 = shli %60#3, %78#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %153 = addi %150, %152 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %154 = addi %148, %153 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %155 = addi %154, %21 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%155] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %156 = subi %dataResult_13, %30#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %157 = muli %156, %34#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %158 = shrsi %157, %75#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %159 = shli %65#0, %87#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %161 = shli %65#1, %84#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %163 = addi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %164 = shli %65#2, %81#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %166 = shli %65#3, %78#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %168 = addi %165, %167 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %169 = addi %163, %168 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %171 = buffer %170, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %172 = addi %171, %23 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%172] %158 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %173 = addi %25, %26 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %174:2 = fork [2] %173 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %175 = trunci %174#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %176 = constant %71 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %177 = cmpi ult, %174#1, %176 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %178:11 = fork [11] %177 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %178#0, %175 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %178#8, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %178#9, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %179 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %178#7, %180 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %181 = buffer %38#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i5>
    %trueResult_22, %falseResult_23 = cond_br %178#1, %181 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %182 = buffer %43#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %178#2, %182 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %183 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %178#3, %183 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %184 = buffer %53#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %178#4, %184 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %185 = buffer %58#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %178#5, %185 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %186 = buffer %63#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %178#6, %186 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %187 = buffer %67#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <>
    %trueResult_34, %falseResult_35 = cond_br %178#10, %187 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %188 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %189 = constant %191 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %190 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %191 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %192 = addi %188, %189 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %193:2 = fork [2] %192 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %194 = trunci %193#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %195 = constant %190 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %196 = cmpi ult, %193#1, %195 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %197:4 = fork [4] %196 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %197#0, %194 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %trueResult_38, %falseResult_39 = cond_br %197#1, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %197#2, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %197#3, %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %198:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

