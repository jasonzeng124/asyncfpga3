module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%176, %addressResult_27, %dataResult_28) %222#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %222#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %222#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = mux %index [%2, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4:3 = fork [3] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %5:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %6 = constant %5#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %7 = buffer %6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %8 = extui %7 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %9 = mux %14#2 [%8, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %11 = mux %14#3 [%4#2, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = mux %14#0 [%4#0, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %14#1 [%4#1, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%5#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %14:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %15:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %17:2 = fork [2] %16 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %18 = extui %17#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %19 = extui %17#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %20 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i5>
    %21 = mux %57#2 [%19, %20] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %22 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i5>
    %23:4 = fork [4] %22 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %24 = extui %23#0 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %25 = extui %23#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %26 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %27 = extui %23#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %28 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %29 = buffer %57#4, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i1>
    %30 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %31 = buffer %18, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %32 = mux %29 [%31, %30] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %57#5 [%11, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %trueResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i32>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %36 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %37 = mux %57#0 [%36, %35] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %40 = buffer %39#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %41 = extui %40 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %42:8 = fork [8] %41 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %43 = buffer %trueResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %44 = mux %57#1 [%13, %43] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %trueResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i32>
    %46 = mux %57#6 [%10#1, %45] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %trueResult_23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %49 = mux %57#3 [%10#0, %48] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %50:3 = fork [3] %49 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %51 = buffer %50#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %53 = trunci %52 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %54 = buffer %50#1, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %55 = trunci %54 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%15#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %56 = buffer %index_6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i1>
    %57:7 = fork [7] %56 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %63:4 = fork [4] %62 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %66:4 = fork [4] %65 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %69:4 = fork [4] %68 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %72:4 = fork [4] %71 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %73 = shli %42#0, %72#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %75 = trunci %74 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %76 = shli %42#1, %69#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i10>
    %79 = addi %75, %78 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %80 = shli %42#2, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %81 = trunci %80 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %82 = shli %42#3, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %83 = trunci %82 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %84 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i10>
    %85 = buffer %83, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i10>
    %86 = addi %84, %85 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %87 = addi %79, %86 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %88 = buffer %24, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i10>
    %89 = buffer %88, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i10>
    %90 = addi %87, %89 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%90] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %91 = extui %23#3 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %92 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i64>
    %93:4 = fork [4] %92 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %94 = shli %93#3, %72#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %95 = trunci %94 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %96 = shli %93#2, %69#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %97 = trunci %96 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %98 = addi %95, %97 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %99 = shli %93#1, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %100 = trunci %99 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %101 = shli %93#0, %63#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %102 = trunci %101 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %103 = addi %100, %102 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %104 = addi %98, %103 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %105 = addi %104, %53 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%105] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %106 = buffer %dataResult_8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %108 = muli %dataResult, %107 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %109 = addi %32, %108 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %110 = addi %27, %28 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %112 = extui %111#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %113 = shli %42#4, %72#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %114 = trunci %113 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %115 = shli %42#5, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %116 = trunci %115 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %118 = shli %42#6, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %119 = trunci %118 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %120 = shli %42#7, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %121 = trunci %120 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %123 = addi %117, %122 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %124 = buffer %112, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i10>
    %125 = addi %123, %124 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i10>
    %addressResult_9, %dataResult_10 = load[%126] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %127 = extui %111#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %130:4 = fork [4] %129 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %131 = shli %130#3, %72#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %132 = trunci %131 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %133 = shli %130#2, %69#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %134 = trunci %133 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %135 = addi %132, %134 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %136 = shli %130#1, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %137 = trunci %136 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %138 = shli %130#0, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %139 = trunci %138 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %140 = addi %137, %139 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %141 = addi %135, %140 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %142 = addi %141, %55 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i10>
    %addressResult_11, %dataResult_12 = load[%143] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %144 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %146 = addi %109, %145 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %147 = addi %25, %26 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %148:2 = fork [2] %147 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %149 = trunci %148#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %150 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %151 = buffer %148#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i6>
    %152 = cmpi ult, %151, %150 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %153:8 = fork [8] %152 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %153#0, %149 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %154 = buffer %146, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %156 = buffer %153#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %157 = buffer %156, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %157, %155 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %158 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %160 = buffer %153#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %160, %159 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %153#1, %39#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %161 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %153#2, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %162 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %153#5, %162 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %153#7, %50#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %163 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <>
    %165 = buffer %153#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %165, %164 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %166 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i32>
    %167 = buffer %falseResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %168:2 = fork [2] %167 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %169 = extui %168#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %170:4 = fork [4] %169 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %171 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %172 = buffer %171, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %173:2 = fork [2] %172 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %174 = trunci %173#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %175:2 = fork [2] %falseResult_26 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %176 = constant %175#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %177 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %178 = constant %177 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %179 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %180 = constant %179 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %181 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %182 = constant %181 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %183 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %184 = constant %183 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %185 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %186 = constant %185 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %187 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %188 = constant %187 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %189 = shli %170#0, %188 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %190 = trunci %189 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %191 = shli %170#1, %186 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %192 = trunci %191 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %193 = addi %190, %192 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %194 = shli %170#2, %184 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %195 = trunci %194 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %196 = shli %170#3, %182 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %197 = trunci %196 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %198 = addi %195, %197 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %199 = addi %193, %198 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i10>
    %201 = addi %200, %174 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i10>
    %203 = buffer %202, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i10>
    %addressResult_27, %dataResult_28 = store[%203] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %204 = addi %173#1, %180 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %205:2 = fork [2] %204 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %206 = cmpi ne, %205#1, %178 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %207:5 = fork [5] %206 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %207#4, %205#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %207#3, %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %207#0, %166 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %208 = buffer %168#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %207#1, %208 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %trueResult_37, %falseResult_38 = cond_br %207#2, %175#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %209 = buffer %falseResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <>
    %211 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %212 = constant %211 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %213 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %214 = constant %213 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %215 = addi %falseResult_32, %214 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i32>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i32>
    %218:2 = fork [2] %217 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %219 = cmpi ne, %218#1, %212 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %220:2 = fork [2] %219 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %221 = buffer %218#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i32>
    %trueResult_39, %falseResult_40 = cond_br %220#1, %221 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %220#0, %210 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %222:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

