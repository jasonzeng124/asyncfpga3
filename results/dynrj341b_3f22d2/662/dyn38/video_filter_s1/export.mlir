module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%72, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %308#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%73, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %308#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%74, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %308#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = mux %7#0 [%2, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4:7 = fork [7] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %5 = mux %7#1 [%arg0, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %7#2 [%arg1, %trueResult_52] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_54]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %11 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i5>
    %12 = mux %69#0 [%10, %11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i5>
    %14:8 = fork [8] %13 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %15 = extui %14#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %16 = extui %14#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %17 = extui %14#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %18 = extui %14#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %19 = extui %14#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %20 = buffer %14#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %21 = buffer %20, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %22 = extui %21 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %23 = extui %14#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %24 = constant %76 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %25 = extui %14#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %26 = constant %77 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %27 = mux %69#7 [%5, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %30:7 = fork [7] %29 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %31 = mux %69#8 [%6, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %34:7 = fork [7] %33 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %35 = mux %69#9 [%4#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %69#1 [%4#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %38 = extui %37#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %39:8 = fork [8] %38 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %40 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i32>
    %42 = mux %69#2 [%4#1, %41] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %44 = extui %43#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %45:8 = fork [8] %44 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %46 = mux %69#3 [%4#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %49 = extui %48#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %50:8 = fork [8] %49 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %51 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i32>
    %53 = mux %69#4 [%4#3, %52] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %55 = extui %54#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %56:8 = fork [8] %55 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %57 = mux %69#5 [%4#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %59 = extui %58#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %60:8 = fork [8] %59 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %61 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i32>
    %63 = mux %69#6 [%4#5, %62] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %64:2 = fork [2] %63 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %65 = extui %64#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %66:8 = fork [8] %65 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %67 = buffer %trueResult_46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <>
    %result_4, %index_5 = control_merge [%8#1, %67]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %68 = buffer %index_5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i1>
    %69:10 = fork [10] %68 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %70 = buffer %result_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <>
    %71:4 = fork [4] %70 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %72 = constant %71#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %73 = constant %71#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %74 = constant %71#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %76 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %77 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %78 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %79 = constant %78 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %80:6 = fork [6] %79 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %81 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %82 = constant %81 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %83:12 = fork [12] %82 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %84 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %85 = constant %84 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %86:12 = fork [12] %85 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %87 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %88 = constant %87 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %89:12 = fork [12] %88 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %90 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %91 = constant %90 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %92:12 = fork [12] %91 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %93 = shli %39#0, %92#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %94 = trunci %93 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %95 = shli %39#1, %89#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %97 = addi %94, %96 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %98 = shli %39#2, %86#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %99 = trunci %98 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %100 = shli %39#3, %83#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %101 = trunci %100 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %102 = addi %99, %101 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %103 = addi %97, %102 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %104 = addi %103, %15 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%104] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %105 = subi %dataResult, %30#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %106 = muli %105, %34#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %107 = shrsi %106, %80#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %108 = shli %45#0, %92#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %110 = shli %45#1, %89#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %113 = shli %45#2, %86#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %115 = shli %45#3, %83#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %118 = addi %112, %117 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %119 = addi %118, %16 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %121 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i10>
    %addressResult_6, %dataResult_7 = store[%121] %107 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %122 = shli %50#0, %92#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %124 = shli %50#1, %89#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %127 = shli %50#2, %86#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %129 = shli %50#3, %83#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %131 = addi %128, %130 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %132 = addi %126, %131 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %133 = addi %132, %17 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%133] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %134 = subi %dataResult_9, %30#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %135 = muli %134, %34#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %136 = shrsi %135, %80#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %137 = shli %56#0, %92#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %139 = shli %56#1, %89#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %140 = trunci %139 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %141 = addi %138, %140 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %142 = shli %56#2, %86#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %144 = shli %56#3, %83#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %145 = trunci %144 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %146 = addi %143, %145 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %147 = addi %141, %146 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %148 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i10>
    %149 = buffer %148, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i10>
    %150 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i10>
    %151 = buffer %150, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i10>
    %152 = addi %151, %149 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%152] %136 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %153 = shli %60#0, %92#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %155 = shli %60#1, %89#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %156 = trunci %155 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %157 = addi %154, %156 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %158 = shli %60#2, %86#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %159 = trunci %158 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %160 = shli %60#3, %83#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %161 = trunci %160 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %162 = addi %159, %161 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %163 = addi %157, %162 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %164 = addi %163, %19 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%164] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %165 = subi %dataResult_13, %30#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %166 = muli %165, %34#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %167 = shrsi %166, %80#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %168 = shli %66#0, %92#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %169 = trunci %168 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %170 = shli %66#1, %89#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %171 = trunci %170 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %172 = addi %169, %171 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %173 = shli %66#2, %86#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %174 = trunci %173 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %175 = shli %66#3, %83#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %176 = trunci %175 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %177 = addi %174, %176 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %178 = addi %172, %177 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i10>
    %180 = buffer %179, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i10>
    %181 = addi %180, %22 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%181] %167 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %182 = addi %25, %26 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %183:6 = fork [6] %182 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %184 = extui %183#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %185 = extui %183#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %186 = extui %183#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %187 = extui %183#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %188 = extui %183#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %189 = extui %183#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %190 = shli %39#4, %92#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %191 = trunci %190 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %192 = shli %39#5, %89#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %194 = addi %191, %193 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %195 = shli %39#6, %86#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %196 = trunci %195 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %197 = shli %39#7, %83#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %198 = trunci %197 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %199 = addi %196, %198 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %200 = addi %194, %199 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %201 = addi %200, %184 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%201] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %202 = subi %dataResult_17, %30#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %203 = muli %202, %34#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %204 = shrsi %203, %80#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %205 = shli %45#4, %92#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %206 = trunci %205 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %207 = shli %45#5, %89#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %208 = trunci %207 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %209 = addi %206, %208 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %210 = shli %45#6, %86#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %211 = trunci %210 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %212 = shli %45#7, %83#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %213 = trunci %212 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %214 = addi %211, %213 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %215 = addi %209, %214 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %216 = addi %215, %185 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %218 = buffer %217, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %addressResult_18, %dataResult_19 = store[%218] %204 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %219 = shli %50#4, %92#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %220 = trunci %219 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %221 = shli %50#5, %89#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %222 = trunci %221 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %223 = addi %220, %222 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %224 = shli %50#6, %86#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %225 = trunci %224 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %226 = shli %50#7, %83#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %227 = trunci %226 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %228 = addi %225, %227 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %229 = addi %223, %228 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %230 = addi %229, %186 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%230] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %231 = subi %dataResult_21, %30#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %232 = muli %231, %34#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %233 = shrsi %232, %80#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %234 = shli %56#4, %92#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %235 = trunci %234 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %236 = shli %56#5, %89#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %237 = trunci %236 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %238 = addi %235, %237 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %239 = shli %56#6, %86#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %240 = trunci %239 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %241 = shli %56#7, %83#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %242 = trunci %241 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %243 = addi %240, %242 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %244 = addi %238, %243 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %245 = addi %244, %187 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %246 = buffer %245, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i10>
    %247 = buffer %246, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %addressResult_22, %dataResult_23 = store[%247] %233 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %248 = shli %60#4, %92#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %249 = trunci %248 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %250 = shli %60#5, %89#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %251 = trunci %250 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %252 = addi %249, %251 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %253 = shli %60#6, %86#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %254 = trunci %253 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %255 = shli %60#7, %83#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %256 = trunci %255 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %257 = addi %254, %256 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %258 = addi %252, %257 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %259 = addi %258, %188 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%259] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %260 = subi %dataResult_25, %30#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %261 = muli %260, %34#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %262 = shrsi %261, %80#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %263 = shli %66#4, %92#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %264 = trunci %263 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %265 = shli %66#5, %89#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %266 = trunci %265 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %267 = addi %264, %266 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %268 = shli %66#6, %86#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %269 = trunci %268 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %270 = shli %66#7, %83#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %271 = trunci %270 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %272 = addi %269, %271 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %273 = addi %267, %272 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %274 = buffer %189, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i10>
    %275 = buffer %273, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %276 = addi %275, %274 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %addressResult_26, %dataResult_27 = store[%276] %262 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %277 = addi %23, %24 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %278:2 = fork [2] %277 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %279 = trunci %278#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %280 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %281 = cmpi ult, %278#1, %280 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %282:11 = fork [11] %281 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %282#0, %279 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %283 = buffer %282#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %283, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %284 = buffer %282#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %284, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %285 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %286 = buffer %285, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %287 = buffer %282#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %287, %286 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %288 = buffer %37#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %289 = buffer %288, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %290 = buffer %282#10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %290, %289 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %282#9, %43#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %291 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %292 = buffer %282#8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %292, %291 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %282#7, %54#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %293 = buffer %58#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %294 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %295 = buffer %282#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %295, %294 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %282#5, %64#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %296 = buffer %71#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %297 = buffer %282#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %297, %296 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %298 = buffer %falseResult_33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i32>
    %299 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %300 = constant %299 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %301 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %302 = constant %301 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %303 = addi %298, %302 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %304:2 = fork [2] %303 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %305 = cmpi ne, %304#1, %300 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %306:4 = fork [4] %305 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %306#3, %304#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %306#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %307 = buffer %306#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_52, %falseResult_53 = cond_br %307, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %306#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %308:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

