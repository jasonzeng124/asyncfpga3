module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 0.33333332999999998 : f64, "2" = 5.000000e-01 : f64, "3" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%168, %addressResult_27, %dataResult_28) %215#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %215#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %215#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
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
    %12 = buffer %16#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i1>
    %13 = mux %12 [%5#2, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = mux %16#0 [%5#0, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = mux %16#1 [%5#1, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%6#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %16:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %17:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %20 = extui %19#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %21 = extui %19#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %22 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %23 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %24 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %25 = mux %53#2 [%21, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %28:4 = fork [4] %27 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %29 = buffer %28#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i5>
    %30 = extui %29 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %31 = extui %28#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %32 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %33 = extui %28#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %34 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %35 = buffer %53#4, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %36 = mux %35 [%20, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %53#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i1>
    %38 = mux %37 [%22, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = mux %53#0 [%23, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %43 = extui %42#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %44:8 = fork [8] %43 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %45 = mux %53#1 [%24, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %53#6 [%11#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %53#3 [%11#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %50:3 = fork [3] %49 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %51 = trunci %50#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %52 = trunci %50#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%17#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %53:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %59:4 = fork [4] %58 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %62:4 = fork [4] %61 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %65:4 = fork [4] %64 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %68:4 = fork [4] %67 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %69 = shli %44#0, %68#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %70 = trunci %69 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %71 = shli %44#1, %65#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %72 = trunci %71 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %73 = addi %70, %72 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %74 = shli %44#2, %62#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %75 = trunci %74 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %76 = shli %44#3, %59#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %78 = addi %75, %77 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %79 = addi %73, %78 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i10>
    %81 = addi %80, %30 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%81] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %82 = extui %28#3 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %83 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %84:4 = fork [4] %83 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %85 = shli %84#3, %68#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %86 = trunci %85 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %87 = shli %84#2, %65#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %88 = trunci %87 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %89 = addi %86, %88 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %90 = shli %84#1, %62#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %91 = trunci %90 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %92 = shli %84#0, %59#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %93 = trunci %92 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %94 = addi %91, %93 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %95 = addi %89, %94 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %96 = buffer %51, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i10>
    %97 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i10>
    %98 = addi %97, %96 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%98] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %99 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %100 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %101 = buffer %100, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %103 = addi %102, %99 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %104 = addi %33, %34 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i6>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %107 = extui %106#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %108 = shli %44#4, %68#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %109 = trunci %108 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %110 = shli %44#5, %65#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %111 = trunci %110 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %113 = shli %44#6, %62#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %114 = trunci %113 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %115 = shli %44#7, %59#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %116 = trunci %115 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %118 = addi %112, %117 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %119 = buffer %107, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i10>
    %120 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i10>
    %121 = addi %120, %119 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%121] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %122 = extui %106#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %123:4 = fork [4] %122 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %124 = shli %123#3, %68#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %125 = trunci %124 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %126 = shli %123#2, %65#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %127 = trunci %126 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %128 = addi %125, %127 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %129 = shli %123#1, %62#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %130 = trunci %129 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %131 = shli %123#0, %59#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %132 = trunci %131 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %133 = addi %130, %132 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %134 = addi %128, %133 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %135 = buffer %52, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i10>
    %136 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i10>
    %137 = addi %136, %135 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%137] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %138 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %139 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %140 = buffer %138, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i32>
    %141 = addi %139, %140 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %142 = addi %31, %32 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %143:2 = fork [2] %142 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %144 = buffer %143#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i6>
    %145 = trunci %144 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %146 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %147 = cmpi ult, %143#1, %146 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i1>
    %149:8 = fork [8] %148 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %149#0, %145 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %150 = buffer %149#3, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %150, %141 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %151 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %152 = buffer %151, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %149#4, %152 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %153 = buffer %149#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %153, %42#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %154 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %149#2, %155 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %156 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %149#5, %157 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %149#7, %50#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %158 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <>
    %trueResult_25, %falseResult_26 = cond_br %149#6, %158 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %159 = buffer %falseResult_20, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %161 = extui %160#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i64>
    %163:4 = fork [4] %162 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %164:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %165 = trunci %164#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %166 = buffer %falseResult_26, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <>
    %167:2 = fork [2] %166 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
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
    %192 = buffer %165, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i10>
    %193 = buffer %191, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i10>
    %194 = addi %193, %192 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %195 = buffer %194, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i10>
    %addressResult_27, %dataResult_28 = store[%195] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %196 = addi %164#1, %172 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %197 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i32>
    %198:2 = fork [2] %197 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %199 = cmpi ne, %198#1, %170 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %200:5 = fork [5] %199 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %200#4, %198#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %201 = buffer %falseResult_16, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i32>
    %202 = buffer %200#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %202, %201 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %200#0, %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %200#1, %160#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %trueResult_37, %falseResult_38 = cond_br %200#2, %167#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %203 = buffer %falseResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer49"} : <>
    %204 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %205 = constant %204 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %206 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %207 = constant %206 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %208 = buffer %falseResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer50"} : <i32>
    %209 = addi %208, %207 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer51"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %212 = cmpi ne, %211#1, %205 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %213 = buffer %212, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer52"} : <i1>
    %214:2 = fork [2] %213 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %214#1, %211#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %214#0, %203 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %215:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

