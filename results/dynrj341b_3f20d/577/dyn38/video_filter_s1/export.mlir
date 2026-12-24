module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%75, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %311#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%76, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %311#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%77, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %311#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %14 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer45"} : <i5>
    %15 = mux %73#0 [%11, %14] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %17:8 = fork [8] %16 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %18 = extui %17#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %19 = extui %17#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %20 = extui %17#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %21 = extui %17#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %22 = extui %17#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %23 = extui %17#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %24 = extui %17#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %25 = constant %79 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %26 = extui %17#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %27 = constant %80 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %28 = mux %73#7 [%12, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %31:7 = fork [7] %30 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %32 = mux %73#8 [%13, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %35:7 = fork [7] %34 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %36 = mux %73#9 [%5#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer46"} : <i32>
    %38 = mux %73#1 [%5#0, %37] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %41 = extui %40#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %42:8 = fork [8] %41 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %43 = buffer %trueResult_36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer47"} : <i32>
    %44 = mux %73#2 [%5#1, %43] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %47 = extui %46#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %48:8 = fork [8] %47 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %49 = mux %73#3 [%5#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %52 = extui %51#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %53:8 = fork [8] %52 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %54 = buffer %trueResult_40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer48"} : <i32>
    %55 = mux %73#4 [%5#3, %54] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %58 = extui %57#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %59:8 = fork [8] %58 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %60 = buffer %trueResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer49"} : <i32>
    %61 = mux %73#5 [%5#4, %60] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %64 = extui %63#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %65:8 = fork [8] %64 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %66 = buffer %trueResult_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer50"} : <i32>
    %67 = mux %73#6 [%5#5, %66] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %70 = extui %69#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %71:8 = fork [8] %70 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %72 = buffer %trueResult_46, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer51"} : <>
    %result_4, %index_5 = control_merge [%9#1, %72]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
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
    %96 = shli %42#0, %95#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %97 = trunci %96 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %98 = shli %42#1, %92#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %99 = trunci %98 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %100 = addi %97, %99 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %101 = shli %42#2, %89#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %103 = shli %42#3, %86#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %105 = addi %102, %104 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %106 = addi %100, %105 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %107 = addi %106, %18 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%107] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %108 = subi %dataResult, %31#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %109 = muli %108, %35#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %110 = shrsi %109, %83#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %111 = shli %48#0, %95#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %113 = shli %48#1, %92#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %115 = addi %112, %114 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %116 = shli %48#2, %89#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %118 = shli %48#3, %86#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %120 = addi %117, %119 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %121 = addi %115, %120 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %122 = addi %121, %19 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %123 = buffer %122, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %addressResult_6, %dataResult_7 = store[%123] %110 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %124 = shli %53#0, %95#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %126 = shli %53#1, %92#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %127 = trunci %126 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %128 = addi %125, %127 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %129 = shli %53#2, %89#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %131 = shli %53#3, %86#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %132 = trunci %131 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %133 = addi %130, %132 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %134 = addi %128, %133 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %135 = addi %134, %20 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%135] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %136 = subi %dataResult_9, %31#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %137 = muli %136, %35#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %138 = shrsi %137, %83#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %139 = shli %59#0, %95#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %140 = trunci %139 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %141 = shli %59#1, %92#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %142 = trunci %141 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %143 = addi %140, %142 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %144 = shli %59#2, %89#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %145 = trunci %144 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %146 = shli %59#3, %86#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %148 = addi %145, %147 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %149 = addi %143, %148 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %150 = buffer %21, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i10>
    %151 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i10>
    %152 = buffer %151, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i10>
    %153 = addi %152, %150 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%153] %138 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %154 = shli %65#0, %95#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %155 = trunci %154 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %156 = shli %65#1, %92#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %157 = trunci %156 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %158 = addi %155, %157 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %159 = shli %65#2, %89#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %161 = shli %65#3, %86#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %163 = addi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %164 = addi %158, %163 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %165 = addi %164, %22 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%165] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %166 = subi %dataResult_13, %31#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %167 = muli %166, %35#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %168 = shrsi %167, %83#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %169 = shli %71#0, %95#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %170 = trunci %169 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %171 = shli %71#1, %92#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %173 = addi %170, %172 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %174 = shli %71#2, %89#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %175 = trunci %174 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %176 = shli %71#3, %86#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %178 = addi %175, %177 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %179 = addi %173, %178 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %180 = buffer %23, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i10>
    %181 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i10>
    %182 = buffer %181, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i10>
    %183 = addi %182, %180 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%183] %168 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %184 = addi %26, %27 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %185:6 = fork [6] %184 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %186 = extui %185#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %187 = extui %185#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %188 = extui %185#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %189 = extui %185#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %190 = extui %185#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %191 = buffer %185#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i6>
    %192 = buffer %191, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i6>
    %193 = extui %192 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %194 = shli %42#4, %95#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %195 = trunci %194 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %196 = shli %42#5, %92#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %197 = trunci %196 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %198 = addi %195, %197 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %199 = shli %42#6, %89#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %200 = trunci %199 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %201 = shli %42#7, %86#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %202 = trunci %201 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %203 = addi %200, %202 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %204 = addi %198, %203 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %205 = addi %204, %186 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%205] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %206 = subi %dataResult_17, %31#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %207 = muli %206, %35#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %208 = shrsi %207, %83#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %209 = shli %48#4, %95#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %210 = trunci %209 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %211 = shli %48#5, %92#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %212 = trunci %211 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %213 = addi %210, %212 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %214 = shli %48#6, %89#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %215 = trunci %214 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %216 = shli %48#7, %86#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %217 = trunci %216 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %218 = addi %215, %217 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %219 = addi %213, %218 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %220 = buffer %187, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %221 = buffer %220, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %222 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i10>
    %223 = buffer %222, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %224 = addi %223, %221 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_18, %dataResult_19 = store[%224] %208 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %225 = shli %53#4, %95#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %226 = trunci %225 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %227 = shli %53#5, %92#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %228 = trunci %227 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %229 = addi %226, %228 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %230 = shli %53#6, %89#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %231 = trunci %230 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %232 = shli %53#7, %86#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %233 = trunci %232 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %234 = addi %231, %233 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %235 = addi %229, %234 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %236 = addi %235, %188 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%236] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %237 = subi %dataResult_21, %31#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %238 = muli %237, %35#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %239 = shrsi %238, %83#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %240 = shli %59#4, %95#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %241 = trunci %240 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %242 = shli %59#5, %92#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %243 = trunci %242 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %244 = addi %241, %243 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %245 = shli %59#6, %89#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %246 = trunci %245 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %247 = shli %59#7, %86#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %248 = trunci %247 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %249 = addi %246, %248 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %250 = addi %244, %249 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %251 = addi %250, %189 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %252 = buffer %251, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %addressResult_22, %dataResult_23 = store[%252] %239 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %253 = shli %65#4, %95#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %254 = trunci %253 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %255 = shli %65#5, %92#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %256 = trunci %255 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %257 = addi %254, %256 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %258 = shli %65#6, %89#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %259 = trunci %258 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %260 = shli %65#7, %86#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %261 = trunci %260 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %262 = addi %259, %261 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %263 = addi %257, %262 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %264 = addi %263, %190 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%264] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %265 = subi %dataResult_25, %31#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %266 = muli %265, %35#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %267 = shrsi %266, %83#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %268 = shli %71#4, %95#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %269 = buffer %268, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i64>
    %270 = trunci %269 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %271 = shli %71#5, %92#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %272 = trunci %271 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %273 = buffer %270, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i10>
    %274 = buffer %272, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %275 = addi %273, %274 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %276 = shli %71#6, %89#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %277 = trunci %276 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %278 = shli %71#7, %86#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %279 = buffer %278, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i64>
    %280 = trunci %279 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %281 = buffer %277, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %282 = addi %281, %280 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %283 = buffer %275, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %284 = addi %283, %282 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %286 = buffer %285, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %287 = addi %286, %193 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %addressResult_26, %dataResult_27 = store[%287] %267 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %288 = addi %24, %25 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %289:2 = fork [2] %288 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %290 = trunci %289#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %291 = constant %78 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %292 = cmpi ult, %289#1, %291 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %293:11 = fork [11] %292 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %293#0, %290 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %294 = buffer %293#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %294, %31#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %295 = buffer %293#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %295, %35#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %296 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %297 = buffer %296, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %298 = buffer %293#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %298, %297 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %293#10, %40#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %293#9, %46#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %299 = buffer %51#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %300 = buffer %293#8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %300, %299 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %293#7, %57#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %293#6, %63#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %293#5, %69#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %301 = buffer %74#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <>
    %302 = buffer %293#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %302, %301 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %303 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %304 = constant %303 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %305 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %306 = constant %305 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %307 = addi %falseResult_33, %306 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %308:2 = fork [2] %307 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %309 = cmpi ne, %308#1, %304 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %310:4 = fork [4] %309 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %310#3, %308#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %310#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %310#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %310#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %311:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

