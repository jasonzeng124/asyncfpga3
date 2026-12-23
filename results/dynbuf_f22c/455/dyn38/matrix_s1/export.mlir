module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%179, %addressResult_27, %dataResult_28) %236#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %236#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %236#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = buffer %trueResult_39, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i32>
    %4 = mux %index [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %8 = buffer %trueResult_41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <>
    %result, %index = control_merge [%0#2, %9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %12 = extui %11 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %13 = buffer %12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <i32>
    %14 = mux %20#2 [%13, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %15:2 = fork [2] %14 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %20#3 [%7#2, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %20#0 [%7#0, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %20#1 [%7#1, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%10#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %19 = buffer %index_4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %20:4 = fork [4] %19 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %21 = buffer %result_3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %23 = constant %22#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %26 = extui %24#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %27 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i32>
    %28 = buffer %15#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i32>
    %29 = mux %60#2 [%26, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %30:4 = fork [4] %29 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %31 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i5>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i5>
    %33 = extui %32 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %34 = extui %30#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %35 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %36 = extui %30#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %37 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %38 = buffer %60#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i1>
    %39 = buffer %38, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %40 = buffer %25, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %41 = mux %39 [%40, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %60#5 [%27, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = buffer %trueResult_17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %44 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %45 = mux %60#0 [%44, %43] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %49 = extui %48#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %50:8 = fork [8] %49 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %51 = buffer %18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %52 = mux %60#1 [%51, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = mux %60#6 [%15#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %trueResult_23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %55 = mux %60#3 [%28, %54] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %58 = trunci %57#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %59 = trunci %57#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%22#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %66:4 = fork [4] %65 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %69:4 = fork [4] %68 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %72:4 = fork [4] %71 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %75:4 = fork [4] %74 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %76 = shli %50#0, %75#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %78 = shli %50#1, %72#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %79 = trunci %78 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %80 = addi %77, %79 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %81 = shli %50#2, %69#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %82 = trunci %81 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %83 = shli %50#3, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %84 = trunci %83 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %85 = addi %82, %84 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %86 = addi %80, %85 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %87 = addi %86, %33 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %88 = buffer %87, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i10>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i10>
    %addressResult, %dataResult = load[%89] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %90 = buffer %30#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i5>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i5>
    %92 = extui %91 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %93:4 = fork [4] %92 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %94 = shli %93#3, %75#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %95 = trunci %94 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %96 = shli %93#2, %72#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %97 = trunci %96 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %98 = addi %95, %97 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %99 = shli %93#1, %69#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %100 = trunci %99 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %101 = shli %93#0, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %102 = trunci %101 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %103 = addi %100, %102 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %104 = addi %98, %103 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %105 = addi %104, %58 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%105] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %106 = buffer %dataResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %108 = muli %dataResult, %107 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %109 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %110 = addi %109, %108 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %111 = addi %36, %37 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %112 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i6>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i6>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %115 = buffer %114#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i6>
    %116 = extui %115 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %117 = shli %50#4, %75#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %118 = trunci %117 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %119 = shli %50#5, %72#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %120 = trunci %119 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %121 = addi %118, %120 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %122 = shli %50#6, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %123 = trunci %122 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %124 = shli %50#7, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %125 = trunci %124 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %127 = addi %121, %126 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %128 = addi %127, %116 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i10>
    %addressResult_9, %dataResult_10 = load[%129] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %130 = extui %114#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %131:4 = fork [4] %130 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %132 = shli %131#3, %75#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %133 = trunci %132 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %134 = shli %131#2, %72#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %135 = trunci %134 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %136 = addi %133, %135 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %137 = shli %131#1, %69#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %138 = trunci %137 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %139 = shli %131#0, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %140 = trunci %139 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %141 = addi %138, %140 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %142 = addi %136, %141 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %143 = addi %142, %59 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i10>
    %addressResult_11, %dataResult_12 = load[%144] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %145 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %146 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %148 = buffer %145, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %149 = buffer %148, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %150 = addi %147, %149 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %151 = addi %34, %35 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %152:2 = fork [2] %151 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %153 = trunci %152#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %154 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %155 = buffer %152#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i6>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i6>
    %157 = cmpi ult, %156, %154 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %158:8 = fork [8] %157 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %159 = buffer %153, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i5>
    %160 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i5>
    %trueResult, %falseResult = cond_br %158#0, %160 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %161 = buffer %158#3, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %161, %150 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %162 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %158#4, %163 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %158#1, %48#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %164 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %158#2, %165 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %166 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %158#5, %167 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %158#7, %57#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %168 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %170 = buffer %158#6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %170, %169 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %171 = buffer %falseResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i32>
    %173:2 = fork [2] %172 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %174 = extui %173#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %175:4 = fork [4] %174 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %176:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %177 = trunci %176#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %178:2 = fork [2] %falseResult_26 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %179 = constant %178#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %180 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %181 = constant %180 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %182 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %183 = constant %182 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %184 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %185 = constant %184 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %186 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %187 = constant %186 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %188 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %189 = constant %188 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %190 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %191 = constant %190 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %192 = shli %175#0, %191 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %193 = trunci %192 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %194 = shli %175#1, %189 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %195 = trunci %194 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %196 = addi %193, %195 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %197 = shli %175#2, %187 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %198 = trunci %197 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %199 = shli %175#3, %185 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %200 = trunci %199 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %201 = addi %198, %200 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %202 = addi %196, %201 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %203 = buffer %177, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i10>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i10>
    %205 = addi %202, %204 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i10>
    %207 = buffer %206, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i10>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i10>
    %addressResult_27, %dataResult_28 = store[%208] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %209 = addi %176#1, %183 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %210:2 = fork [2] %209 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %211 = buffer %210#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i32>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i32>
    %213 = cmpi ne, %212, %181 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i1>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i1>
    %216:5 = fork [5] %215 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %217 = buffer %210#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i32>
    %218 = buffer %217, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i32>
    %trueResult_29, %falseResult_30 = cond_br %216#4, %218 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %219 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %216#3, %220 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %221 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %trueResult_33, %falseResult_34 = cond_br %216#0, %222 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %216#1, %173#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %223 = buffer %178#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <>
    %224 = buffer %223, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <>
    %225 = buffer %216#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer65"} : <i1>
    %trueResult_37, %falseResult_38 = cond_br %225, %224 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %226 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %227 = constant %226 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %228 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %229 = constant %228 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %230 = addi %falseResult_32, %229 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer69"} : <i32>
    %232:2 = fork [2] %231 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %233 = cmpi ne, %232#1, %227 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %234 = buffer %233, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer70"} : <i1>
    %235:2 = fork [2] %234 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %235#1, %232#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %235#0, %falseResult_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %236:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

