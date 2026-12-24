module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%133, %addressResult_23, %dataResult_24) %178#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %178#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %178#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = buffer %trueResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i5>
    %5 = mux %index [%2, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %7 = buffer %trueResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <>
    %result, %index = control_merge [%0#2, %8]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %12 = mux %19#3 [%11, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %13:2 = fork [2] %12 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %14 = buffer %trueResult_27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i5>
    %15 = mux %19#2 [%6#2, %14] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = mux %19#0 [%6#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %17 = mux %19#1 [%6#1, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = buffer %trueResult_33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <>
    %result_3, %index_4 = control_merge [%9#1, %18]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %19:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %20:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %21 = constant %20#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %23 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %24 = extui %22#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %25 = mux %51#5 [%24, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i5>
    %27:3 = fork [3] %26 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %28 = extui %27#0 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %29 = extui %27#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %30 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %31 = buffer %51#6, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i1>
    %32 = mux %31 [%23, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i5>
    %34 = mux %51#2 [%15, %33] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %35 = mux %51#0 [%16, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %36:2 = fork [2] %35 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %37 = extui %36#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %38:4 = fork [4] %37 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %39 = mux %51#1 [%17, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %40 = buffer %trueResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i5>
    %41 = mux %51#4 [%13#1, %40] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = buffer %trueResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i5>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i5>
    %44 = mux %51#3 [%13#0, %43] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %46 = buffer %45#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i5>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %48 = extui %47 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %49 = buffer %trueResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <>
    %result_5, %index_6 = control_merge [%20#1, %50]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %51:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %66 = shli %38#0, %65#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %67 = trunci %66 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %68 = shli %38#1, %62#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %69 = trunci %68 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %70 = addi %67, %69 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %71 = shli %38#2, %59#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %72 = trunci %71 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %73 = shli %38#3, %56#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %74 = trunci %73 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %75 = addi %72, %74 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %76 = addi %70, %75 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %77 = addi %76, %28 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%77] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %78 = extui %27#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %79:4 = fork [4] %78 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %80 = shli %79#3, %65#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %81 = trunci %80 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %82 = shli %79#2, %62#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %83 = trunci %82 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %84 = addi %81, %83 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %85 = shli %79#1, %59#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %86 = trunci %85 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %87 = shli %79#0, %56#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %88 = trunci %87 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %89 = addi %86, %88 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %90 = addi %84, %89 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i10>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i10>
    %93 = addi %92, %48 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%93] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %94 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %96 = buffer %dataResult_8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %97 = muli %95, %96 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %98 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %99 = buffer %98, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %101 = addi %100, %97 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %102 = addi %29, %30 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %103:2 = fork [2] %102 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %104 = trunci %103#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %105 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %106 = buffer %103#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i6>
    %107 = cmpi ult, %106, %105 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %108:8 = fork [8] %107 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %109 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i5>
    %110 = buffer %108#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %trueResult, %falseResult = cond_br %110, %109 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %111 = buffer %108#6, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %111, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %112 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %108#3, %112 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %113 = buffer %36#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i5>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %115 = buffer %108#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %115, %114 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %116 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i5>
    %118 = buffer %108#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %119, %117 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %120 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %108#5, %120 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %trueResult_19, %falseResult_20 = cond_br %108#4, %45#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %trueResult_21, %falseResult_22 = cond_br %108#7, %result_5 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %121 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i5>
    %122:2 = fork [2] %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %123 = extui %122#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %124:4 = fork [4] %123 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %125:2 = fork [2] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %126 = buffer %125#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i5>
    %127 = extui %126 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %128 = extui %125#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %129 = constant %135 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %130 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <>
    %132:2 = fork [2] %131 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %133 = constant %132#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %134 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %135 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %136 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %137 = constant %136 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %138 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %139 = constant %138 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %140 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %141 = constant %140 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %142 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %143 = constant %142 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %144 = shli %124#0, %143 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %145 = trunci %144 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %146 = shli %124#1, %141 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %147 = trunci %146 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %148 = addi %145, %147 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %149 = shli %124#2, %139 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %150 = trunci %149 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %151 = shli %124#3, %137 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %152 = trunci %151 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %153 = addi %150, %152 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %154 = addi %148, %153 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %155 = addi %154, %127 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %156 = buffer %falseResult_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %157 = buffer %155, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i10>
    %addressResult_23, %dataResult_24 = store[%157] %156 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %158 = addi %128, %129 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %159:2 = fork [2] %158 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %160 = buffer %159#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i6>
    %161 = trunci %160 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %162 = constant %134 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %163 = buffer %159#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i6>
    %164 = cmpi ult, %163, %162 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %165:5 = fork [5] %164 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %165#0, %161 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %165#3, %121 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %166 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i5>
    %167 = buffer %165#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %167, %166 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %165#2, %122#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %165#4, %132#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %168 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %169 = constant %171 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %170 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %171 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %172 = addi %168, %169 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %173:2 = fork [2] %172 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %174 = trunci %173#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %175 = constant %170 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %176 = cmpi ult, %173#1, %175 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %177:2 = fork [2] %176 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %177#0, %174 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %trueResult_37, %falseResult_38 = cond_br %177#1, %falseResult_34 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %178:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

