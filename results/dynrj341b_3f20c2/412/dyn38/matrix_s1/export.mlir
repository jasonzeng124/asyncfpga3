module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.16666666999999999 : f64, "2" = 0.33333332999999998 : f64, "3" = 1.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%203, %addressResult_27, %dataResult_28) %254#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %254#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %254#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = buffer %trueResult_39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer91"} : <i32>
    %4 = mux %index [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %12 = mux %21#2 [%11, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %16 = buffer %trueResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer85"} : <i32>
    %17 = mux %21#3 [%7#2, %16] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %21#0 [%7#0, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %trueResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer87"} : <i32>
    %20 = mux %21#1 [%7#1, %19] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%9#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %21:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %22:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %23 = constant %22#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %26 = extui %24#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %27 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %28 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %29 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %30 = mux %65#2 [%26, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %33:4 = fork [4] %32 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %34 = extui %33#0 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %35 = extui %33#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %36 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %37 = extui %33#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %38 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %39 = buffer %65#4, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i1>
    %40 = mux %39 [%25, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %42 = buffer %65#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %43 = mux %42 [%41, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %45 = buffer %65#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %46 = mux %45 [%44, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %48:2 = fork [2] %47 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %49 = extui %48#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %50 = buffer %49, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i64>
    %51:8 = fork [8] %50 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %52 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %53 = buffer %65#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %54 = mux %53 [%52, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %65#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %56 = mux %55 [%15#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %65#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i1>
    %58 = mux %57 [%15#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %61:3 = fork [3] %60 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %62 = trunci %61#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %63 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i32>
    %64 = trunci %63 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%22#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %65:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %69 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %70 = constant %69 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %71:4 = fork [4] %70 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %74:4 = fork [4] %73 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %77:4 = fork [4] %76 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %80:4 = fork [4] %79 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %81 = shli %51#0, %80#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i64>
    %83 = trunci %82 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %84 = shli %51#1, %77#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i64>
    %86 = trunci %85 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %87 = addi %83, %86 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %88 = shli %51#2, %74#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i64>
    %90 = trunci %89 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %91 = shli %51#3, %71#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i64>
    %93 = trunci %92 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %94 = addi %90, %93 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %95 = buffer %87, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i10>
    %96 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i10>
    %97 = addi %95, %96 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %98 = buffer %34, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i10>
    %99 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i10>
    %100 = addi %99, %98 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%100] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %101 = extui %33#3 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %102:4 = fork [4] %101 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %103 = shli %102#3, %80#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %104 = trunci %103 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %105 = shli %102#2, %77#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %106 = trunci %105 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %108 = shli %102#1, %74#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %109 = trunci %108 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %110 = shli %102#0, %71#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %111 = trunci %110 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %113 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i10>
    %114 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i10>
    %115 = addi %113, %114 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %116 = buffer %62, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i10>
    %117 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i10>
    %118 = addi %117, %116 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%118] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %119 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %120 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %121 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %123 = addi %122, %119 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %124 = addi %37, %38 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %125:2 = fork [2] %124 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %126 = extui %125#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %127 = shli %51#4, %80#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %128 = trunci %127 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %129 = shli %51#5, %77#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %130 = trunci %129 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %131 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i10>
    %132 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i10>
    %133 = addi %131, %132 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %134 = shli %51#6, %74#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i64>
    %136 = trunci %135 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %137 = shli %51#7, %71#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i64>
    %139 = trunci %138 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %140 = addi %136, %139 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %141 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i10>
    %142 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i10>
    %143 = addi %141, %142 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %144 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i10>
    %145 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i10>
    %146 = addi %145, %144 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%146] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %147 = extui %125#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %148:4 = fork [4] %147 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %149 = shli %148#3, %80#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %150 = trunci %149 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %151 = shli %148#2, %77#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %152 = trunci %151 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %153 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i10>
    %154 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i10>
    %155 = addi %153, %154 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %156 = buffer %74#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i64>
    %157 = shli %148#1, %156 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %158 = trunci %157 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %159 = shli %148#0, %71#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %160 = trunci %159 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %161 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i10>
    %162 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i10>
    %163 = addi %161, %162 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %164 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i10>
    %165 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i10>
    %166 = addi %164, %165 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i10>
    %168 = addi %167, %64 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%168] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %169 = buffer %dataResult_10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i32>
    %170 = muli %169, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %171 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i32>
    %172 = addi %171, %170 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %173 = addi %35, %36 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %174:2 = fork [2] %173 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %175 = trunci %174#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %176 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %177 = buffer %174#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i6>
    %178 = cmpi ult, %177, %176 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %179 = buffer %178, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i1>
    %180:8 = fork [8] %179 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %181 = buffer %175, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i5>
    %trueResult, %falseResult = cond_br %180#0, %181 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %182 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i32>
    %183 = buffer %180#3, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %183, %182 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %184 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %186 = buffer %180#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %186, %185 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %187 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_17, %falseResult_18 = cond_br %180#1, %187 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %188 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %180#2, %189 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %190 = buffer %56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %191 = buffer %190, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %180#5, %191 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %180#7, %61#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %192 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <>
    %trueResult_25, %falseResult_26 = cond_br %180#6, %192 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %193 = buffer %falseResult_20, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer73"} : <i32>
    %194:2 = fork [2] %193 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %195 = buffer %194#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer74"} : <i32>
    %196 = extui %195 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %197:4 = fork [4] %196 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %198 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer75"} : <i32>
    %199:2 = fork [2] %198 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %200 = trunci %199#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %201 = buffer %falseResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer71"} : <>
    %202:2 = fork [2] %201 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %203 = constant %202#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %204 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %205 = constant %204 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %206 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %207 = constant %206 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %208 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %209 = constant %208 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %210 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %211 = constant %210 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %212 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %213 = constant %212 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %214 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %215 = constant %214 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %216 = shli %197#0, %215 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %217 = trunci %216 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %218 = shli %197#1, %213 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %219 = trunci %218 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %220 = addi %217, %219 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %221 = shli %197#2, %211 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %222 = trunci %221 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %223 = shli %197#3, %209 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %224 = trunci %223 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %225 = addi %222, %224 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %226 = buffer %220, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer77"} : <i10>
    %227 = buffer %225, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer78"} : <i10>
    %228 = addi %226, %227 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %229 = buffer %200, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer76"} : <i10>
    %230 = buffer %228, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer79"} : <i10>
    %231 = addi %230, %229 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_27, %dataResult_28 = store[%231] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %232 = addi %199#1, %207 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %233 = buffer %232, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer80"} : <i32>
    %234:2 = fork [2] %233 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %235 = cmpi ne, %234#1, %205 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %236:5 = fork [5] %235 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %237 = buffer %234#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer81"} : <i32>
    %238 = buffer %236#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer84"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %238, %237 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %236#3, %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %239 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer72"} : <i32>
    %240 = buffer %236#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer82"} : <i1>
    %trueResult_33, %falseResult_34 = cond_br %240, %239 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %236#1, %194#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %241 = buffer %236#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer83"} : <i1>
    %trueResult_37, %falseResult_38 = cond_br %241, %202#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %242 = buffer %falseResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer86"} : <i32>
    %243 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %244 = constant %243 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %245 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %246 = constant %245 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %247 = buffer %242, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer88"} : <i32>
    %248 = addi %247, %246 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer89"} : <i32>
    %250:2 = fork [2] %249 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %251 = cmpi ne, %250#1, %244 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %252:2 = fork [2] %251 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %252#1, %250#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %253 = buffer %252#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer90"} : <i1>
    %trueResult_41, %falseResult_42 = cond_br %253, %falseResult_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %254:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

