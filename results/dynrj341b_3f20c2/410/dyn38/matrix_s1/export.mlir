module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64, "3" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%151, %addressResult_27, %dataResult_28) %189#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %189#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %189#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %24 = mux %52#2 [%20, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i5>
    %26:4 = fork [4] %25 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %27 = buffer %26#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %28 = extui %27 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %29 = buffer %26#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %30 = extui %29 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %31 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %32 = buffer %26#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i5>
    %33 = extui %32 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %34 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %35 = buffer %52#4, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %36 = mux %35 [%19, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %52#5 [%21, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %52#0 [%22, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %42 = extui %41#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %43:8 = fork [8] %42 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %44 = mux %52#1 [%23, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %52#6 [%11#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %52#3 [%11#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %49:3 = fork [3] %48 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %50 = trunci %49#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %51 = trunci %49#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%16#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %52:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %58:4 = fork [4] %57 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %61:4 = fork [4] %60 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %64:4 = fork [4] %63 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %67:4 = fork [4] %66 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %68 = shli %43#0, %67#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %69 = trunci %68 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %70 = shli %43#1, %64#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %71 = trunci %70 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %72 = addi %69, %71 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %73 = shli %43#2, %61#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %74 = trunci %73 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %75 = shli %43#3, %58#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %76 = trunci %75 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %77 = addi %74, %76 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %78 = addi %72, %77 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %79 = addi %78, %28 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%79] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %80 = buffer %26#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i5>
    %81 = extui %80 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %82:4 = fork [4] %81 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %83 = shli %82#3, %67#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %84 = trunci %83 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %85 = shli %82#2, %64#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %86 = trunci %85 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %87 = addi %84, %86 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %88 = shli %82#1, %61#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %89 = trunci %88 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %90 = shli %82#0, %58#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %91 = trunci %90 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %92 = addi %89, %91 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %93 = addi %87, %92 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %94 = addi %93, %50 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%94] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %95 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %96 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %97 = buffer %96, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %99 = addi %98, %95 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %100 = addi %33, %34 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %101:2 = fork [2] %100 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %102 = extui %101#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %103 = shli %43#4, %67#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %104 = trunci %103 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %105 = shli %43#5, %64#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %106 = trunci %105 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %108 = shli %43#6, %61#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %109 = trunci %108 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %110 = shli %43#7, %58#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %111 = trunci %110 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %113 = addi %107, %112 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %114 = addi %113, %102 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%114] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %115 = extui %101#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %116:4 = fork [4] %115 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %117 = shli %116#3, %67#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %118 = trunci %117 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %119 = shli %116#2, %64#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %120 = trunci %119 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %121 = addi %118, %120 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %122 = shli %116#1, %61#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %123 = trunci %122 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %124 = shli %116#0, %58#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %125 = trunci %124 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %127 = addi %121, %126 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %128 = addi %127, %51 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%128] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %129 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %130 = addi %99, %129 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %131 = addi %30, %31 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %132:2 = fork [2] %131 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %133 = trunci %132#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %134 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %135 = cmpi ult, %132#1, %134 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %136:8 = fork [8] %135 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %136#0, %133 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %137 = buffer %136#3, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %137, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %138 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %136#4, %139 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %136#1, %41#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %140 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %136#2, %141 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %142 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %136#5, %143 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %136#7, %49#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %144 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_25, %falseResult_26 = cond_br %136#6, %144 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %145:2 = fork [2] %falseResult_20 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %146 = extui %145#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %147:4 = fork [4] %146 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %148:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %149 = trunci %148#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %150:2 = fork [2] %falseResult_26 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %151 = constant %150#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %152 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %153 = constant %152 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %154 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %155 = constant %154 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %156 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %157 = constant %156 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %158 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %159 = constant %158 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %160 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %161 = constant %160 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %162 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %163 = constant %162 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %164 = shli %147#0, %163 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %165 = trunci %164 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %166 = shli %147#1, %161 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %167 = trunci %166 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %168 = addi %165, %167 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %169 = shli %147#2, %159 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %170 = trunci %169 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %171 = shli %147#3, %157 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %172 = trunci %171 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %173 = addi %170, %172 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %174 = addi %168, %173 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %175 = addi %174, %149 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %176 = buffer %175, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i10>
    %addressResult_27, %dataResult_28 = store[%176] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %177 = addi %148#1, %155 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %178:2 = fork [2] %177 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %179 = cmpi ne, %178#1, %153 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %180:5 = fork [5] %179 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %180#4, %178#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %180#3, %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %180#0, %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %180#1, %145#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %trueResult_37, %falseResult_38 = cond_br %180#2, %150#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %181 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %182 = constant %181 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %183 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %184 = constant %183 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %185 = addi %falseResult_32, %184 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %186:2 = fork [2] %185 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %187 = cmpi ne, %186#1, %182 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %188:2 = fork [2] %187 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %188#1, %186#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %188#0, %falseResult_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %189:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

