module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 5.000000e-01 : f64, "2" = 1.000000e+00 : f64, "3" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%160, %addressResult_27, %dataResult_28) %203#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %203#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %203#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = mux %index [%2, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %8 = extui %7 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %9 = mux %19#2 [%8, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %12 = buffer %trueResult_31, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i32>
    %13 = mux %19#3 [%5#2, %12] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %trueResult_33, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %15 = mux %19#0 [%5#0, %14] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = buffer %trueResult_35, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %17 = mux %19#1 [%5#1, %16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = buffer %trueResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <>
    %result_3, %index_4 = control_merge [%6#1, %18]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %19:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %20:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %21 = constant %20#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %23 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %24 = extui %22#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %25 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %26 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %27 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %28 = mux %54#2 [%24, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %30:4 = fork [4] %29 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %31 = extui %30#0 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %32 = extui %30#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %33 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %34 = extui %30#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %35 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %36 = buffer %54#4, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i1>
    %37 = mux %36 [%23, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %54#5 [%25, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %trueResult_17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %40 = mux %54#0 [%26, %39] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %44 = extui %43#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %45:8 = fork [8] %44 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %46 = mux %54#1 [%27, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %11#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %48 = mux %54#6 [%47, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = mux %54#3 [%11#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %51:3 = fork [3] %50 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %52 = trunci %51#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %53 = trunci %51#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%20#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %54:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %58 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %59 = constant %58 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %60:4 = fork [4] %59 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %63:4 = fork [4] %62 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %66:4 = fork [4] %65 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %69:4 = fork [4] %68 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %70 = shli %45#0, %69#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %71 = trunci %70 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %72 = shli %45#1, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %73 = trunci %72 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %74 = addi %71, %73 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %75 = shli %45#2, %63#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %76 = trunci %75 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %77 = shli %45#3, %60#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %78 = trunci %77 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %79 = addi %76, %78 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %80 = addi %74, %79 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %81 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i10>
    %82 = addi %80, %81 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%82] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %83 = buffer %30#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %84 = extui %83 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %85:4 = fork [4] %84 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %86 = shli %85#3, %69#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %87 = trunci %86 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %88 = shli %85#2, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %89 = trunci %88 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %90 = addi %87, %89 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %91 = shli %85#1, %63#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %92 = trunci %91 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %93 = shli %85#0, %60#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %94 = trunci %93 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %95 = addi %92, %94 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %96 = addi %90, %95 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %97 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i10>
    %98 = addi %96, %97 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%98] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %99 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %100 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %101 = buffer %100, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %103 = addi %102, %99 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %104 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i6>
    %105 = addi %104, %35 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %107 = extui %106#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %108 = shli %45#4, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %109 = trunci %108 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %110 = shli %45#5, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %111 = trunci %110 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %113 = shli %45#6, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %114 = trunci %113 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %115 = shli %45#7, %60#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %116 = trunci %115 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %118 = addi %112, %117 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %119 = addi %118, %107 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%119] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %120 = extui %106#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %121:4 = fork [4] %120 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %122 = shli %121#3, %69#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %123 = trunci %122 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %124 = shli %121#2, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %125 = trunci %124 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %127 = shli %121#1, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %128 = trunci %127 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %129 = shli %121#0, %60#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %130 = trunci %129 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %131 = addi %128, %130 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %132 = addi %126, %131 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %133 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i10>
    %134 = addi %132, %133 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%134] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %135 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %136 = addi %103, %135 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %137 = addi %32, %33 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %138:2 = fork [2] %137 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %139 = buffer %138#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i6>
    %140 = trunci %139 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %141 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %142 = cmpi ult, %138#1, %141 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %144:8 = fork [8] %143 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %144#0, %140 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %145 = buffer %144#3, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %145, %136 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %146 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %144#4, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %144#1, %43#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %148 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %144#2, %149 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %150 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %144#5, %151 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %152 = buffer %51#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_23, %falseResult_24 = cond_br %144#7, %152 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %153 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_25, %falseResult_26 = cond_br %144#6, %153 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %154:2 = fork [2] %falseResult_20 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %155 = extui %154#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %156:4 = fork [4] %155 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %157:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %158 = trunci %157#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %159:2 = fork [2] %falseResult_26 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %160 = constant %159#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %161 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %162 = constant %161 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %163 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %164 = constant %163 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %165 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %166 = constant %165 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %167 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %168 = constant %167 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %169 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %170 = constant %169 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %171 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %172 = constant %171 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %173 = shli %156#0, %172 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %174 = trunci %173 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %175 = shli %156#1, %170 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %176 = trunci %175 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %177 = addi %174, %176 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %178 = shli %156#2, %168 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %179 = trunci %178 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %180 = shli %156#3, %166 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %181 = trunci %180 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %182 = addi %179, %181 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %183 = addi %177, %182 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %184 = addi %183, %158 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %185 = buffer %184, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i10>
    %addressResult_27, %dataResult_28 = store[%185] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %186 = addi %157#1, %164 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %187:2 = fork [2] %186 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %188 = cmpi ne, %187#1, %162 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %189:5 = fork [5] %188 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %190 = buffer %187#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i32>
    %191 = buffer %189#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %191, %190 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %189#3, %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %189#0, %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %189#1, %154#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %192 = buffer %159#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <>
    %trueResult_37, %falseResult_38 = cond_br %189#2, %192 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %193 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %194 = constant %193 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %195 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %196 = constant %195 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %197 = buffer %falseResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i32>
    %198 = addi %197, %196 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %199:2 = fork [2] %198 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %200 = cmpi ne, %199#1, %194 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %201:2 = fork [2] %200 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %201#1, %199#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %202 = buffer %falseResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <>
    %trueResult_41, %falseResult_42 = cond_br %201#0, %202 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %203:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

