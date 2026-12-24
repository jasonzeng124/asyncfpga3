module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%148, %addressResult_27, %dataResult_28) %186#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %186#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %186#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = mux %index [%2, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %8 = extui %7 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %9 = mux %15#2 [%8, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %12 = mux %15#3 [%5#2, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %15#0 [%5#0, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = mux %15#1 [%5#1, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%6#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %15:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %16:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %18:2 = fork [2] %17 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %19 = extui %18#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %20 = extui %18#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %21 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %22 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %23 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %24 = mux %48#2 [%20, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i5>
    %26:4 = fork [4] %25 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %27 = extui %26#0 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %28 = buffer %26#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %29 = extui %28 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %30 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %31 = extui %26#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %32 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %33 = buffer %48#4, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %34 = mux %33 [%19, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %48#5 [%21, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %48#0 [%22, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %39 = extui %38#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %40:8 = fork [8] %39 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %41 = mux %48#1 [%23, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %48#6 [%11#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %48#3 [%11#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %45:3 = fork [3] %44 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %46 = trunci %45#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %47 = trunci %45#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%16#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %48:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %54:4 = fork [4] %53 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %56 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %57:4 = fork [4] %56 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %60:4 = fork [4] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %63:4 = fork [4] %62 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %64 = shli %40#0, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %65 = trunci %64 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %66 = shli %40#1, %60#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %67 = trunci %66 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %68 = addi %65, %67 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %69 = shli %40#2, %57#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %70 = trunci %69 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %71 = shli %40#3, %54#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %72 = trunci %71 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %73 = addi %70, %72 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %74 = addi %68, %73 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %75 = addi %74, %27 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%75] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %76 = extui %26#3 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %77:4 = fork [4] %76 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %78 = shli %77#3, %63#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %79 = trunci %78 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %80 = shli %77#2, %60#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %81 = trunci %80 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %82 = addi %79, %81 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %83 = shli %77#1, %57#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %84 = trunci %83 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %85 = shli %77#0, %54#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %86 = trunci %85 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %87 = addi %84, %86 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %88 = addi %82, %87 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %89 = addi %88, %46 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%89] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %90 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %91 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %92 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %93 = buffer %92, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %94 = addi %93, %90 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %95 = addi %31, %32 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %97 = extui %96#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %98 = shli %40#4, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %99 = trunci %98 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %100 = shli %40#5, %60#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %101 = trunci %100 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %102 = addi %99, %101 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %103 = shli %40#6, %57#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %104 = trunci %103 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %105 = shli %40#7, %54#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %106 = trunci %105 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %108 = addi %102, %107 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %109 = addi %108, %97 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%109] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %110 = extui %96#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %111:4 = fork [4] %110 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %112 = shli %111#3, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %113 = trunci %112 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %114 = shli %111#2, %60#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %115 = trunci %114 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %116 = addi %113, %115 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %117 = shli %111#1, %57#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %118 = trunci %117 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %119 = shli %111#0, %54#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %120 = trunci %119 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %121 = addi %118, %120 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %122 = addi %116, %121 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %123 = addi %122, %47 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%123] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %124 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %125 = addi %94, %124 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %126 = addi %29, %30 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %127:2 = fork [2] %126 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %128 = trunci %127#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %129 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %130 = cmpi ult, %127#1, %129 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %131:8 = fork [8] %130 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %131#0, %128 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %132 = buffer %131#3, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %132, %125 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %133 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %131#4, %134 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %135 = buffer %38#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_17, %falseResult_18 = cond_br %131#1, %135 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %136 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %131#2, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %138 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %131#5, %139 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %140 = buffer %45#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_23, %falseResult_24 = cond_br %131#7, %140 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %141 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_25, %falseResult_26 = cond_br %131#6, %141 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %142:2 = fork [2] %falseResult_20 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %143 = extui %142#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %144:4 = fork [4] %143 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %145:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %146 = trunci %145#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %147:2 = fork [2] %falseResult_26 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %148 = constant %147#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %149 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %150 = constant %149 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %151 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %152 = constant %151 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %153 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %154 = constant %153 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %155 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %156 = constant %155 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %157 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %158 = constant %157 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %159 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %160 = constant %159 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %161 = shli %144#0, %160 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %162 = trunci %161 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %163 = shli %144#1, %158 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %164 = trunci %163 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %165 = addi %162, %164 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %166 = shli %144#2, %156 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %167 = trunci %166 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %168 = shli %144#3, %154 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %169 = trunci %168 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %170 = addi %167, %169 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %171 = addi %165, %170 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %172 = addi %171, %146 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %173 = buffer %172, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i10>
    %addressResult_27, %dataResult_28 = store[%173] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %174 = addi %145#1, %152 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %175:2 = fork [2] %174 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %176 = cmpi ne, %175#1, %150 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %177:5 = fork [5] %176 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %177#4, %175#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %177#3, %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %177#0, %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %177#1, %142#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %trueResult_37, %falseResult_38 = cond_br %177#2, %147#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %178 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %179 = constant %178 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %180 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %181 = constant %180 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %182 = addi %falseResult_32, %181 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %183:2 = fork [2] %182 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %184 = cmpi ne, %183#1, %179 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %185:2 = fork [2] %184 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %185#1, %183#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %185#0, %falseResult_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %186:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

