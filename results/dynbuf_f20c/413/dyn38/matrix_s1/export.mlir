module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64, "1" = 0.16666666999999999 : f64, "2" = 0.33333332999999998 : f64, "3" = 0.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%176, %addressResult_27, %dataResult_28) %225#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %225#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %225#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = mux %index [%2, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %8 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %9 = extui %8 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %10 = mux %16#2 [%9, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %12:2 = fork [2] %11 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %16#3 [%6#2, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = mux %16#0 [%6#0, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %15 = mux %16#1 [%6#1, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%7#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %16:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %17:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %18 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %20 = extui %19#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %21 = extui %19#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %22 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %23 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %24 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %25 = mux %53#2 [%21, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %28:4 = fork [4] %27 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %29 = buffer %28#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i5>
    %30 = extui %29 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %31 = extui %28#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %32 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %33 = extui %28#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %34 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %35 = buffer %53#4, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %36 = mux %35 [%20, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %53#5 [%22, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %53#0 [%23, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %40 = buffer %39, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %42 = extui %41#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %43:8 = fork [8] %42 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %44 = mux %53#1 [%24, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = mux %53#6 [%12#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %53#3 [%12#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %49:3 = fork [3] %48 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %50 = trunci %49#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %51 = buffer %49#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %52 = trunci %51 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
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
    %69 = shli %43#0, %68#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %70 = trunci %69 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %71 = shli %43#1, %65#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %72 = trunci %71 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %73 = addi %70, %72 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %74 = shli %43#2, %62#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %75 = trunci %74 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %76 = shli %43#3, %59#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %78 = addi %75, %77 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %79 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i10>
    %80 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i10>
    %81 = addi %79, %80 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i10>
    %83 = addi %82, %30 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%83] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %84 = extui %28#3 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i64>
    %86:4 = fork [4] %85 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %87 = shli %86#3, %68#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %88 = trunci %87 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %89 = shli %86#2, %65#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %90 = trunci %89 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %91 = addi %88, %90 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %92 = shli %86#1, %62#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %93 = trunci %92 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %94 = shli %86#0, %59#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %95 = trunci %94 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %96 = addi %93, %95 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %97 = buffer %91, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i10>
    %98 = buffer %96, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i10>
    %99 = addi %97, %98 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %100 = buffer %50, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i10>
    %101 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i10>
    %102 = addi %101, %100 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%102] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %103 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %104 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %105 = buffer %104, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %107 = addi %106, %103 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %108 = addi %33, %34 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i6>
    %110:2 = fork [2] %109 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %111 = buffer %110#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i6>
    %112 = extui %111 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %113 = shli %43#4, %68#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %114 = trunci %113 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %115 = shli %43#5, %65#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %116 = trunci %115 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %118 = shli %43#6, %62#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %119 = trunci %118 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %120 = shli %43#7, %59#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %121 = trunci %120 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %123 = buffer %117, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i10>
    %124 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i10>
    %125 = addi %123, %124 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i10>
    %127 = addi %126, %112 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%127] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %128 = extui %110#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %129:4 = fork [4] %128 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %130 = shli %129#3, %68#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %131 = trunci %130 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %132 = shli %129#2, %65#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %133 = trunci %132 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %134 = addi %131, %133 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %135 = shli %129#1, %62#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %136 = trunci %135 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %137 = shli %129#0, %59#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %138 = trunci %137 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %139 = addi %136, %138 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %140 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i10>
    %141 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i10>
    %142 = addi %140, %141 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i10>
    %144 = addi %143, %52 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%144] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %145 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %146 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %147 = addi %146, %145 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %148 = addi %31, %32 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i6>
    %150:2 = fork [2] %149 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %151 = buffer %150#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i6>
    %152 = trunci %151 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %153 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %154 = cmpi ult, %150#1, %153 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i1>
    %156:8 = fork [8] %155 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %156#0, %152 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %157 = buffer %147, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i32>
    %158 = buffer %156#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i1>
    %159 = buffer %158, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %159, %157 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %160 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %156#4, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %156#1, %41#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %162 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %156#2, %163 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %164 = buffer %45, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %156#5, %165 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %156#7, %49#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %166 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <>
    %trueResult_25, %falseResult_26 = cond_br %156#6, %166 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %167 = buffer %falseResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i32>
    %168:2 = fork [2] %167 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %169 = extui %168#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %170:4 = fork [4] %169 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %171 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i32>
    %172:2 = fork [2] %171 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %173 = buffer %172#0, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i32>
    %174 = trunci %173 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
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
    %199 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i10>
    %200 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i10>
    %201 = addi %199, %200 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i10>
    %203 = addi %202, %174 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_27, %dataResult_28 = store[%203] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %204 = addi %172#1, %180 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %205 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i32>
    %206:2 = fork [2] %205 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %207 = cmpi ne, %206#1, %178 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i1>
    %209:5 = fork [5] %208 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %210 = buffer %206#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i32>
    %trueResult_29, %falseResult_30 = cond_br %209#4, %210 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %211 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %209#3, %211 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %212 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i32>
    %trueResult_33, %falseResult_34 = cond_br %209#0, %212 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %209#1, %168#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %213 = buffer %175#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <>
    %trueResult_37, %falseResult_38 = cond_br %209#2, %213 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %214 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %215 = constant %214 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %216 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %217 = constant %216 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %218 = buffer %falseResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i32>
    %219 = addi %218, %217 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer61"} : <i32>
    %221:2 = fork [2] %220 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %222 = cmpi ne, %221#1, %215 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %223 = buffer %222, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer62"} : <i1>
    %224:2 = fork [2] %223 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %224#1, %221#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %224#0, %falseResult_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %225:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

