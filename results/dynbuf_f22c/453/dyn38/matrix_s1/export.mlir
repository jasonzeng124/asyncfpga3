module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%278, %addressResult_27, %dataResult_28) %348#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %348#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %348#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = mux %index [%2, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer170"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer171"} : <i32>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = buffer %trueResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer184"} : <>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer185"} : <>
    %result, %index = control_merge [%0#2, %8]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %12 = buffer %6#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer172"} : <i32>
    %13 = buffer %9#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer173"} : <>
    %14 = buffer %trueResult_29, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer168"} : <i32>
    %15 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer174"} : <i32>
    %16 = mux %28#2 [%15, %14] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer115"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer116"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %20 = buffer %trueResult_31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer169"} : <i32>
    %21 = mux %28#3 [%12, %20] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = buffer %28#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer125"} : <i1>
    %23 = buffer %6#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer175"} : <i32>
    %24 = mux %22 [%23, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = buffer %6#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer176"} : <i32>
    %26 = mux %28#1 [%25, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%13, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %27 = buffer %index_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer124"} : <i1>
    %28:4 = fork [4] %27 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %29 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer122"} : <>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer123"} : <>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %32 = constant %31#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer126"} : <i1>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer127"} : <i1>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %36 = buffer %35#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer129"} : <i1>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer130"} : <i1>
    %38 = extui %37 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %39 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer128"} : <i1>
    %40 = extui %39 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %41 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer119"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer120"} : <i32>
    %43 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer121"} : <i32>
    %44 = buffer %19#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer117"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer118"} : <i32>
    %46 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i5>
    %47 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer110"} : <i5>
    %48 = mux %88#2 [%46, %47] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i5>
    %50:4 = fork [4] %49 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %51 = buffer %50#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i5>
    %52 = extui %51 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %53 = extui %50#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %54 = constant %90 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %55 = buffer %50#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i5>
    %56 = extui %55 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %57 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %58 = buffer %88#4, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i1>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %60 = mux %59 [%38, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %61 = buffer %88#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %62 = buffer %trueResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer111"} : <i32>
    %63 = buffer %21, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer131"} : <i32>
    %64 = mux %61 [%63, %62] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = buffer %88#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %66 = mux %65 [%42, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %70 = extui %69#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %71:8 = fork [8] %70 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %72 = buffer %trueResult_19, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer112"} : <i32>
    %73 = mux %88#1 [%43, %72] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = mux %88#6 [%19#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %75 = buffer %88#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %76 = buffer %trueResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer113"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer114"} : <i32>
    %78 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer132"} : <i32>
    %79 = mux %75 [%78, %77] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %81:3 = fork [3] %80 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %82 = buffer %81#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %83 = trunci %82 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %84 = trunci %81#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %85 = buffer %31#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer133"} : <>
    %result_5, %index_6 = control_merge [%85, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %86 = buffer %index_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i1>
    %87 = buffer %86, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %88:7 = fork [7] %87 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %89 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %90 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %92 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %93 = constant %92 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %94:4 = fork [4] %93 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %95 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %96 = constant %95 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %97 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i64>
    %98:4 = fork [4] %97 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %99 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %100 = constant %99 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %101:4 = fork [4] %100 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %102 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %103 = constant %102 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %104:4 = fork [4] %103 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %105 = buffer %104#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i64>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i64>
    %107 = shli %71#0, %106 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i64>
    %109 = trunci %108 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %110 = buffer %71#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %111 = buffer %101#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i64>
    %112 = shli %110, %111 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %113 = trunci %112 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %114 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i10>
    %115 = buffer %113, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i10>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i10>
    %117 = addi %114, %116 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %118 = shli %71#2, %98#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %119 = buffer %118, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i64>
    %120 = trunci %119 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %121 = buffer %71#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %123 = buffer %94#3, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i64>
    %124 = shli %122, %123 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %125 = trunci %124 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %126 = addi %120, %125 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %127 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i10>
    %128 = addi %127, %126 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %129 = buffer %52, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i10>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i10>
    %131 = addi %128, %130 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i10>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i10>
    %addressResult, %dataResult = load[%133] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %134 = buffer %50#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i5>
    %135 = extui %134 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %136:4 = fork [4] %135 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %137 = buffer %104#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i64>
    %138 = buffer %136#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i64>
    %139 = shli %138, %137 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %140 = buffer %139, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i64>
    %141 = trunci %140 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %142 = buffer %136#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i64>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i64>
    %144 = shli %143, %101#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i64>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i64>
    %147 = trunci %146 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i10>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i10>
    %150 = addi %141, %149 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %151 = buffer %136#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i64>
    %152 = shli %151, %98#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %153 = trunci %152 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %154 = buffer %94#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i64>
    %155 = buffer %136#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i64>
    %156 = shli %155, %154 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %157 = trunci %156 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %158 = addi %153, %157 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %159 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i10>
    %160 = buffer %158, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i10>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <i10>
    %162 = addi %159, %161 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %163 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i10>
    %164 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer73"} : <i10>
    %165 = addi %164, %163 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%165] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %166 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i32>
    %167 = buffer %dataResult_8, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer74"} : <i32>
    %168 = muli %166, %167 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %169 = buffer %60, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %170 = addi %169, %168 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %171 = buffer %56, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i6>
    %172 = addi %171, %57 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %173:2 = fork [2] %172 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %174 = extui %173#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %175 = buffer %71#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %177 = buffer %104#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i64>
    %178 = shli %176, %177 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %179 = trunci %178 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %180 = buffer %71#5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %181 = buffer %101#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i64>
    %182 = shli %180, %181 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %183 = trunci %182 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %184 = addi %179, %183 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %185 = shli %71#6, %98#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %186 = buffer %185, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer77"} : <i64>
    %187 = trunci %186 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %188 = shli %71#7, %94#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer78"} : <i64>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer79"} : <i64>
    %191 = trunci %190 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %192 = addi %187, %191 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i10>
    %194 = addi %184, %193 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %195 = buffer %174, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer76"} : <i10>
    %196 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i10>
    %197 = addi %196, %195 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%197] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %198 = buffer %173#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer75"} : <i6>
    %199 = extui %198 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i64>
    %201:4 = fork [4] %200 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %202 = buffer %104#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i64>
    %203 = shli %201#3, %202 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %204 = buffer %203, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer88"} : <i64>
    %205 = trunci %204 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %206 = buffer %201#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer87"} : <i64>
    %207 = shli %206, %101#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer89"} : <i64>
    %209 = trunci %208 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %210 = addi %205, %209 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %211 = buffer %98#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i64>
    %212 = buffer %201#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <i64>
    %213 = shli %212, %211 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer90"} : <i64>
    %215 = trunci %214 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %216 = buffer %201#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i64>
    %217 = shli %216, %94#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %218 = buffer %217, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer91"} : <i64>
    %219 = trunci %218 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %220 = addi %215, %219 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %221 = buffer %220, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer92"} : <i10>
    %222 = addi %210, %221 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %223 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i10>
    %224 = buffer %222, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer93"} : <i10>
    %225 = addi %224, %223 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%225] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %226 = buffer %dataResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer82"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer83"} : <i32>
    %228 = buffer %dataResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer94"} : <i32>
    %229 = muli %227, %228 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %230 = buffer %229, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer95"} : <i32>
    %231 = addi %170, %230 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %232 = buffer %53, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i6>
    %233 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i6>
    %234 = addi %232, %233 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %235:2 = fork [2] %234 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %236 = trunci %235#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %237 = constant %89 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %238 = buffer %235#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer98"} : <i6>
    %239 = cmpi ult, %238, %237 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %240 = buffer %239, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer100"} : <i1>
    %241 = buffer %240, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer101"} : <i1>
    %242:8 = fork [8] %241 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %243 = buffer %236, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer99"} : <i5>
    %trueResult, %falseResult = cond_br %242#0, %243 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %244 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer96"} : <i32>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer97"} : <i32>
    %246 = buffer %242#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer104"} : <i1>
    %247 = buffer %246, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer105"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %247, %245 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %248 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %250 = buffer %242#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer106"} : <i1>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer107"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %251, %249 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %252 = buffer %69#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %254 = buffer %242#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer102"} : <i1>
    %255 = buffer %254, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer103"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %255, %253 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %256 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %257 = buffer %256, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %242#2, %257 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %258 = buffer %74, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %259 = buffer %258, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %260 = buffer %242#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer108"} : <i1>
    %trueResult_21, %falseResult_22 = cond_br %260, %259 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %261 = buffer %242#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer109"} : <i1>
    %trueResult_23, %falseResult_24 = cond_br %261, %81#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %262 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <>
    %263 = buffer %262, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <>
    %trueResult_25, %falseResult_26 = cond_br %242#6, %263 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %264 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer134"} : <i32>
    %265 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer135"} : <i32>
    %266 = buffer %265, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer136"} : <i32>
    %267 = buffer %falseResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer140"} : <i32>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer141"} : <i32>
    %269:2 = fork [2] %268 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %270 = extui %269#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %271:4 = fork [4] %270 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %272 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer137"} : <i32>
    %273 = buffer %272, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer144"} : <i32>
    %274 = buffer %273, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer145"} : <i32>
    %275:2 = fork [2] %274 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %276 = trunci %275#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %277:2 = fork [2] %falseResult_26 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %278 = constant %277#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %279 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %280 = constant %279 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %281 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %282 = constant %281 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %283 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %284 = constant %283 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %285 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %286 = constant %285 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %287 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %288 = constant %287 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %289 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %290 = constant %289 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %291 = buffer %271#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer142"} : <i64>
    %292 = shli %291, %290 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %293 = trunci %292 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %294 = buffer %288, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer151"} : <i64>
    %295 = shli %271#1, %294 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %296 = trunci %295 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %297 = buffer %293, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer152"} : <i10>
    %298 = addi %297, %296 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %299 = shli %271#2, %286 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %300 = trunci %299 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %301 = buffer %271#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer143"} : <i64>
    %302 = shli %301, %284 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %303 = trunci %302 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %304 = buffer %300, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer154"} : <i10>
    %305 = addi %304, %303 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %306 = buffer %298, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer153"} : <i10>
    %307 = buffer %305, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer155"} : <i10>
    %308 = buffer %307, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer156"} : <i10>
    %309 = addi %306, %308 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %310 = buffer %276, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer147"} : <i10>
    %311 = buffer %310, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer148"} : <i10>
    %312 = addi %309, %311 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %313 = buffer %312, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer157"} : <i10>
    %addressResult_27, %dataResult_28 = store[%313] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %314 = buffer %275#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer146"} : <i32>
    %315 = addi %314, %282 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %316 = buffer %315, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer158"} : <i32>
    %317 = buffer %316, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer159"} : <i32>
    %318:2 = fork [2] %317 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %319 = cmpi ne, %318#1, %280 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %320 = buffer %319, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer161"} : <i1>
    %321 = buffer %320, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer162"} : <i1>
    %322:5 = fork [5] %321 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %323 = buffer %318#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer160"} : <i32>
    %trueResult_29, %falseResult_30 = cond_br %322#4, %323 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %324 = buffer %264, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer138"} : <i32>
    %325 = buffer %324, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer139"} : <i32>
    %326 = buffer %322#3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer167"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %326, %325 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %327 = buffer %322#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer163"} : <i1>
    %328 = buffer %327, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer164"} : <i1>
    %trueResult_33, %falseResult_34 = cond_br %328, %266 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %329 = buffer %322#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer165"} : <i1>
    %330 = buffer %329, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer166"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %330, %269#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %331 = buffer %277#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer149"} : <>
    %332 = buffer %331, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer150"} : <>
    %trueResult_37, %falseResult_38 = cond_br %322#2, %332 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %333 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %334 = constant %333 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %335 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %336 = constant %335 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %337 = buffer %falseResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer177"} : <i32>
    %338 = addi %337, %336 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %339 = buffer %338, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer179"} : <i32>
    %340:2 = fork [2] %339 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %341 = cmpi ne, %340#1, %334 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %342:2 = fork [2] %341 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %343 = buffer %340#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer180"} : <i32>
    %344 = buffer %343, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer181"} : <i32>
    %345 = buffer %342#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer182"} : <i1>
    %346 = buffer %345, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer183"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %346, %344 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %347 = buffer %falseResult_38, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer178"} : <>
    %trueResult_41, %falseResult_42 = cond_br %342#0, %347 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %348:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

