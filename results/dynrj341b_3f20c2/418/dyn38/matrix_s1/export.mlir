module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 5.000000e-01 : f64, "2" = 1.000000e+00 : f64, "3" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%168, %addressResult_27, %dataResult_28) %210#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %210#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %210#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = mux %index [%2, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %8 = extui %7 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %9 = mux %16#2 [%8, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %11:2 = fork [2] %10 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %12 = mux %16#3 [%5#2, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %16#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i1>
    %14 = mux %13 [%5#0, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = mux %16#1 [%5#1, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%6#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %16:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %17:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %20 = extui %19#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %21 = extui %19#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %22 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %23 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %24 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %26 = mux %61#2 [%21, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i5>
    %28:4 = fork [4] %27 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %29 = extui %28#0 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %30 = buffer %28#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i5>
    %31 = extui %30 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %32 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %33 = buffer %28#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i5>
    %34 = extui %33 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %35 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %36 = buffer %61#4, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %37 = mux %36 [%20, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %39 = buffer %61#5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %40 = buffer %trueResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i32>
    %41 = mux %39 [%38, %40] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %61#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %43 = mux %42 [%23, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %47 = extui %46#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %48:8 = fork [8] %47 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %49 = buffer %61#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %50 = buffer %trueResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i32>
    %51 = mux %49 [%25, %50] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = mux %61#6 [%11#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = mux %61#3 [%11#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %57 = buffer %56#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %58 = trunci %57 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %59 = buffer %56#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %60 = trunci %59 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%17#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %61:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %67:4 = fork [4] %66 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %70:4 = fork [4] %69 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %73:4 = fork [4] %72 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %75 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %76:4 = fork [4] %75 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %77 = shli %48#0, %76#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %78 = trunci %77 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %79 = shli %48#1, %73#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %80 = trunci %79 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %81 = addi %78, %80 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %82 = shli %48#2, %70#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %83 = trunci %82 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %84 = shli %48#3, %67#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %85 = trunci %84 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %86 = addi %83, %85 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %87 = addi %81, %86 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %88 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i10>
    %89 = buffer %88, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i10>
    %90 = addi %87, %89 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%90] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %91 = buffer %28#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %92 = buffer %91, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %93 = extui %92 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %94:4 = fork [4] %93 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %95 = shli %94#3, %76#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %96 = trunci %95 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %97 = shli %94#2, %73#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %98 = trunci %97 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %99 = addi %96, %98 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %100 = shli %94#1, %70#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %101 = trunci %100 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %102 = shli %94#0, %67#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %103 = trunci %102 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %104 = addi %101, %103 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %105 = addi %99, %104 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %106 = addi %105, %58 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%106] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %107 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %108 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %109 = buffer %108, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %111 = addi %110, %107 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %112 = addi %34, %35 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %113:2 = fork [2] %112 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %114 = extui %113#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %115 = shli %48#4, %76#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %116 = trunci %115 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %117 = shli %48#5, %73#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %118 = trunci %117 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %119 = addi %116, %118 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %120 = shli %48#6, %70#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %121 = trunci %120 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %122 = shli %48#7, %67#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %123 = trunci %122 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %124 = addi %121, %123 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %125 = addi %119, %124 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %126 = buffer %114, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i10>
    %127 = addi %125, %126 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%127] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %128 = extui %113#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %130:4 = fork [4] %129 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %131 = shli %130#3, %76#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %132 = trunci %131 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %133 = shli %130#2, %73#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %134 = trunci %133 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %135 = addi %132, %134 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %136 = shli %130#1, %70#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %137 = trunci %136 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %138 = shli %130#0, %67#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %139 = trunci %138 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %140 = addi %137, %139 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %141 = addi %135, %140 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %142 = addi %141, %60 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%142] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %143 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %144 = addi %111, %143 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %145 = addi %31, %32 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %146:2 = fork [2] %145 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %147 = trunci %146#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %148 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %149 = cmpi ult, %146#1, %148 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %150:8 = fork [8] %149 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %150#0, %147 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %151 = buffer %150#3, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %151, %144 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %152 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %153 = buffer %150#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %153, %152 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %154 = buffer %150#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %154, %46#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %155 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %150#2, %155 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %156 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %150#5, %157 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %150#7, %56#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %158 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <>
    %159 = buffer %150#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %159, %158 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %160 = buffer %falseResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i32>
    %161:2 = fork [2] %160 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %162 = extui %161#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %163:4 = fork [4] %162 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %164 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i32>
    %165:2 = fork [2] %164 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %166 = trunci %165#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %167:2 = fork [2] %falseResult_26 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %168 = constant %167#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %169 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %170 = constant %169 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %171 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %172 = constant %171 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %173 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %174 = constant %173 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %175 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %176 = constant %175 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %177 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %178 = constant %177 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %179 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %180 = constant %179 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %181 = shli %163#0, %180 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %182 = trunci %181 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %183 = shli %163#1, %178 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %184 = trunci %183 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %185 = addi %182, %184 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %186 = shli %163#2, %176 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %187 = trunci %186 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %188 = shli %163#3, %174 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %189 = trunci %188 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %190 = addi %187, %189 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %191 = addi %185, %190 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %192 = addi %191, %166 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %193 = buffer %192, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i10>
    %addressResult_27, %dataResult_28 = store[%193] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %194 = addi %165#1, %172 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %195:2 = fork [2] %194 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %196 = cmpi ne, %195#1, %170 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %197:5 = fork [5] %196 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %197#4, %195#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %197#3, %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %198 = buffer %197#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i1>
    %trueResult_33, %falseResult_34 = cond_br %198, %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %197#1, %161#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %trueResult_37, %falseResult_38 = cond_br %197#2, %167#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %199 = buffer %falseResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i32>
    %200 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %201 = constant %200 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %202 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %203 = constant %202 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %204 = addi %199, %203 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer47"} : <i32>
    %206:2 = fork [2] %205 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %207 = cmpi ne, %206#1, %201 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %208:2 = fork [2] %207 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %208#1, %206#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %209 = buffer %falseResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <>
    %trueResult_41, %falseResult_42 = cond_br %208#0, %209 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %210:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

